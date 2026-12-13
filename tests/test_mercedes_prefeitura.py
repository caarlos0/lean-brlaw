"""Offline unit tests for the Mercedes composite Prefeitura + SAPL source adapter."""

from __future__ import annotations

import tempfile
import unittest
from pathlib import Path

from scripts import city_config, gen_site, run_mcr
from scripts.city_config import load_city
from scripts.sources.mercedes_prefeitura import (
    PREFEITURA_SOURCE_ID_BASE,
    PrefeituraConfig,
    build_prefeitura_catalog_from_pages,
    derive_prefeitura_source_id,
    detect_lc_from_text,
    extract_dates_from_text,
    finalize_mercedes_catalog,
    normalize_sapl_norma,
    parse_ementario_dates,
    parse_ementario_href,
    parse_leis_subcategories,
)
from scripts.sources.sapl import NormaMeta, SaplConfig

PREF_CFG = PrefeituraConfig(
    base_url="https://www.mercedes.pr.gov.br",
    catalog_path="/legislacao.php",
    category="Leis",
    lc_subcategory_id=44,
    lom_subcategory_id=30,
    delay_seconds=0.0,
)

SAPL_CFG = SaplConfig(
    base_url="https://sapl.mercedes.pr.leg.br",
    estado="Paraná",
    municipio="Mercedes",
    esfera="M",
    delay_seconds=0.0,
)


def _anexo(href: str, title: str) -> str:
    return (
        f'<li class="anexo-item">'
        f'<a href="{href}"><div class="anexo-nome">{title}</div></a>'
        f"</li>"
    )


