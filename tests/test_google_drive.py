"""Offline fixture tests for the Google Drive public folder source adapter."""

from __future__ import annotations

import json
import tempfile
import unittest
from dataclasses import asdict, replace
from pathlib import Path

from scripts.analyze import analyze_corpus
from scripts.city_config import load_city
from scripts.extract_text import published_norma_text_sha256
from scripts.gen_site import generate_site
from scripts.parse_norma import parse_norma_text
from scripts.sources.google_drive import (
    GoogleDriveConfig,
    GoogleDriveFileOverride,
    GoogleDriveSection,
    build_google_drive_catalog_from_listings,
    derive_drive_source_id,
    extract_act_dates_from_text,
    fetch_google_drive_catalog,
    finalize_google_drive_catalog,
    parse_drive_filename,
    parse_embedded_folder_html,
    strip_appended_publication_pages,
)
from scripts.sources.sapl import NormaMeta


def _embed_html(entries: list[tuple[str, str, str]]) -> str:
    """Build synthetic Drive embeddedfolderview HTML for (kind, id, title) rows."""
    rows: list[str] = []
    for kind, eid, title in entries:
        if kind == "folder":
            href = f"https://drive.google.com/drive/folders/{eid}?usp=drive_web"
        else:
            href = f"https://drive.google.com/file/d/{eid}/view?usp=drive_web"
        rows.append(
            '<div class="flip-entry" tabindex="0">'
            '<div class="flip-entry-info">'
            f'<a href="{href}" target="_blank">'
            f'<div class="flip-entry-title">{title}</div>'
            "</a></div></div>"
        )
    return (
        '<html><body><div class="flip-entries">'
        + "\n".join(rows)
        + "</div></body></html>"
    )


