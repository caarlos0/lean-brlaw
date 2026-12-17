from __future__ import annotations

import dataclasses
import io
import struct
import tempfile
import unittest
import zipfile
from pathlib import Path
from unittest import mock

from scripts.city_config import load_city
from scripts.sources import dom_sc
from scripts.sources.sapl import NormaMeta


def _make_docx_bytes(paragraphs: list[str]) -> bytes:
    body = "".join(f"<w:p><w:r><w:t>{p}</w:t></w:r></w:p>" for p in paragraphs)
    xml = (
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
        f"<w:body>{body}</w:body></w:document>"
    )
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as zf:
        zf.writestr("word/document.xml", xml.encode("utf-8"))
    return buf.getvalue()


def _make_odt_bytes(paragraphs: list[str]) -> bytes:
    body = "".join(f"<text:p>{p}</text:p>" for p in paragraphs)
    xml = (
        '<?xml version="1.0" encoding="UTF-8"?>'
        '<office:document-content xmlns:office="urn:oasis:names:tc:opendocument:xmlns:office:1.0"'
        ' xmlns:text="urn:oasis:names:tc:opendocument:xmlns:text:1.0">'
        f"<office:body><office:text>{body}</office:text></office:body>"
        "</office:document-content>"
    )
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as zf:
        zf.writestr("content.xml", xml.encode("utf-8"))
    return buf.getvalue()


def _make_minimal_ole2_doc(text: str, *, unicode_piece: bool = True) -> bytes:
    """Build a minimal valid CFBF/OLE2 WordDocument + 1Table container for unit testing."""
    sector_size = 512

    def pad(data: bytes) -> bytes:
        rem = len(data) % sector_size
        return data if rem == 0 else data + b"\x00" * (sector_size - rem)

    # Text payload starts at offset 0x400 inside WordDocument
    text_offset = 0x400
    if unicode_piece:
        encoded = text.encode("utf-16-le")
        fc_val = text_offset
    else:
        encoded = text.encode("cp1252")
        fc_val = (text_offset * 2) | 0x40000000

    # Build Clx in 1Table: Pcdt marker (0x02) + lcb + PlcPcd (CP[0]=0, CP[1]=len(text), PCD)
    cp_arr = struct.pack("<II", 0, len(text))
    pcd = struct.pack("<HIH", 0, fc_val, 0)
    plc_pcd = cp_arr + pcd
    table_stream = struct.pack("<BI", 0x02, len(plc_pcd)) + plc_pcd

    # Build WordDocument FIB:
    # 0x0000: wIdent=0xA5EC, nFib=0x00C1
    # 0x000A: flags with fWhichTblStm=1 (bit 9 -> 0x0200)
    # 0x004C: ccpText=len(text)
    # 0x01A2: fcClx=0, lcbClx=len(table_stream)
    wd = bytearray(text_offset + len(encoded))
    struct.pack_into("<HH", wd, 0x0000, 0xA5EC, 0x00C1)
    struct.pack_into("<H", wd, 0x000A, 0x0200)
    struct.pack_into("<I", wd, 0x004C, len(text))
    struct.pack_into("<II", wd, 0x01A2, 0, len(table_stream))
    wd[text_offset : text_offset + len(encoded)] = encoded

    wd_padded = pad(bytes(wd))
    tbl_padded = pad(table_stream)
    wd_sectors = len(wd_padded) // sector_size
    tbl_sectors = len(tbl_padded) // sector_size

    # Sector layout:
    # 0: FAT
    # 1: Directory (4 entries x 128 bytes = 512 bytes)
    # 2 .. 2+wd_sectors-1: WordDocument
    # 2+wd_sectors .. : 1Table
    fat = [0xFFFFFFFF] * 128
    fat[0] = 0xFFFFFFFD  # FATSECT
    fat[1] = 0xFFFFFFFE  # ENDOFCHAIN (Directory)
    wd_start = 2
    for i in range(wd_sectors):
        fat[wd_start + i] = wd_start + i + 1 if i + 1 < wd_sectors else 0xFFFFFFFE
    tbl_start = wd_start + wd_sectors
    for i in range(tbl_sectors):
        fat[tbl_start + i] = tbl_start + i + 1 if i + 1 < tbl_sectors else 0xFFFFFFFE
    fat_bytes = struct.pack("<128I", *fat)

    def dir_entry(name: str, obj_type: int, start_sec: int, size: int) -> bytes:
        entry = bytearray(128)
        raw_name = (name + "\x00").encode("utf-16-le")
        entry[: len(raw_name)] = raw_name
        struct.pack_into("<H", entry, 64, len(raw_name))
        entry[66] = obj_type
        entry[67] = 1  # black
        struct.pack_into("<III", entry, 68, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF)
        struct.pack_into("<IQ", entry, 116, start_sec, size)
        return bytes(entry)

    # Ensure sizes >= 4096 so streams live in regular FAT rather than MiniFAT
    wd_size_padded = max(len(wd), 4096)
    tbl_size_padded = max(len(table_stream), 4096)
    if len(wd_padded) < wd_size_padded:
        wd_padded = pad(bytes(wd) + b"\x00" * (wd_size_padded - len(wd)))
        wd_sectors = len(wd_padded) // sector_size
    if len(tbl_padded) < tbl_size_padded:
        tbl_padded = pad(table_stream + b"\x00" * (tbl_size_padded - len(table_stream)))
        tbl_sectors = len(tbl_padded) // sector_size

    fat = [0xFFFFFFFF] * 128
    fat[0] = 0xFFFFFFFD
    fat[1] = 0xFFFFFFFE
    wd_start = 2
    for i in range(wd_sectors):
        fat[wd_start + i] = wd_start + i + 1 if i + 1 < wd_sectors else 0xFFFFFFFE
    tbl_start = wd_start + wd_sectors
    for i in range(tbl_sectors):
        fat[tbl_start + i] = tbl_start + i + 1 if i + 1 < tbl_sectors else 0xFFFFFFFE
    fat_bytes = struct.pack("<128I", *fat)

    dir_bytes = (
        dir_entry("Root Entry", 5, 0xFFFFFFFE, 0)
        + dir_entry("WordDocument", 2, wd_start, len(wd))
        + dir_entry("1Table", 2, tbl_start, len(table_stream))
        + bytes(128)
    )
    # Mark real stream sizes >= 4096 for regular-FAT lookup
    dir_bytes = (
        dir_entry("Root Entry", 5, 0xFFFFFFFE, 0)
        + dir_entry("WordDocument", 2, wd_start, wd_size_padded)
        + dir_entry("1Table", 2, tbl_start, tbl_size_padded)
        + bytes(128)
    )

    header = bytearray(512)
    header[0:8] = b"\xd0\xcf\x11\xe0\xa1\xb1\x1a\xe1"
    struct.pack_into("<HHHH", header, 24, 0x003E, 0x0003, 0xFFFE, 9)
    struct.pack_into("<H", header, 32, 6)  # mini sector shift
    struct.pack_into("<I", header, 44, 1)  # num FAT sectors
    struct.pack_into("<I", header, 48, 1)  # first dir sector
    struct.pack_into("<I", header, 56, 4096)  # mini stream cutoff
    struct.pack_into("<I", header, 60, 0xFFFFFFFE)  # first mini FAT
    struct.pack_into("<I", header, 68, 0xFFFFFFFE)  # first DIFAT
    difat = [0] + [0xFFFFFFFF] * 108
    struct.pack_into("<109I", header, 76, *difat)

    return bytes(header) + fat_bytes + dir_bytes + wd_padded + tbl_padded