class TestMercedesPrefeituraAdapter(unittest.TestCase):
    def test_parse_leis_subcategories_and_ementario_href(self) -> None:
        html = """
        <select name="sub" data-categoria="Leis">
          <option value="121">2026</option>
          <option value="2">1993</option>
          <option value="44">LEIS COMPLEMENTARES</option>
          <option value="30">LEI ORGÂNICA</option>
          <option value="8">PPA</option>
        </select>
        <a href="files/ementario-18-05-2026.pdf">Ementário das Leis</a>
        """
        subs = parse_leis_subcategories(html, category="Leis")
        self.assertEqual(
            subs,
            [
                (121, "2026"),
                (2, "1993"),
                (44, "LEIS COMPLEMENTARES"),
                (30, "LEI ORGÂNICA"),
                (8, "PPA"),
            ],
        )
        self.assertEqual(parse_ementario_href(html), "files/ementario-18-05-2026.pdf")

    def test_build_catalog_handles_accents_non_pdfs_duplicates_and_lc_years(
        self,
    ) -> None:
        html_1993 = "\n".join(
            [
                _anexo(
                    "arquivos/1993/01/LEI 001 - Estrutura.pdf",
                    "LEI Nº 001/1993 - Dispõe sobre a estrutura administrativa.",
                ),
                _anexo(
                    "arquivos/1993/01/LEI 001 - Estrutura.pdf",
                    "LEI Nº 001/1993 - Duplicata exata da mesma URL.",
                ),
                _anexo("arquivos/2019/01/teste.png", "arquivo teste"),
            ]
        )
        html_2013 = _anexo(
            "arquivos/2013/05/LEI 1226 - Criação.odt",
            "LEI 1226/2013 - Arquivo em ODT sem PDF.",
        )
        lc_html = _anexo(
            "arquivos/2021/05/LC 057.pdf",
            "LEI COMPLEMENTAR Nº 057 - Altera o código tributário.",
        )

        entries = build_prefeitura_catalog_from_pages(
            PREF_CFG,
            SAPL_CFG,
            yearly_pages={1993: html_1993, 2013: html_2013},
            lc_page_html=lc_html,
        )
        by_key = {(e.tipo_sigla, e.numero, e.ano): e for e in entries}
        self.assertEqual(len(entries), 3)

        lo1 = by_key[("LO", "1", 1993)]
        self.assertEqual(
            lo1.url_pdf,
            "https://www.mercedes.pr.gov.br/arquivos/1993/01/LEI%20001%20-%20Estrutura.pdf",
        )
        self.assertEqual(lo1.url_norma, lo1.url_pdf)
        self.assertEqual(lo1.ementa, "Dispõe sobre a estrutura administrativa.")
        self.assertGreaterEqual(lo1.source_id, PREFEITURA_SOURCE_ID_BASE)

        # Non-PDF stays in catalog with url_pdf=None and encoded url_norma.
        lo1226 = by_key[("LO", "1226", 2013)]
        self.assertIsNone(lo1226.url_pdf)
        self.assertEqual(
            lo1226.url_norma,
            "https://www.mercedes.pr.gov.br/arquivos/2013/05/LEI%201226%20-%20Cria%C3%A7%C3%A3o.odt",
        )

        # LC without year in title infers year from URL path /YYYY/MM/.
        lc57 = by_key[("LC", "57", 2021)]
        self.assertEqual(lc57.ementa, "Altera o código tributário.")

    def test_secondary_attachments_keep_genuine_duplicates_and_drop_erratas(
        self,
    ) -> None:
        html_2010 = "\n".join(
            [
                _anexo(
                    "arquivos/2010/01/LEI 1013 A.pdf", "LEI Nº 1013/2010 - Primeira"
                ),
                _anexo("arquivos/2010/02/LEI 1013 B.pdf", "LEI Nº 1013/2010 - Segunda"),
                _anexo(
                    "arquivos/2010/03/ERRATA LEI 1013.pdf",
                    "LEI Nº 1013/2010 - ERRATA",
                ),
                _anexo(
                    "arquivos/2010/04/LEI 1020 ANEXO.pdf",
                    "LEI Nº 1020/2010 (ANEXO) - Anexo órfão",
                ),
            ]
        )
        entries = build_prefeitura_catalog_from_pages(
            PREF_CFG, SAPL_CFG, yearly_pages={2010: html_2010}
        )
        urls = [e.url_norma for e in entries]
        self.assertEqual(len(entries), 3)
        self.assertIn(
            "https://www.mercedes.pr.gov.br/arquivos/2010/01/LEI%201013%20A.pdf", urls
        )
        self.assertIn(
            "https://www.mercedes.pr.gov.br/arquivos/2010/02/LEI%201013%20B.pdf", urls
        )
        self.assertIn(
            "https://www.mercedes.pr.gov.br/arquivos/2010/04/LEI%201020%20ANEXO.pdf",
            urls,
        )

    def test_source_id_derivation_is_deterministic_and_collision_checked(self) -> None:
        sid1 = derive_prefeitura_source_id("arquivos/1993/01/LEI 001.pdf")
        sid2 = derive_prefeitura_source_id("arquivos/1993/01/LEI 001.pdf")
        sid3 = derive_prefeitura_source_id("arquivos/1993/01/LEI 002.pdf")
        self.assertEqual(sid1, sid2)
        self.assertNotEqual(sid1, sid3)
        self.assertGreaterEqual(sid1, PREFEITURA_SOURCE_ID_BASE)

        html = "\n".join(
            [
                _anexo("arquivos/1993/01/LEI 001.pdf", "LEI Nº 001/1993 - A"),
                _anexo("arquivos/1993/01/LEI 002.pdf", "LEI Nº 002/1993 - B"),
            ]
        )
        with self.assertRaisesRegex(ValueError, "collision"):
            build_prefeitura_catalog_from_pages(
                PREF_CFG,
                SAPL_CFG,
                yearly_pages={1993: html},
                source_id_fn=lambda _rel: PREFEITURA_SOURCE_ID_BASE + 99,
            )

    def test_normalize_sapl_norma_maps_leo_and_reg(self) -> None:
        leo = NormaMeta(
            source_id=1476,
            tipo_id=7,
            tipo_sigla="LEO",
            tipo_descricao="Lei Orgânica",
            numero="1",
            ano=1993,
            data="1993-09-13",
            data_publicacao=None,
            ementa="Lei Orgânica",
            url_pdf="https://sapl.mercedes.pr.leg.br/media/lom.pdf",
            url_norma="https://sapl.mercedes.pr.leg.br/norma/1476",
            urn="urn:lex:br;parana;mercedes:municipal:lei.organica:1993-09-13;1",
        )
        reg = NormaMeta(
            source_id=1475,
            tipo_id=6,
            tipo_sigla="REG",
            tipo_descricao="Regimento Interno",
            numero="1",
            ano=2026,
            data="2026-06-15",
            data_publicacao=None,
            ementa="Regimento Interno",
            url_pdf="https://sapl.mercedes.pr.leg.br/media/ri.pdf",
            url_norma="https://sapl.mercedes.pr.leg.br/norma/1475",
            urn="urn:lex:br;parana;mercedes:municipal:norma:2026-06-15;1",
        )
        n_leo = normalize_sapl_norma(leo, SAPL_CFG)
        n_reg = normalize_sapl_norma(reg, SAPL_CFG)
        self.assertEqual(n_leo.tipo_sigla, "LOM")
        self.assertEqual(n_reg.tipo_sigla, "RI")

    def test_parse_ementario_dates_validates_year_and_rejects_typos(self) -> None:
        text = "\n".join(
            [
                "001/93 15/01/1993 Dispõe sobre a estrutura administrativa.",
                "1958/2026 15/04/2025 Typo de ano no ementário.",
                "1966/2026 07/05/2026 Autoriza abertura de crédito.",
                "1967/2026 08/05/2026 Primeira data.",
                "1967/2026 09/05/2026 Segunda data conflitante.",
            ]
        )
        dates = parse_ementario_dates(text)
        self.assertEqual(dates[("1", 1993)], "1993-01-15")
        self.assertEqual(dates[("1966", 2026)], "2026-05-07")
        self.assertNotIn(("1958", 2026), dates)
        self.assertNotIn(("1967", 2026), dates)

    def test_extract_dates_preserves_publicacao_anterior_a_sancao(self) -> None:
        # Must NOT suppress data_publicacao < data so publicacao_anterior_a_sancao still fires.
        text = (
            "LEI ORDINÁRIA Nº 1500/2020, DE 20 DE MAIO DE 2020.\n"
            "Art. 1º Fica autorizado.\n"
            "Publicado no Diário Oficial em 18/05/2020.\n"
        )
        data_iso, data_src, _dq, pub_iso, _pq = extract_dates_from_text(text, 2020)
        self.assertEqual(data_iso, "2020-05-20")
        self.assertEqual(data_src, "pdf_header")
        self.assertEqual(pub_iso, "2020-05-18")

        # Closing signature date fallback works when header has no date.
        closing_text = (
            "LEI Nº 010/1993.\n"
            "Gabinete do Prefeito do Município de Mercedes, Estado do Paraná, "
            "em 12 de março de 1993.\n"
        )
        c_data, c_src, _cdq, c_pub, _cpq = extract_dates_from_text(closing_text, 1993)
        self.assertEqual(c_data, "1993-03-12")
        self.assertEqual(c_src, "pdf_signature")
        self.assertIsNone(c_pub)

    def test_detect_lc_from_text_and_finalize_catalog(self) -> None:
        self.assertTrue(
            detect_lc_from_text(
                "LEI COMPLEMENTAR Nº 077/2026, DE 10 DE MARÇO DE 2026.\nArt. 1º...",
                "77",
            )
        )
        self.assertFalse(
            detect_lc_from_text(
                "LEI ORDINÁRIA Nº 1950/2026.\nAltera a Lei Complementar nº 001/1997.",
                "1950",
            )
        )

        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp) / "txt"
            txt_dir.mkdir()
            sid_lc = derive_prefeitura_source_id("arquivos/2026/03/LEI 077.pdf")
            sid_em = derive_prefeitura_source_id("arquivos/1993/01/LEI 001.pdf")
            (txt_dir / f"{sid_lc}.txt").write_text(
                "LEI COMPLEMENTAR Nº 077/2026, DE 10 DE MARÇO DE 2026.\nArt. 1º Texto.\n",
                encoding="utf-8",
            )
            (txt_dir / f"{sid_em}.txt").write_text(
                "LEI Nº 001/1993.\nArt. 1º Sem data no corpo.\n",
                encoding="utf-8",
            )
            catalog = [
                NormaMeta(
                    source_id=sid_lc,
                    tipo_id=101,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                    numero="77",
                    ano=2026,
                    data="",
                    data_publicacao=None,
                    ementa="Uploaded under 2026 yearly page",
                    url_pdf="https://www.mercedes.pr.gov.br/arquivos/2026/03/LEI%20077.pdf",
                    url_norma="https://www.mercedes.pr.gov.br/arquivos/2026/03/LEI%20077.pdf",
                    urn="urn:lex:br;parana;mercedes:municipal:lei:2026;77",
                ),
                NormaMeta(
                    source_id=sid_em,
                    tipo_id=101,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                    numero="1",
                    ano=1993,
                    data="",
                    data_publicacao=None,
                    ementa="Primeira lei",
                    url_pdf="https://www.mercedes.pr.gov.br/arquivos/1993/01/LEI%20001.pdf",
                    url_norma="https://www.mercedes.pr.gov.br/arquivos/1993/01/LEI%20001.pdf",
                    urn="urn:lex:br;parana;mercedes:municipal:lei:1993;1",
                ),
            ]
            updated, provenance = finalize_mercedes_catalog(
                catalog,
                txt_dir,
                SAPL_CFG,
                ementario_dates={("1", 1993): "1993-01-15"},
            )
            lc_item, em_item = updated
            self.assertEqual(lc_item.tipo_sigla, "LC")
            self.assertEqual(lc_item.data, "2026-03-10")
            self.assertIn("lei.complementar:2026-03-10;77", lc_item.urn)
            self.assertTrue(provenance[str(sid_lc)]["promoted_to_lc"])
            self.assertEqual(provenance[str(sid_lc)]["data_source"], "pdf_header")

            self.assertEqual(em_item.tipo_sigla, "LO")
            self.assertEqual(em_item.data, "1993-01-15")
            self.assertIn("lei:1993-01-15;1", em_item.urn)
            self.assertEqual(provenance[str(sid_em)]["data_source"], "ementario")

    def test_extract_corpus_texts_finalizes_before_parsing_and_skips_duplicate_urns(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            pdf_dir = root / "pdfs"
            txt_dir = root / "txt"
            txt_dir.mkdir(parents=True)
            sid_a = PREFEITURA_SOURCE_ID_BASE + 1
            sid_b = PREFEITURA_SOURCE_ID_BASE + 2
            sid_c = PREFEITURA_SOURCE_ID_BASE + 3
            (txt_dir / f"{sid_a}.txt").write_text(
                "LEI COMPLEMENTAR Nº 077/2026, DE 10 DE MARÇO DE 2026.\nArt. 1º Teste.\n",
                encoding="utf-8",
            )
            (txt_dir / f"{sid_b}.txt").write_text("Art. 1º Dup B.\n", encoding="utf-8")
            (txt_dir / f"{sid_c}.txt").write_text("Art. 1º Dup C.\n", encoding="utf-8")
            catalog = [
                NormaMeta(
                    source_id=sid_a,
                    tipo_id=101,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                    numero="77",
                    ano=2026,
                    data="",
                    data_publicacao=None,
                    ementa="LC 77",
                    url_pdf="https://www.mercedes.pr.gov.br/77.pdf",
                    url_norma="https://www.mercedes.pr.gov.br/77.pdf",
                    urn="urn:lex:br;parana;mercedes:municipal:lei:2026;77",
                ),
                NormaMeta(
                    source_id=sid_b,
                    tipo_id=101,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                    numero="1013",
                    ano=2010,
                    data="",
                    data_publicacao=None,
                    ementa="Dup B",
                    url_pdf="https://www.mercedes.pr.gov.br/1013a.pdf",
                    url_norma="https://www.mercedes.pr.gov.br/1013a.pdf",
                    urn="urn:lex:br;parana;mercedes:municipal:lei:2010;1013",
                ),
                NormaMeta(
                    source_id=sid_c,
                    tipo_id=101,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                    numero="1013",
                    ano=2010,
                    data="",
                    data_publicacao=None,
                    ementa="Dup C",
                    url_pdf="https://www.mercedes.pr.gov.br/1013b.pdf",
                    url_norma="https://www.mercedes.pr.gov.br/1013b.pdf",
                    urn="urn:lex:br;parana;mercedes:municipal:lei:2010;1013",
                ),
            ]

            def finalize(items: list[NormaMeta]) -> list[NormaMeta]:
                updated, _ = finalize_mercedes_catalog(items, txt_dir, SAPL_CFG)
                return updated

            parsed_by_urn, usable_ids, _ = run_mcr.extract_corpus_texts(
                catalog,
                pdf_dir,
                txt_dir,
                skip_download=True,
                use_ocr=False,
                workers=1,
                finalize_catalog_fn=finalize,
            )
            self.assertEqual(usable_ids, {sid_a, sid_b, sid_c})
            expected_urn = (
                "urn:lex:br;parana;mercedes:municipal:lei.complementar:2026-03-10;77"
            )
            self.assertIn(expected_urn, parsed_by_urn)
            # Duplicate ambiguous URN must not be silently clobbered into parsed_by_urn.
            self.assertNotIn(
                "urn:lex:br;parana;mercedes:municipal:lei:2010;1013", parsed_by_urn
            )

    def test_gen_site_uses_prefeitura_urls_without_synthesizing_sapl_norma_links(
        self,
    ) -> None:
        mer = load_city("mer")
        pref_url = "https://www.mercedes.pr.gov.br/arquivos/2020/05/LEI%201500.pdf"
        pref_row = {
            "id": "MER-00001",
            "categoria": "data_impossivel",
            "norma_origem": "LO 1500/2020",
            "detalhe": "Data impossível 31/11/2020",
            "url_origem": pref_url,
            "evidencias": [
                {
                    "tipo_fonte": "texto_extraido",
                    "source_id": PREFEITURA_SOURCE_ID_BASE + 123,
                    "linha_inicio": 4,
                    "trecho_exato": "31 de novembro de 2020",
                }
            ],
        }
        meta = gen_site._pipeline_example_meta(pref_row, mer)
        self.assertEqual(meta["source_href"], pref_url)
        self.assertEqual(meta["source_label"], "Consultar norma na fonte oficial")
        self.assertNotIn("/norma/", meta["source_href"])

        sapl_url = "https://sapl.mercedes.pr.leg.br/norma/1476"
        sapl_row = {
            **pref_row,
            "url_origem": sapl_url,
            "evidencias": [
                {
                    "tipo_fonte": "texto_extraido",
                    "source_id": 1476,
                    "linha_inicio": 2,
                    "trecho_exato": "31 de novembro de 1993",
                }
            ],
        }
        sapl_meta = gen_site._pipeline_example_meta(sapl_row, mer)
        self.assertEqual(sapl_meta["source_href"], sapl_url)
        self.assertEqual(sapl_meta["source_label"], "Consultar norma no SAPL")

        # Fallback with empty url_origem must NOT synthesize /norma/<synthetic_id>.
        missing_url_row = {**pref_row, "url_origem": ""}
        fallback_meta = gen_site._pipeline_example_meta(missing_url_row, mer)
        self.assertEqual(fallback_meta["source_href"], mer.source_url)
        self.assertEqual(fallback_meta["source_label"], "Consultar portal oficial")

    def test_render_city_source_slot_for_sapl_and_composite_cities(self) -> None:
        from scripts.site_footer import render_city_source_slot

        sapl_only = render_city_source_slot("https://sapl.example/")
        self.assertIn("https://sapl.example/", sapl_only)
        self.assertNotIn("Prefeitura de", sapl_only)

        composite = render_city_source_slot(
            "https://sapl.mercedes.pr.leg.br/",
            source_url="https://www.mercedes.pr.gov.br/legislacao.php",
            city_name="Mercedes & <PR>",
            is_sapl_only=False,
        )
        self.assertIn("https://www.mercedes.pr.gov.br/legislacao.php", composite)
        self.assertIn("Prefeitura de Mercedes &amp; &lt;PR&gt;", composite)
        self.assertIn("https://sapl.mercedes.pr.leg.br/", composite)

    def test_city_config_rejects_invalid_prefeitura_config(self) -> None:
        raw_registry = city_config.REGISTRY_PATH.read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "cities.toml"
            # Missing [cities.mer.prefeitura]
            p.write_text(
                raw_registry.replace("[cities.mer.prefeitura]", "[cities.mer.other]"),
                encoding="utf-8",
            )
            with self.assertRaises(ValueError):
                city_config.load_city("mer", path=p)

            # Invalid catalog_path (missing leading /)
            p.write_text(
                raw_registry.replace(
                    'catalog_path = "/legislacao.php"',
                    'catalog_path = "legislacao.php"',
                ),
                encoding="utf-8",
            )
            with self.assertRaisesRegex(ValueError, "catalog_path"):
                city_config.load_city("mer", path=p)


if __name__ == "__main__":
    unittest.main()