class TestGoogleDriveAdapter(unittest.TestCase):
    def test_parse_embedded_folder_rejects_login_and_unknown_html(self) -> None:
        with self.assertRaisesRegex(ValueError, "login"):
            parse_embedded_folder_html(
                "<html><title>Sign in - Google Accounts</title></html>"
            )
        with self.assertRaisesRegex(ValueError, "Unrecognized"):
            parse_embedded_folder_html("<html><body><p>Error 500</p></body></html>")
        self.assertEqual(
            parse_embedded_folder_html('<div class="flip-entries"></div>'), []
        )

    def test_parse_drive_filename_filters_and_preserves_legitimate_subjects(
        self,
    ) -> None:
        self.assertEqual(
            parse_drive_filename(
                "Decreto Legislativo nº 075 2026 - Dispõe sobre aprovação de contas.pdf",
                filename_prefix="Decreto Legislativo",
            ),
            ("75", 2026, "Dispõe sobre aprovação de contas"),
        )
        # Ordinary act whose subject mentions "projeto" or "anexo" MUST be kept.
        self.assertEqual(
            parse_drive_filename(
                "Portaria 006 1999 - Nomeia membros para avaliação de projeto para construção de prédio do legislativo.pdf",
                filename_prefix="Portaria",
                folder_year=1999,
            ),
            (
                "6",
                1999,
                "Nomeia membros para avaliação de projeto para construção de prédio do legislativo",
            ),
        )
        # Pure-dash filler ementa becomes empty string, still kept as a valid act.
        self.assertEqual(
            parse_drive_filename(
                "Portaria 036 2016 ---------------------------------------------.pdf",
                filename_prefix="Portaria",
                folder_year=2016,
            ),
            ("36", 2016, ""),
        )
        # Non-PDFs, numeric scans, proposals/attachments, and placeholders are excluded.
        for rejected in (
            "Novo(a) Documento de Texto.txt",
            "123132.pdf",
            "Anexo-decreto-legislativo-001.pdf",
            "Anexo-projeto-de-decreto-legislativo-002.pdf",
            "Portaria 021 2015 - NÃO EMITIDA.pdf",
            "Portaria 033 2015 - (Ausente nos arquivos) Dispõe sobre diárias.pdf",
        ):
            self.assertIsNone(
                parse_drive_filename(
                    rejected, filename_prefix="Portaria", folder_year=2016
                ),
                rejected,
            )

    def test_build_catalog_ignores_non_year_subfolders_and_respects_exclusions(
        self,
    ) -> None:
        cfg = GoogleDriveConfig(
            estado="Paraná",
            municipio="Pato Bragado",
            delay_seconds=0.0,
            sections=(
                GoogleDriveSection(
                    folder_id="1DecretoRootFolderID",
                    portal_url="https://camarapatobragado.atende.net/cidadao/pagina/decretos-legislativos",
                    tipo_id=1,
                    tipo_sigla="DL",
                    tipo_descricao="Decreto Legislativo",
                    filename_prefix="Decreto Legislativo",
                    descend_year_folders=False,
                ),
                GoogleDriveSection(
                    folder_id="1PortariaRootFolderID",
                    portal_url="https://camarapatobragado.atende.net/cidadao/pagina/portarias",
                    tipo_id=2,
                    tipo_sigla="PRT",
                    tipo_descricao="Portaria",
                    filename_prefix="Portaria",
                    descend_year_folders=True,
                    exclude_file_ids=("1DuplicateCopyFileID",),
                ),
            ),
        )
        listings = {
            "1DecretoRootFolderID": _embed_html(
                [
                    (
                        "file",
                        "1Decreto001FileID001",
                        "Decreto Legislativo nº 001 1993 - Fixa subsídios.pdf",
                    ),
                    ("file", "1TxtFileID000000001", "Novo(a) Documento de Texto.txt"),
                    ("folder", "1IgnoredSubfolderID1", "Nova pasta"),
                ]
            ),
            "1PortariaRootFolderID": _embed_html(
                [
                    ("folder", "1Year1994FolderID001", "1994"),
                    ("folder", "1IgnoredNovaPastaID1", "Nova pasta"),
                ]
            ),
            "1Year1994FolderID001": _embed_html(
                [
                    (
                        "file",
                        "1Portaria001AFileID1",
                        "Portaria 001 1994 - Comissão Especial.pdf",
                    ),
                    (
                        "file",
                        "1Portaria001BFileID2",
                        "Portaria 001 1994 - Nomeia vereador substituto.pdf",
                    ),
                    (
                        "file",
                        "1DuplicateCopyFileID",
                        "Portaria 001 1994 - Comissão Especial (1).pdf",
                    ),
                    ("file", "1NumericScanFileID01", "123132.pdf"),
                    ("folder", "1NestedSubfolderID01", "Nova pasta"),
                ]
            ),
        }

        catalog = build_google_drive_catalog_from_listings(cfg, listings)
        self.assertEqual(len(catalog), 3)
        self.assertEqual([m.tipo_sigla for m in catalog], ["DL", "PRT", "PRT"])
        self.assertEqual(
            [m.url_norma for m in catalog],
            [
                "https://drive.google.com/file/d/1Decreto001FileID001/view",
                "https://drive.google.com/file/d/1Portaria001BFileID2/view",
                "https://drive.google.com/file/d/1Portaria001AFileID1/view",
            ]
            if derive_drive_source_id("1Portaria001BFileID2")
            < derive_drive_source_id("1Portaria001AFileID1")
            else [
                "https://drive.google.com/file/d/1Decreto001FileID001/view",
                "https://drive.google.com/file/d/1Portaria001AFileID1/view",
                "https://drive.google.com/file/d/1Portaria001BFileID2/view",
            ],
        )
        # fetch_google_drive_catalog fetches only root + 4-digit year folders, never Nova pasta.
        fetched_urls: list[str] = []

        def _fake_fetch(url: str) -> str:
            fetched_urls.append(url)
            for fid, html_body in listings.items():
                if f"id={fid}" in url:
                    return html_body
            raise AssertionError(f"Unexpected folder fetch: {url}")

        fetched_catalog = fetch_google_drive_catalog(cfg, fetch_html=_fake_fetch)
        self.assertEqual(fetched_catalog, catalog)
        self.assertEqual(len(fetched_urls), 3)

    def test_source_id_collision_raises(self) -> None:
        cfg = GoogleDriveConfig(
            estado="Paraná",
            municipio="Pato Bragado",
            delay_seconds=0.0,
            sections=(
                GoogleDriveSection(
                    folder_id="1DecretoRootFolderID",
                    portal_url="https://camarapatobragado.atende.net/cidadao/pagina/decretos-legislativos",
                    tipo_id=1,
                    tipo_sigla="DL",
                    tipo_descricao="Decreto Legislativo",
                    filename_prefix="Decreto Legislativo",
                    descend_year_folders=False,
                ),
            ),
        )
        listings = {
            "1DecretoRootFolderID": _embed_html(
                [
                    (
                        "file",
                        "1Decreto001FileID001",
                        "Decreto Legislativo nº 001 1993.pdf",
                    ),
                    (
                        "file",
                        "1Decreto002FileID002",
                        "Decreto Legislativo nº 002 1993.pdf",
                    ),
                ]
            )
        }
        with self.assertRaisesRegex(ValueError, "source_id collision"):
            build_google_drive_catalog_from_listings(
                cfg, listings, source_id_fn=lambda _fid: 200_000_001
            )

    def test_extract_act_dates_and_replayable_finalization(self) -> None:
        dl_text = (
            "Câmara Municipal de Pato Bragado\n"
            "DECRETO LEGISLATIVO Nº 073, DE 22 DE DEZEMBRO DE 2025.\n"
            "Art. 1º Ficam aprovadas as contas.\n"
        )
        data_iso, src, quote, pub_iso, _pub_q = extract_act_dates_from_text(
            dl_text, expected_year=2025, tipo_descricao="Decreto Legislativo"
        )
        self.assertEqual(data_iso, "2025-12-22")
        self.assertEqual(src, "pdf_header")
        self.assertIsNone(pub_iso)
        self.assertIn("22 DE DEZEMBRO DE 2025", quote or "")

        # A year that conflicts with expected_year must not reassign the act's legislature.
        data_mis, src_mis, _q_mis, _pub_mis, _pq_mis = extract_act_dates_from_text(
            dl_text, expected_year=2023, tipo_descricao="Decreto Legislativo"
        )
        self.assertIsNone(data_mis)
        self.assertIsNone(src_mis)

        prt_a_text = (
            "Câmara Municipal de Pato Bragado\n"
            "PORTARIA Nº 001, DE 10 DE JANEIRO DE 1994\n"
            "Art. 1º Constitui comissão especial.\n"
        )
        prt_b_text = (
            "Câmara Municipal de Pato Bragado\n"
            "PORTARIA Nº 001/1994\n"
            "Art. 1º Nomeia vereador substituto.\n"
            "Gabinete da Presidência da Câmara Municipal de Pato Bragado, em 18 de março de 1994.\n"
        )

        cfg = GoogleDriveConfig(
            estado="Paraná",
            municipio="Pato Bragado",
            delay_seconds=0.0,
            sections=(
                GoogleDriveSection(
                    folder_id="1PortariaRootFolderID",
                    portal_url="https://camarapatobragado.atende.net/cidadao/pagina/portarias",
                    tipo_id=2,
                    tipo_sigla="PRT",
                    tipo_descricao="Portaria",
                    filename_prefix="Portaria",
                    descend_year_folders=False,
                ),
            ),
        )
        listings = {
            "1PortariaRootFolderID": _embed_html(
                [
                    (
                        "file",
                        "1Portaria001AFileID1",
                        "Portaria 001 1994 - Comissão.pdf",
                    ),
                    (
                        "file",
                        "1Portaria001BFileID2",
                        "Portaria 001 1994 - Substituto.pdf",
                    ),
                ]
            )
        }
        catalog = build_google_drive_catalog_from_listings(cfg, listings)
        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp)
            sid_a = derive_drive_source_id("1Portaria001AFileID1")
            sid_b = derive_drive_source_id("1Portaria001BFileID2")
            (txt_dir / f"{sid_a}.txt").write_text(prt_a_text, encoding="utf-8")
            (txt_dir / f"{sid_b}.txt").write_text(prt_b_text, encoding="utf-8")

            final1, prov1 = finalize_google_drive_catalog(catalog, txt_dir, cfg)
            # Replaying finalization on already-finalized catalog produces identical output!
            final2, prov2 = finalize_google_drive_catalog(final1, txt_dir, cfg)
            self.assertEqual(final1, final2)
            self.assertEqual(prov1, prov2)
            by_sid = {m.source_id: m for m in final1}
            self.assertEqual(by_sid[sid_a].data, "1994-01-10")
            self.assertEqual(by_sid[sid_b].data, "1994-03-18")
            # Distinct dates produce distinct URNs for the two same-number acts!
            self.assertEqual(len({m.urn for m in final1}), 2)
            self.assertEqual(prov1[str(sid_a)]["data_source"], "pdf_header")
            self.assertEqual(prov1[str(sid_b)]["data_source"], "pdf_signature")

    def test_cited_law_in_portaria_preamble_is_never_mistaken_for_act_date(
        self,
    ) -> None:
        text = (
            "Câmara Municipal de Pato Bragado\n"
            "PORTARIA Nº 003/2026\n"
            "O Presidente, nos termos da Lei Municipal nº 227, de 21 de junho de 1996, RESOLVE:\n"
            "Art. 1º Concede férias.\n"
            "Gabinete do Presidente, 05 de janeiro de 2026.\n"
        )
        data_iso, src, _quote, _pub, _pub_q = extract_act_dates_from_text(
            text, expected_year=2026, tipo_descricao="Portaria"
        )
        self.assertEqual(data_iso, "2026-01-05")
        self.assertEqual(src, "pdf_signature")

        # Even when no 2026 date is present, never adopt cited Lei 1996 date.
        no_own_date = (
            "Câmara Municipal de Pato Bragado\n"
            "PORTARIA Nº 003/2026\n"
            "Nos termos da Lei Municipal nº 227, de 21 de junho de 1996.\n"
        )
        data_iso2, src2, _, _, _ = extract_act_dates_from_text(
            no_own_date, expected_year=2026, tipo_descricao="Portaria"
        )
        self.assertIsNone(data_iso2)
        self.assertIsNone(src2)

        # OCR variants: DATA |: ... de 1.995 and missing space before de.
        ocr_dl = (
            "Câmara Municipal de Pato Bragado\n"
            "DECRETO LEGISLATIVO Nº 008/95\n"
            "DATA |: 04de abril de 1.995.\n"
        )
        data_iso3, src3, _, _, _ = extract_act_dates_from_text(
            ocr_dl, expected_year=1995, tipo_descricao="Decreto Legislativo"
        )
        self.assertEqual(data_iso3, "1995-04-04")
        self.assertEqual(src3, "pdf_header")

        # Split-line OCR month and noisy Gabinete line in signature block.
        split_month = (
            "Câmara Municipal de Pato Bragado\n"
            "PORTARIA Nº 002/97\n"
            "RESOLVE EXONERAR servidor.\n"
            "Gabinete do Presidente da Camara Municipal de\n"
            "Pato Bragado, Estado do Parana, em 02 de janei\n"
            "ro de 1997.\n"
        )
        data_iso4, src4, _, _, _ = extract_act_dates_from_text(
            split_month, expected_year=1997, tipo_descricao="Portaria"
        )
        self.assertEqual(data_iso4, "1997-01-02")
        self.assertEqual(src4, "pdf_signature")

    def test_strip_appended_publication_pages_drops_diario_and_preserves_standalone(
        self,
    ) -> None:
        primary = "\n".join(
            [
                "Câmara Municipal de Pato Bragado",
                "Estado do Paraná",
                "",
                "PORTARIA Nº 004, DE 28 DE JANEIRO DE 2025",
                "EMENTA: DISPÕE SOBRE FORMAÇÃO DAS COMISSÕES PERMANENTES.",
                "A Mesa Diretiva da Câmara Municipal de Pato Bragado, RESOLVE:",
                "Art. 1º Constituir as Comissões Permanentes para o biênio 2025/2026.",
                "Parágrafo único. A diária destina-se a suprir despesas do",
                "Município de Pato Bragado - PR, com objetivo a seguir:",
                "Art. 2º As reuniões ordinárias serão realizadas às terças-feiras.",
                "Art. 3º Esta Portaria entra em vigor na data de sua publicação.",
                "Registre-se e Publique-se.",
                "Gabinete do Presidente, em 28 de janeiro de 2025.",
                "Presidente",
                "PUBLICADO NO DIÁRIO OFICIAL",
                "Edição 3261",
                "www.camarapatobragado.pr.gov.br",
                "",
            ]
        )
        appendix = (
            "De acordo com a Lei Municipal nº 1232 de 13 de Dezembro de 2011\n"
            "DIÁRIO OFICIAL ELETRÔNICO\n"
            "MUNICÍPIO DE PATO BRAGADO - PR\n"
            "Art. 2º Texto duplicado de outro ato no jornal.\n"
        )
        cleaned = strip_appended_publication_pages(primary + appendix)
        self.assertIn("Art. 3º Esta Portaria entra em vigor", cleaned)
        self.assertNotIn("DIÁRIO OFICIAL ELETRÔNICO", cleaned)
        self.assertNotIn("Texto duplicado de outro ato", cleaned)

        # A file whose entire content IS a Diário Oficial clipping must not be emptied.
        standalone_diario = (
            "De acordo com a Lei Municipal nº 1232 de 13 de Dezembro de 2011\n"
            "DIÁRIO OFICIAL ELETRÔNICO\n"
            "PORTARIA Nº 010/2020\n"
            "Art. 1º Concede férias.\n"
        )
        self.assertEqual(
            strip_appended_publication_pages(standalone_diario), standalone_diario
        )

    def test_closing_date_ignores_operative_revocation_and_effective_dates(
        self,
    ) -> None:
        # Mirrors PRT 25/2014 (sid=500616131): preamble + Art. 1º cites an earlier
        # same-year Portaria date before the real closing signature block.
        revoking_act = (
            "Câmara Municipal de Pato Bragado\n"
            "Estado do Paraná\n"
            "PORTARIA Nº 025/2014\n"
            "O Presidente da Câmara Municipal de Pato Bragado, no uso das atribuições "
            "que lhe são conferidas pelo Regimento Interno da Câmara Municipal,\n"
            "RESOLVE\n"
            "Art. 1º. REVOGAR a Portaria nº 005, de 30 de janeiro de 2014, a contar de "
            "1º de agosto de 2014.\n"
            "Gabinete do Presidente da Câmara Municipal de Pato\n"
            "Bragado, Estado do Paraná, em 08 de agosto de 2014.\n"
        )
        data_iso, src, _, _, _ = extract_act_dates_from_text(
            revoking_act, expected_year=2014, tipo_descricao="Portaria"
        )
        self.assertEqual(data_iso, "2014-08-08")
        self.assertEqual(src, "pdf_signature")

        # Without a genuine closing signature line, operative dates must not leak.
        operative_only = (
            "Câmara Municipal de Pato Bragado\n"
            "PORTARIA Nº 099/2014\n"
            "Art. 1º Lotado no Gabinete do Presidente da Câmara Municipal, a contar "
            "do dia 15 de março de 2014.\n"
        )
        data_iso2, src2, _, _, _ = extract_act_dates_from_text(
            operative_only, expected_year=2014, tipo_descricao="Portaria"
        )
        self.assertIsNone(data_iso2)
        self.assertIsNone(src2)

    def test_fetch_google_drive_catalog_accepts_one_shot_tipo_ids_iterator(
        self,
    ) -> None:
        dl_html = (
            '<div class="flip-entry">'
            '<a href="https://drive.google.com/file/d/1milJuet6C3WR5MHoqtc5-oUKaGpBGBa5/view">'
            '<div class="flip-entry-title">Decreto Legislativo 073 2023.pdf</div>'
            "</a></div>"
        )
        prt_html = (
            '<div class="flip-entry">'
            '<a href="https://drive.google.com/file/d/1B3HLO0RNKf0ha4m0bHqwAgxrtq3_KPQS/view">'
            '<div class="flip-entry-title">Portaria 001 2016.pdf</div>'
            "</a></div>"
        )
        cfg = GoogleDriveConfig(
            estado="Paraná",
            municipio="Pato Bragado",
            delay_seconds=0.0,
            sections=(
                GoogleDriveSection(
                    folder_id="1zoR7bqVvXuUDAQkdX71wrPxqxeF411ah",
                    portal_url="https://camarapatobragado.atende.net/cidadao/pagina/decretos-legislativos",
                    tipo_id=1,
                    tipo_sigla="DL",
                    tipo_descricao="Decreto Legislativo",
                    filename_prefix="Decreto Legislativo",
                    file_overrides=(
                        (
                            "1milJuet6C3WR5MHoqtc5-oUKaGpBGBa5",
                            GoogleDriveFileOverride(numero="73", ano=2025),
                        ),
                    ),
                ),
                GoogleDriveSection(
                    folder_id="1yOZtb2dcwXqOA0oCX-G_xLFRtBzHE2UX",
                    portal_url="https://camarapatobragado.atende.net/cidadao/pagina/portarias",
                    tipo_id=2,
                    tipo_sigla="PRT",
                    tipo_descricao="Portaria",
                    filename_prefix="Portaria",
                    descend_year_folders=False,
                    file_overrides=(
                        (
                            "1B3HLO0RNKf0ha4m0bHqwAgxrtq3_KPQS",
                            GoogleDriveFileOverride(numero="5"),
                        ),
                    ),
                ),
            ),
        )
        html_by_url = {
            "https://drive.google.com/embeddedfolderview?id=1zoR7bqVvXuUDAQkdX71wrPxqxeF411ah#list": dl_html,
            "https://drive.google.com/embeddedfolderview?id=1yOZtb2dcwXqOA0oCX-G_xLFRtBzHE2UX#list": prt_html,
        }
        # Passing a one-shot iterator must not exhaust before build_google_drive_catalog_from_listings.
        prt_only = fetch_google_drive_catalog(
            cfg,
            tipo_ids=iter([2]),
            fetch_html=lambda url: html_by_url[url],
        )
        self.assertEqual(len(prt_only), 1)
        self.assertEqual(prt_only[0].tipo_sigla, "PRT")
        self.assertEqual(prt_only[0].numero, "5")
        self.assertEqual(prt_only[0].ano, 2016)

        # Finalize replays file_overrides even on stale cached catalog entries.
        all_rows = fetch_google_drive_catalog(
            cfg, fetch_html=lambda url: html_by_url[url]
        )
        dl_row = next(r for r in all_rows if r.tipo_sigla == "DL")
        self.assertEqual(dl_row.numero, "73")
        self.assertEqual(dl_row.ano, 2025)
        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp)
            (txt_dir / f"{dl_row.source_id}.txt").write_text(
                "DECRETO LEGISLATIVO Nº 073, DE 22 DE DEZEMBRO DE 2025\n",
                encoding="utf-8",
            )
            stale_dl = replace(dl_row, numero="73", ano=2023)
            finalized, prov = finalize_google_drive_catalog([stale_dl], txt_dir, cfg)
            self.assertEqual(finalized[0].ano, 2025)
            self.assertEqual(finalized[0].data, "2025-12-22")
            self.assertEqual(prov[str(dl_row.source_id)]["data_source"], "pdf_header")

    def test_google_drive_site_text_matches_stripped_evidence_sha256_and_disclaimer(
        self,
    ) -> None:
        pbg = load_city("pbg")
        primary = "\n".join(
            [
                "Câmara Municipal de Pato Bragado",
                "Estado do Paraná",
                "",
                "PORTARIA Nº 004, DE 28 DE JANEIRO DE 2025",
                "EMENTA: DISPÕE SOBRE FORMAÇÃO DAS COMISSÕES PERMANENTES.",
                "A Mesa Diretiva da Câmara Municipal de Pato Bragado, RESOLVE:",
                "Art. 1º Constituir as Comissões Permanentes para o biênio 2025/2026.",
                "Parágrafo único. A diária destina-se a suprir despesas do",
                "Município de Pato Bragado - PR, com objetivo a seguir:",
                "Art. 2º As reuniões ordinárias serão realizadas às terças-feiras.",
                "Art. 3º Esta Portaria entra em vigor na data de sua publicação, revogadas as disposições em contrário.",
                "Registre-se e Publique-se.",
                "Gabinete do Presidente, em 28 de janeiro de 2025.",
                "Presidente",
                "PUBLICADO NO DIÁRIO OFICIAL",
                "Edição 3261",
                "www.camarapatobragado.pr.gov.br",
                "",
            ]
        )
        appendix = (
            "De acordo com a Lei Municipal nº 1232 de 13 de Dezembro de 2011\n"
            "DIÁRIO OFICIAL ELETRÔNICO\n"
            "MUNICÍPIO DE PATO BRAGADO - PR\n"
            "Art. 2º Texto duplicado de outro ato no jornal.\n"
        )
        raw_text = primary + appendix
        cleaned = strip_appended_publication_pages(raw_text)
        sid = derive_drive_source_id("1TestAppendixStrippingFileId000001")
        meta = NormaMeta(
            source_id=sid,
            urn="urn:lex:br;parana;pato.bragado:municipal:prt:2025-01-28;4",
            tipo_id=2,
            tipo_sigla="PRT",
            tipo_descricao="Portaria",
            numero="4",
            ano=2025,
            data="2025-01-28",
            data_publicacao=None,
            ementa="Dispõe sobre formação das comissões permanentes",
            url_norma="https://drive.google.com/file/d/1TestAppendixStrippingFileId000001/view",
            url_pdf="https://drive.google.com/uc?export=download&id=1TestAppendixStrippingFileId000001",
        )
        parsed = parse_norma_text(cleaned, norma_data=meta.data)
        achados, resumo = analyze_corpus(
            [meta],
            {meta.urn: parsed},
            city=pbg,
            usable_text_source_ids={sid},
        )
        self.assertTrue(achados)

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data"
            res_dir = root / "resultados"
            site_dir = root / "site"
            (data_dir / "txt").mkdir(parents=True)
            res_dir.mkdir(parents=True)
            (data_dir / "txt" / f"{sid}.txt").write_text(raw_text, encoding="utf-8")
            (data_dir / "catalog.json").write_text(
                json.dumps([asdict(meta)], ensure_ascii=False), encoding="utf-8"
            )
            achados_payload = [asdict(a) for a in achados]
            (res_dir / "achados.json").write_text(
                json.dumps(achados_payload, ensure_ascii=False), encoding="utf-8"
            )
            (res_dir / "resumo.json").write_text(
                json.dumps(resumo, ensure_ascii=False), encoding="utf-8"
            )
            generate_site(
                res_dir,
                site_dir / "index.html",
                data_dir=data_dir,
                use_cache=False,
                city=pbg,
            )

            year_txt = json.loads(
                (site_dir / "txt" / "2025.json").read_text(encoding="utf-8")
            )
            published = year_txt[str(sid)]
            self.assertNotIn("DIÁRIO OFICIAL ELETRÔNICO", published)
            self.assertEqual(published, cleaned)
            for item in achados_payload:
                for ev in item["evidencias"]:
                    if ev["tipo_fonte"] != "texto_extraido":
                        continue
                    self.assertEqual(
                        published_norma_text_sha256(published), ev["sha256"]
                    )
                    self.assertEqual(
                        published[ev["inicio"] : ev["fim"]], ev["trecho_exato"]
                    )

            html = (site_dir / "index.html").read_text(encoding="utf-8")
            self.assertIn("metadados do", html)
            self.assertIn("catálogo oficial.", html)
            self.assertNotIn(
                'ou dos\n      metadados do\n      <abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr>',
                html,
            )

    def test_analyze_reconciles_normas_com_texto_when_acts_share_urn(self) -> None:
        pbg = load_city("pbg")
        shared_urn = "urn:lex:br;parana;pato.bragado:municipal:prt:1997;1"
        metas = [
            NormaMeta(
                source_id=659942592,
                urn=shared_urn,
                tipo_id=2,
                tipo_sigla="PRT",
                tipo_descricao="Portaria",
                numero="1",
                ano=1997,
                data="",
                data_publicacao=None,
                ementa="Concede férias",
                url_norma="https://drive.google.com/file/d/1SharedUrnTestFileId00000000001/view",
                url_pdf="https://drive.google.com/uc?export=download&id=1SharedUrnTestFileId00000000001",
            ),
            NormaMeta(
                source_id=1469300715,
                urn=shared_urn,
                tipo_id=2,
                tipo_sigla="PRT",
                tipo_descricao="Portaria",
                numero="1",
                ano=1997,
                data="",
                data_publicacao=None,
                ementa="Exonera servidor",
                url_norma="https://drive.google.com/file/d/1SharedUrnTestFileId00000000002/view",
                url_pdf="https://drive.google.com/uc?export=download&id=1SharedUrnTestFileId00000000002",
            ),
        ]
        _, resumo = analyze_corpus(
            metas,
            {},
            city=pbg,
            usable_text_source_ids={659942592, 1469300715},
        )
        self.assertEqual(resumo["normas_com_texto"], 2)
        self.assertEqual(resumo["normas_analisadas_texto"], 0)
        self.assertEqual(
            resumo["achados_por_legislatura"]["reconciliacao"][
                "normas_com_texto_total"
            ],
            resumo["normas_com_texto"],
        )


if __name__ == "__main__":
    unittest.main()