class TestDomScParsingAndClassification(unittest.TestCase):
    def test_parse_dom_sc_grid_page(self) -> None:
        html = """
        <div id="leis-municipio">
        <table class="items">
          <tbody>
            <tr>
              <td>05/03/2026</td>
              <td>2026</td>
              <td>2.117</td>
              <td>
                <a href="https://diariomunicipal.sc.gov.br/atos/8067453">LEI Nº 2.117, DE 04 DE MARÇO DE 2026</a><br/>
                <b>Publicador:</b> Município de Iporã do Oeste<br/>
                <b>Subcategoria:</b> Anexos<br/>
                <b>Status:</b> Publicado<br/>
                <b>Data da Sanção:</b> 04/03/2026<br/>
                <b>Epígrafe:</b> LEI Nº 2.117/2026<br/>
                <b>Ementa:</b> Dispõe sobre orçamento.
              </td>
            </tr>
            <tr>
              <td>17/05/2019</td>
              <td>1990</td>
              <td>1</td>
              <td>
                <a href="https://diariomunicipal.sc.gov.br/atos/1986905">LEI ORGÂNICA DO MUNICÍPIO DE IPORÃ DO OESTE</a><br/>
                <b>Subcategoria:</b> Lei Orgânica<br/>
                <b>Data da Sanção:</b> Não informada<br/>
              </td>
            </tr>
          </tbody>
        </table>
        <ul class="yiiPager">
          <li class="page"><a href="/?r=site/munView&amp;id=102&amp;AtoNormativoASolrDocument_page=2">2</a></li>
        </ul>
        </div>
        """
        rows, total_pages = dom_sc.parse_dom_sc_grid_page(html)
        self.assertEqual(total_pages, 2)
        self.assertEqual(len(rows), 2)
        self.assertEqual(rows[0].dom_id, 8067453)
        self.assertEqual(rows[0].publicado_em, "2026-03-05")
        self.assertEqual(rows[0].data_sancao, "2026-03-04")
        self.assertEqual(rows[0].subcategoria, "Anexos")
        self.assertEqual(rows[0].numero, "2117")
        self.assertEqual(rows[1].dom_id, 1986905)
        self.assertEqual(rows[1].publicado_em, "2019-05-17")
        self.assertEqual(rows[1].data_sancao, "")

    def test_parse_dom_sc_act_detail(self) -> None:
        html = """
        <div class="media">
          <h4 class="media-heading">LEI Nº 2.117, DE 04 DE MARÇO DE 2026</h4>
          <div class="field-label">Publicado em</div><div class="field-value">05/03/2026</div>
          <div class="field-label">Data de Sanção</div><div class="field-value">04/03/2026</div>
          <div class="field-label">Categoria</div><div class="field-value">Leis</div>
          <div class="field-label">Subcategoria</div><div class="field-value">Anexos</div>
          <div class="field-label">Número</div><div class="field-value">2.117</div>
          <div class="field-label">Ano</div><div class="field-value">2026</div>
          <a href="https://diariomunicipal.sc.gov.br/arquivosbd/atos/2026/03/8067453_extrato.pdf" class="btn">Extrato</a>
          <a href="https://diariomunicipal.sc.gov.br/arquivosbd/atos/2026/03/lei_2117.doc" class="new-ato-btn-outline">Baixar anexo</a>
        </div>
        """
        detail = dom_sc.parse_dom_sc_act_detail(html, 8067453)
        self.assertEqual(detail.dom_id, 8067453)
        self.assertEqual(detail.publicado_em, "2026-03-05")
        self.assertEqual(detail.data_sancao, "2026-03-04")
        self.assertEqual(detail.numero, "2117")
        self.assertEqual(detail.ano, 2026)
        self.assertEqual(
            detail.url_anexo,
            "https://diariomunicipal.sc.gov.br/arquivosbd/atos/2026/03/lei_2117.doc",
        )

    def test_classify_dom_sc_act_handles_subcategories_and_misfiled_anexos(
        self,
    ) -> None:
        self.assertEqual(
            dom_sc.classify_dom_sc_act(
                categoria="Leis",
                subcategoria="Lei Orgânica",
                titulo="LEI ORGÂNICA MUNICIPAL",
                epigrafe="",
            ),
            (4, "LOM", "Lei Orgânica"),
        )
        self.assertEqual(
            dom_sc.classify_dom_sc_act(
                categoria="Leis",
                subcategoria="Emenda à Lei Orgânica",
                titulo="EMENDA À LEI ORGÂNICA Nº 01/2026",
                epigrafe="",
            ),
            (5, "ELO", "Emenda à Lei Orgânica"),
        )
        # Misfiled under Anexos, but title is clearly Lei Ordinária
        self.assertEqual(
            dom_sc.classify_dom_sc_act(
                categoria="Leis",
                subcategoria="Anexos",
                titulo="LEI Nº 2.117, DE 04 DE MARÇO DE 2026",
                epigrafe="",
            ),
            (1, "LO", "Lei Ordinária"),
        )
        # Genuine standalone annex must be dropped
        self.assertIsNone(
            dom_sc.classify_dom_sc_act(
                categoria="Leis",
                subcategoria="Anexos",
                titulo="ANEXO ÚNICO DA LEI Nº 2.117/2026",
                epigrafe="",
            )
        )
        # Decree without subcategory falls back to category/title
        self.assertEqual(
            dom_sc.classify_dom_sc_act(
                categoria="Decretos",
                subcategoria="",
                titulo="DECRETO Nº 42/2025",
                epigrafe="",
            ),
            (3, "DEC", "Decreto"),
        )

    def test_parse_camara_resolucoes_list_and_detail(self) -> None:
        list_html = """
        <div class="pbw_paginacao"><a>0 - 15 de <strong>2</strong></a></div>
        <div class="pbw_linhatitulo-3">
          <div><span>22/02/2005 00:00</span></div>
          <div><a href="/proposicoes/Resolucoes-Legislativas/2005/1/0/3145">RESOLUÇÃO Nº 001/2005</a></div>
        </div>
        <div class="pbw_materia_conteudo">
          <a href="/proposicoes/Resolucoes-Legislativas/2005/1/0/3145"><span><strong>Autoria: </strong>Vereadores</span></a>
        </div>
        <div class="pbw_linhatitulo-3">
          <div><span>10/03/2026 00:00</span></div>
          <div><a href="/proposicoes/Resolucoes-Legislativas/2026/1/0/9102">RESOLUÇÃO LEGISLATIVA Nº 004/2026</a></div>
        </div>
        <div class="pbw_materia_conteudo">Institui comissão especial.</div>
        """
        base_url = "https://www.camaraipora.sc.gov.br"
        items, total_pages = dom_sc.parse_camara_resolucoes_list(
            list_html, year=2005, base_url=base_url
        )
        self.assertEqual(total_pages, 1)
        self.assertEqual(len(items), 2)
        self.assertEqual(items[0].camara_id, 3145)
        self.assertEqual(items[0].data_publicacao, "2005-02-22")
        self.assertEqual(items[0].ementa, "")
        self.assertEqual(items[1].camara_id, 9102)
        self.assertIn("Institui comissão especial", items[1].ementa)

        detail_html = """
        <div class="pbw_exibir_materia"><p>Resumo breve.</p></div>
        <div class="box_conteudo_aviso">
          <a href="https://www.cloudsoftcam.com.br/SC/IPORADOOESTE/upload/anexo_1.pdf">Anexo I</a>
          <a href="https://www.cloudsoftcam.com.br/SC/IPORADOOESTE/upload/res_01_2005.doc">Resolução 01/2005</a>
        </div>
        """
        detail = dom_sc.parse_camara_resolution_detail(
            detail_html, camara_id=3145, base_url=base_url
        )
        self.assertFalse(detail.use_html_text)
        self.assertEqual(
            detail.primary_attachment_url,
            "https://www.cloudsoftcam.com.br/SC/IPORADOOESTE/upload/res_01_2005.doc",
        )
        self.assertTrue(
            dom_sc._is_bot_challenge_html(
                "<html><head><title>Bot Verification</title></head><body>lsrecaptcha-form</body></html>"
            )
        )
        self.assertFalse(dom_sc._is_bot_challenge_html(list_html))


class TestDomScAttachmentExtraction(unittest.TestCase):
    def test_docx_misnamed_as_doc_sniffs_and_extracts(self) -> None:
        raw = _make_docx_bytes(
            [
                "LEI Nº 1.775, DE 06 DE JUNHO DE 2017",
                "Dispõe sobre política agrícola do Município de Iporã do Oeste.",
            ]
        )
        self.assertEqual(dom_sc.sniff_attachment_format(raw), "docx")
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "1289645.doc"
            path.write_bytes(raw)
            text, method, prov = dom_sc.extract_attachment_text(path)
            self.assertEqual(method, "dom_sc_docx")
            self.assertEqual(prov.engine, "stdlib_docx")
            self.assertIsNotNone(text)
            assert text is not None
            self.assertIn("Iporã do Oeste", text)
            self.assertIn("LEI Nº 1.775", text)

    def test_odt_extraction(self) -> None:
        raw = _make_odt_bytes(
            ["DECRETO Nº 42, DE 10 DE MAIO DE 2024", "Art. 1º Fica regulamentado."]
        )
        self.assertEqual(dom_sc.sniff_attachment_format(raw), "odt")
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "42.odt"
            path.write_bytes(raw)
            text, method, prov = dom_sc.extract_attachment_text(path)
            self.assertEqual(method, "dom_sc_odt")
            self.assertEqual(prov.engine, "stdlib_odt")
            assert text is not None
            self.assertIn("DECRETO Nº 42", text)
            self.assertIn("Art. 1º", text)

    def test_rtf_extraction_with_portuguese_escapes(self) -> None:
        rtf = (
            rb"{\rtf1\ansi\ansicpg1252 "
            rb"LEI COMPLEMENTAR N\'ba 12, DE 15 DE MAR\'c7O DE 2023\par "
            rb"Munic\'edpio de Ipor\'e3 do Oeste - SC.}"
        )
        self.assertEqual(dom_sc.sniff_attachment_format(rtf), "rtf")
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "12.rtf"
            path.write_bytes(rtf)
            text, method, prov = dom_sc.extract_attachment_text(path)
            self.assertEqual(method, "dom_sc_rtf")
            self.assertEqual(prov.engine, "stdlib_rtf")
            assert text is not None
            self.assertIn("MARÇO DE 2023", text)
            self.assertIn("Iporã do Oeste", text)

    def test_html_misnamed_as_doc_utf8_and_utf16(self) -> None:
        html_str = (
            "<html><body><h1>EMENDA À LEI ORGÂNICA Nº 1/2026</h1>"
            "<p>Altera a Lei Orgânica Municipal de Iporã do Oeste.</p></body></html>"
        )
        for enc in ("utf-8", "utf-16"):
            raw = html_str.encode(enc)
            self.assertEqual(dom_sc.sniff_attachment_format(raw), "html")
            with tempfile.TemporaryDirectory() as tmp:
                path = Path(tmp) / "8706960.doc"
                path.write_bytes(raw)
                text, method, prov = dom_sc.extract_attachment_text(path)
                self.assertEqual(method, "dom_sc_html")
                assert text is not None
                self.assertIn("EMENDA À LEI ORGÂNICA Nº 1/2026", text)
                self.assertIn("Iporã do Oeste", text)

    def test_ole2_doc_unicode_and_cp1252_extraction(self) -> None:
        sample = "LEI ORGÂNICA DO MUNICÍPIO DE IPORÃ DO OESTE\rArt. 1º O Município integra a República."
        for use_unicode in (True, False):
            raw = _make_minimal_ole2_doc(sample, unicode_piece=use_unicode)
            self.assertEqual(dom_sc.sniff_attachment_format(raw), "ole2_doc")
            with tempfile.TemporaryDirectory() as tmp:
                path = Path(tmp) / "1986905.doc"
                path.write_bytes(raw)
                text, method, prov = dom_sc.extract_attachment_text(path)
                self.assertEqual(method, "dom_sc_ole2_doc")
                self.assertEqual(prov.engine, "stdlib_ole2_doc")
                assert text is not None
                self.assertIn("IPORÃ DO OESTE", text)
                self.assertIn("Art. 1º", text)

    def test_unknown_binary_is_quarantined_without_mutating_original(self) -> None:
        garbage = b"\x00\x01\x02\x03\xff\xfe\x00\x00\x89BADBINARY" * 10
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            pdf_dir = root / "pdfs"
            originals_dir = root / "originals"
            txt_dir = root / "txt"
            pdf_dir.mkdir()
            originals_dir.mkdir()
            txt_dir.mkdir()
            meta = NormaMeta(
                source_id=7777777,
                urn="urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2025-05-02;2000",
                tipo_id=1,
                tipo_sigla="LO",
                tipo_descricao="Lei Ordinária",
                numero="2000",
                ano=2025,
                data="2025-05-02",
                data_publicacao="2025-05-02",
                ementa="Lei teste",
                url_norma="https://diariomunicipal.sc.gov.br/atos/7777777",
                url_pdf="https://diariomunicipal.sc.gov.br/arquivosbd/atos/2025/05/corrupt.doc",
            )
            quarantine: list[dict[str, object]] = []
            with mock.patch.object(dom_sc, "_http_get_bytes", return_value=garbage):
                urn, text, method = dom_sc.process_dom_sc_document(
                    meta,
                    pdf_dir=pdf_dir,
                    originals_dir=originals_dir,
                    txt_dir=txt_dir,
                    camara_details={},
                    camara_offset=1_000_000_000,
                    skip_download=False,
                    ocr=False,
                    quarantine_out=quarantine,
                )
            self.assertEqual(urn, meta.urn)
            self.assertIsNone(text)
            self.assertEqual(method, "quarantined")
            self.assertEqual(len(quarantine), 1)
            orig_path = originals_dir / "7777777.doc"
            self.assertTrue(orig_path.is_file())
            self.assertEqual(orig_path.read_bytes(), garbage)


class TestDomScFinalizeDates(unittest.TestCase):
    def test_finalize_extracts_enactment_date_from_text_header(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp)
            (txt_dir / "8067453.txt").write_text(
                "LEI Nº 2.117, DE 04 DE MARÇO DE 2026\n\nDispõe sobre orçamento.",
                encoding="utf-8",
            )
            (txt_dir / "1986905.txt").write_text(
                "LEI ORGÂNICA DO MUNICÍPIO DE IPORÃ DO OESTE\n"
                + ("Art. 1º Disposições preliminares.\n" * 120)
                + "Iporã do Oeste, 21 de dezembro de 2009.\n"
                + "Esta Lei Orgânica foi Promulgada em 21 de dezembro de 2009.\n",
                encoding="utf-8",
            )
            (txt_dir / "2083289.txt").write_text(
                "DECRETO LEGISLATIVO Nº 002/2019\n"
                "CONCEDE AUTORIZAÇÃO AO VICE-PREFEITO.\n"
                "Art. 1º Fica autorizado entre os dias 16 de julho de 2019 a 05 de agosto de 2019.\n"
                "Câmara de Vereadores de Iporã do Oeste – SC, 09 de julho de 2019.\n",
                encoding="utf-8",
            )
            items = [
                NormaMeta(
                    source_id=8067453,
                    urn="urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2026-03-05;2117",
                    tipo_id=1,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                    numero="2117",
                    ano=2026,
                    data="2026-03-05",
                    data_publicacao="2026-03-05",
                    ementa="",
                    url_norma="https://diariomunicipal.sc.gov.br/atos/8067453",
                    url_pdf="https://diariomunicipal.sc.gov.br/arquivosbd/atos/2026/03/lei.doc",
                ),
                NormaMeta(
                    source_id=1986905,
                    urn="urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei.organica:2019-05-17;1",
                    tipo_id=4,
                    tipo_sigla="LOM",
                    tipo_descricao="Lei Orgânica",
                    numero="1",
                    ano=2019,
                    data="2019-05-17",
                    data_publicacao="2019-05-17",
                    ementa="",
                    url_norma="https://diariomunicipal.sc.gov.br/atos/1986905",
                    url_pdf="https://diariomunicipal.sc.gov.br/arquivosbd/atos/2019/05/lom.doc",
                ),
                NormaMeta(
                    source_id=2083289,
                    urn="urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-07-10;2083289",
                    tipo_id=3,
                    tipo_sigla="DEC",
                    tipo_descricao="Decreto",
                    numero="2083289",
                    ano=2019,
                    data="2019-07-10",
                    data_publicacao="2019-07-10",
                    ementa="Decreto Legislativo 002/2019",
                    url_norma="https://diariomunicipal.sc.gov.br/atos/2083289",
                    url_pdf="https://diariomunicipal.sc.gov.br/arquivosbd/atos/2019/07/dl2.doc",
                ),
            ]
            city = load_city("ido")
            assert city.dom_sc is not None
            updated, provenance = dom_sc.finalize_dom_sc_catalog(
                items, txt_dir, city.dom_sc, dom_details={}
            )
            self.assertEqual(updated[0].data, "2026-03-04")
            self.assertEqual(updated[0].data_publicacao, "2026-03-05")
            self.assertEqual(updated[1].data, "2009-12-21")
            self.assertEqual(updated[1].ano, 2009)
            self.assertEqual(updated[1].data_publicacao, "2019-05-17")
            self.assertEqual(updated[2].data, "2019-07-09")
            self.assertEqual(updated[2].numero, "2")
            self.assertEqual(updated[2].tipo_sigla, "DL")
            self.assertEqual(len(provenance["entries"]), 3)

    def test_finalize_extracts_sala_das_sessoes_and_ignores_cited_ementa_date(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp)
            (txt_dir / "1000003148.txt").write_text(
                "RESOLUÇÃO Nº 004/2005\n"
                "Art. 1º Cria estrutura administrativa.\n"
                "SALA DAS SESSÕES, em 28 de junho de 2005.\n"
                "Vereador Presidente\n",
                encoding="utf-8",
            )
            (txt_dir / "1000003198.txt").write_text(
                "RESOLUÇÃO Nº 002/2012\n"
                "“Altera a Resolução nº 005, de 21 de julho de 2009 que dispõe sobre o quadro de pessoal”.\n"
                "Art. 1º Fica alterada a redação.\n"
                "Câmara Municipal de Iporã do Oeste – SC, em 21 de maio de 2012.\n",
                encoding="utf-8",
            )
            items = [
                NormaMeta(
                    source_id=1000003148,
                    urn="urn:lex:br;santa.catarina;ipora.do.oeste:municipal:resolucao:2005-12-31;4",
                    tipo_id=6,
                    tipo_sigla="RES",
                    tipo_descricao="Resolução",
                    numero="4",
                    ano=2005,
                    data="2005-12-31",
                    data_publicacao="2005-12-31",
                    ementa="RESOLUÇÃO Nº 004/2005",
                    url_norma="https://www.camaraipora.sc.gov.br/proposicoes/Resolucoes-Legislativas/2005/1/0/3148",
                    url_pdf="https://www.cloudsoftcam.com.br/SC/IPORADOOESTE/2005/res4.doc",
                ),
                NormaMeta(
                    source_id=1000003198,
                    urn="urn:lex:br;santa.catarina;ipora.do.oeste:municipal:resolucao:2012-12-31;2",
                    tipo_id=6,
                    tipo_sigla="RES",
                    tipo_descricao="Resolução",
                    numero="2",
                    ano=2012,
                    data="2012-12-31",
                    data_publicacao="2012-12-31",
                    ementa="RESOLUÇÃO Nº 002/2012",
                    url_norma="https://www.camaraipora.sc.gov.br/proposicoes/Resolucoes-Legislativas/2012/1/0/3198",
                    url_pdf="https://www.cloudsoftcam.com.br/SC/IPORADOOESTE/2012/res2.doc",
                ),
            ]
            city = load_city("ido")
            assert city.dom_sc is not None
            updated, _ = dom_sc.finalize_dom_sc_catalog(
                items, txt_dir, city.dom_sc, dom_details={}
            )
            self.assertEqual(updated[0].data, "2005-06-28")
            self.assertEqual(updated[0].data_publicacao, "2005-12-31")
            self.assertIn(":2005-06-28;4", updated[0].urn)
            self.assertEqual(updated[1].data, "2012-05-21")
            self.assertEqual(updated[1].data_publicacao, "2012-12-31")
            self.assertIn(":2012-05-21;2", updated[1].urn)


class TestDomScHardening(unittest.TestCase):
    def test_title_only_camara_without_attachment_is_quarantined_and_clears_cache(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            pdf_dir = root / "pdfs"
            originals_dir = root / "originals"
            txt_dir = root / "txt"
            pdf_dir.mkdir()
            originals_dir.mkdir()
            txt_dir.mkdir()
            stale_txt = txt_dir / "1000003201.txt"
            stale_meta = txt_dir / "1000003201.meta.json"
            stale_txt.write_text("RESOLUÇÃO Nº 004/2012", encoding="utf-8")
            stale_meta.write_text("{}", encoding="utf-8")

            meta = NormaMeta(
                source_id=1000003201,
                urn="urn:lex:br;santa.catarina;ipora.do.oeste:municipal:resolucao:2012-12-31;4",
                tipo_id=6,
                tipo_sigla="RES",
                tipo_descricao="Resolução",
                numero="4",
                ano=2012,
                data="2012-12-31",
                data_publicacao="2012-12-31",
                ementa="RESOLUÇÃO Nº 004/2012",
                url_norma="https://www.camaraipora.sc.gov.br/proposicoes/Resolucoes-Legislativas/2012/1/0/3201",
                url_pdf=None,
            )
            quarantine: list[dict[str, object]] = []
            urn, text, method = dom_sc.process_dom_sc_document(
                meta,
                pdf_dir=pdf_dir,
                originals_dir=originals_dir,
                txt_dir=txt_dir,
                camara_details={
                    "3201": {
                        "camara_id": 3201,
                        "html_text": "RESOLUÇÃO Nº 004/2012",
                        "attachments": [],
                        "primary_attachment_url": None,
                        "use_html_text": False,
                    }
                },
                camara_offset=1_000_000_000,
                skip_download=False,
                ocr=False,
                quarantine_out=quarantine,
            )
            self.assertEqual(urn, meta.urn)
            self.assertIsNone(text)
            self.assertEqual(method, "no_pdf")
            self.assertEqual(len(quarantine), 1)
            self.assertEqual(quarantine[0]["stage"], "no_attachment")
            self.assertFalse(stale_txt.exists())
            self.assertFalse(stale_meta.exists())

    def test_origin_validation_blocks_http_and_foreign_hosts(self) -> None:
        city = load_city("ido")
        assert city.dom_sc is not None
        allowed = dom_sc.allowed_dom_sc_hosts(city.dom_sc)
        self.assertIn("diariomunicipal.sc.gov.br", allowed)
        self.assertIn("www.camaraipora.sc.gov.br", allowed)
        self.assertIn("www.cloudsoftcam.com.br", allowed)

        for bad_url in (
            "http://diariomunicipal.sc.gov.br/atos/1",
            "https://evil.example/payload.pdf",
            "https://user:pass@diariomunicipal.sc.gov.br/atos/1",
        ):
            with self.assertRaises(ValueError):
                dom_sc._http_get_bytes(bad_url, allowed_hosts=allowed)
            with self.assertRaises(ValueError):
                dom_sc._curl_get_bytes(bad_url, allowed_hosts=allowed)

        handler = dom_sc._AllowedOriginRedirectHandler(allowed)
        req = dom_sc.urllib.request.Request("https://www.camaraipora.sc.gov.br/a")
        with self.assertRaises(ValueError):
            handler.redirect_request(
                req, None, 302, "Found", {}, "https://evil.example/redirect"
            )

    def test_bounded_xml_and_curl_size_caps(self) -> None:
        docx_bytes = _make_docx_bytes(["Art. 1º " + ("Texto longo " * 20)])
        with self.assertRaises(ValueError):
            dom_sc.extract_docx_text(docx_bytes, max_xml_bytes=64)

        odt_bytes = _make_odt_bytes(["Art. 1º " + ("Texto longo " * 20)])
        with self.assertRaises(ValueError):
            dom_sc.extract_odt_text(odt_bytes, max_xml_bytes=64)

        class _FakeProc:
            def __init__(self) -> None:
                self.stdout = io.BytesIO(b"x" * 128)
                self.killed = False

            def kill(self) -> None:
                self.killed = True

            def poll(self) -> int | None:
                return 0 if self.killed else None

            def wait(self, timeout: float | None = None) -> int:
                return 0

        fake_proc = _FakeProc()
        with (
            mock.patch.object(dom_sc.shutil, "which", return_value="/usr/bin/curl"),
            mock.patch.object(dom_sc.subprocess, "Popen", return_value=fake_proc),
        ):
            with self.assertRaises(ValueError):
                dom_sc._curl_get_bytes(
                    "https://www.camaraipora.sc.gov.br/proposicoes/1",
                    max_bytes=32,
                    allowed_hosts=frozenset({"www.camaraipora.sc.gov.br"}),
                )
        self.assertTrue(fake_proc.killed)

    def test_fetch_catalog_fails_closed_and_applies_limit_after_type_filter(
        self,
    ) -> None:
        city = load_city("ido")
        assert city.dom_sc is not None
        base_cfg = dataclasses.replace(
            city.dom_sc,
            years=(2026,),
            extra_act_ids=(),
            exclude_act_ids=(),
            delay_seconds=0.0,
            camara_resolucoes=None,
        )

        # Unexplained empty grid page without "Nenhum resultado encontrado" fails closed.
        with self.assertRaises(RuntimeError):
            dom_sc.fetch_dom_sc_catalog(
                base_cfg,
                fetch_html=lambda _url: "<html><body>Temporary glitch</body></html>",
            )

        # Explicit empty marker on page 1 succeeds cleanly.
        empty_result = dom_sc.fetch_dom_sc_catalog(
            base_cfg,
            fetch_html=lambda _url: (
                "<html><body>Nenhum resultado encontrado.</body></html>"
            ),
        )
        self.assertEqual(empty_result, [])

        # --limit applies after tipo_ids filtering: first row is DEC (3), second is LC (2).
        grid_two_types = """
        <div id="leis-municipio">
          <table class="items"><tbody>
            <tr>
              <td>05/03/2026</td><td>2026</td><td>1</td>
              <td>
                <a href="https://diariomunicipal.sc.gov.br/atos/101">DECRETO Nº 1/2026</a><br/>
                <b>Subcategoria:</b> Decretos<br/>
              </td>
            </tr>
            <tr>
              <td>06/03/2026</td><td>2026</td><td>5</td>
              <td>
                <a href="https://diariomunicipal.sc.gov.br/atos/102">LEI COMPLEMENTAR Nº 5/2026</a><br/>
                <b>Subcategoria:</b> Leis Complementares<br/>
              </td>
            </tr>
          </tbody></table>
        </div>
        """
        detail_dec = """
        <h4 class="media-heading">DECRETO Nº 1/2026</h4>
        <div class="field-label">Categoria</div><div class="field-value">Atos normativos</div>
        <div class="field-label">Subcategoria</div><div class="field-value">Decretos</div>
        <div class="field-label">Número</div><div class="field-value">1</div>
        <div class="field-label">Ano</div><div class="field-value">2026</div>
        <div class="field-label">Data de Publicação</div><div class="field-value">05/03/2026</div>
        """
        detail_lc = """
        <h4 class="media-heading">LEI COMPLEMENTAR Nº 5/2026</h4>
        <div class="field-label">Categoria</div><div class="field-value">Atos normativos</div>
        <div class="field-label">Subcategoria</div><div class="field-value">Leis Complementares</div>
        <div class="field-label">Número</div><div class="field-value">5</div>
        <div class="field-label">Ano</div><div class="field-value">2026</div>
        <div class="field-label">Data de Publicação</div><div class="field-value">06/03/2026</div>
        """

        def _fake_fetch(url: str) -> str:
            if "munView" in url:
                return grid_two_types
            if url.endswith("/atos/101"):
                return detail_dec
            if url.endswith("/atos/102"):
                return detail_lc
            raise AssertionError(f"Unexpected URL: {url}")

        filtered = dom_sc.fetch_dom_sc_catalog(
            base_cfg,
            tipo_ids=[2],
            limit=1,
            fetch_html=_fake_fetch,
        )
        self.assertEqual(len(filtered), 1)
        self.assertEqual(filtered[0].source_id, 102)
        self.assertEqual(filtered[0].tipo_sigla, "LC")

    def test_compact_layout_whitespace_collapses_cad_padding_only(self) -> None:
        normal = "Art. 1º   Fica autorizado.\n   I - item um.\n"
        out_normal, changed_normal = dom_sc.compact_layout_whitespace(normal)
        self.assertFalse(changed_normal)
        self.assertEqual(out_normal, normal)

        bloated = (
            "Art. 1º Fica autorizado.\n"
            + (" " * 4000 + "10.4" + " " * 200 + "\n\n\n\n\n") * 5
        )
        out_bloated, changed_bloated = dom_sc.compact_layout_whitespace(bloated)
        self.assertTrue(changed_bloated)
        self.assertIn("Art. 1º Fica autorizado.", out_bloated)
        self.assertIn("10.4", out_bloated)
        self.assertLess(len(out_bloated), 200)

    def test_signature_and_boundary_regexes_linear_on_wide_whitespace(self) -> None:
        import time

        from scripts.analyzers.estrutura import _RE_UNPARSED_ARTICLE_BOUNDARY
        from scripts.parse_norma import RE_SIGNATURE_END

        self.assertIsNotNone(RE_SIGNATURE_END.search("   -  Gabinete do Prefeito"))
        self.assertIsNotNone(_RE_UNPARSED_ARTICLE_BOUNDARY.search("  • Art, 2"))
        wide = (" " * 4000 + "0\n") * 200
        t0 = time.monotonic()
        self.assertIsNone(RE_SIGNATURE_END.search(wide))
        self.assertIsNone(_RE_UNPARSED_ARTICLE_BOUNDARY.search(wide))
        self.assertLess(time.monotonic() - t0, 2.0)


if __name__ == "__main__":
    unittest.main()
