"""Offline fixture tests for the prefeitura_html source adapter and non-SAPL site rendering."""

from __future__ import annotations

import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from scripts import gen_site, run_mcr
from scripts.city_config import load_city
from scripts.sources.prefeitura_html import (
    PrefeituraHtmlConfig,
    PrefeituraHtmlSection,
    _decode_c1_cp1252,
    _parse_dmy_date,
    canonical_url_key,
    iter_normas,
    normalize_norm_number,
    parse_legislation_table,
    stable_source_id_from_url,
)

SAMPLE_LEIS_HTML = """<!doctype html>
<html lang="pt-BR">
<body>
<table id="example" class="table">
  <thead>
    <tr>
      <th>Nº</th><th>Ano</th><th>Ementa</th><th>Data</th><th>Ações</th><th></th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>0001</td>
      <td>1977</td>
      <td>Disp\x95e sobre o \x93or\xe7amento\x94 municipal.</td>
      <td>15/03/1977</td>
      <td><a href="https://novasantarosa.pr.gov.br/publicacoes/uploads/leis/001-1977.pdf" target="_blank">Visualizar</a></td>
      <td><a href="/publicacoes/uploads/leis/001-1977.pdf" download>Baixar</a></td>
    </tr>
    <tr>
      <td>2236</td>
      <td>2024</td>
      <td>Altera a Lei 2.100/2022 &amp; d\xe1 outras provid\xeancias.</td>
      <td>14/08/2024</td>
      <td><a href="/publicacoes/uploads/leis/2236-2024_1723640543.pdf">Visualizar</a></td>
      <td></td>
    </tr>
  </tbody>
</table>
</body>
</html>
"""

SAMPLE_LOM_HTML = """<!doctype html>
<html lang="pt-BR">
<body>
<table>
  <tbody>
    <tr>
      <td>0001</td>
      <td>2006</td>
      <td>Lei Orgânica do Município de Nova Santa Rosa</td>
      <td>10/11/2006</td>
      <td><a href="http://novasantarosa.pr.gov.br/publicacoes/uploads/leiorganica/001-2006_1552330685.pdf">Visualizar</a></td>
      <td></td>
    </tr>
    <tr>
      <td>0009</td>
      <td>2009</td>
      <td>Emenda complementar de estrutura administrativa</td>
      <td>18/06/2009</td>
      <td><a href="https://novasantarosa.pr.gov.br/publicacoes/uploads/leis/0009-2009.pdf">Visualizar</a></td>
      <td></td>
    </tr>
    <tr>
      <td>0000</td>
      <td>2018</td>
      <td>Caderno informativo (não normativo)</td>
      <td>01/05/2018</td>
      <td><a href="https://novasantarosa.pr.gov.br/publicacoes/uploads/leis/0000-2018.pdf">Visualizar</a></td>
      <td></td>
    </tr>
  </tbody>
</table>
</body>
</html>
"""


class TestPrefeituraHtmlAdapter(unittest.TestCase):
    def test_helpers_normalize_numbers_dates_and_c1_chars(self) -> None:
        self.assertEqual(normalize_norm_number("0001"), "1")
        self.assertEqual(normalize_norm_number("0000"), "0")
        self.assertEqual(normalize_norm_number("0042-A"), "0042-A")
        self.assertEqual(_parse_dmy_date("10/11/2006"), "2006-11-10")
        self.assertEqual(_decode_c1_cp1252("\x93teste\x94 \x96 fim"), "“teste” – fim")
        self.assertIsNone(_parse_dmy_date("31/02/2024"))

    def test_stable_source_id_is_deterministic_and_canonicalizes_url(self) -> None:
        u1 = "https://NovaSantaRosa.PR.gov.br/publicacoes/uploads/leiorganica/001-2006_1552330685.pdf"
        u2 = "http://novasantarosa.pr.gov.br/publicacoes/uploads/leiorganica/001-2006_1552330685.pdf#page=1"
        self.assertEqual(canonical_url_key(u1), canonical_url_key(u2))
        sid1 = stable_source_id_from_url(u1)
        sid2 = stable_source_id_from_url(u2)
        self.assertEqual(sid1, sid2)
        self.assertEqual(sid1, 452429049)
        self.assertGreater(sid1, 0)
        self.assertLessEqual(sid1, 0x7FFFFFFF)

    def test_parse_legislation_table_repairs_c1_and_resolves_relative_pdf(self) -> None:
        section = PrefeituraHtmlSection(
            path="/legislacao/leis/",
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
        )
        cfg = PrefeituraHtmlConfig(
            base_url="https://novasantarosa.pr.gov.br",
            estado="Paraná",
            municipio="Nova Santa Rosa",
            esfera="M",
            delay_seconds=0.0,
            sections=(section,),
        )
        rows = parse_legislation_table(
            SAMPLE_LEIS_HTML,
            cfg=cfg,
            section=section,
            page_url="https://novasantarosa.pr.gov.br/legislacao/leis/",
        )
        self.assertEqual(len(rows), 2)
        self.assertEqual(rows[0].numero, "1")
        self.assertEqual(rows[0].ano, 1977)
        self.assertEqual(rows[0].data, "1977-03-15")
        self.assertEqual(rows[0].ementa, "Disp•e sobre o “orçamento” municipal.")
        self.assertEqual(
            rows[0].url_pdf,
            "https://novasantarosa.pr.gov.br/publicacoes/uploads/leis/001-1977.pdf",
        )
        self.assertEqual(rows[1].numero, "2236")
        self.assertEqual(
            rows[1].url_pdf,
            "https://novasantarosa.pr.gov.br/publicacoes/uploads/leis/2236-2024_1723640543.pdf",
        )

    def test_iter_normas_filters_numbers_caches_shared_page_and_builds_urns(
        self,
    ) -> None:
        cfg = PrefeituraHtmlConfig(
            base_url="https://novasantarosa.pr.gov.br",
            estado="Paraná",
            municipio="Nova Santa Rosa",
            esfera="M",
            delay_seconds=0.0,
            sections=(
                PrefeituraHtmlSection(
                    path="/legislacao/leis/",
                    tipo_id=1,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                ),
                PrefeituraHtmlSection(
                    path="/legislacao/lei-organica/",
                    tipo_id=3,
                    tipo_sigla="LOM",
                    tipo_descricao="Lei Orgânica do Município",
                    include_numbers=("1",),
                ),
                PrefeituraHtmlSection(
                    path="/legislacao/lei-organica/",
                    tipo_id=2,
                    tipo_sigla="LC",
                    tipo_descricao="Lei Complementar",
                    exclude_numbers=("1", "0"),
                ),
            ),
        )
        pages = {
            "https://novasantarosa.pr.gov.br/legislacao/leis/": SAMPLE_LEIS_HTML,
            "https://novasantarosa.pr.gov.br/legislacao/lei-organica/": SAMPLE_LOM_HTML,
        }
        with mock.patch(
            "scripts.sources.prefeitura_html.fetch_html",
            side_effect=lambda url, **_: pages[url],
        ) as fetch_mock:
            normas = iter_normas(cfg, tipo_ids=[1, 2, 3])

        # /legislacao/lei-organica/ is used by two sections but fetched only once.
        self.assertEqual(fetch_mock.call_count, 2)
        self.assertEqual(len(normas), 4)
        by_sigla = {n.tipo_sigla: [] for n in normas}
        for n in normas:
            by_sigla[n.tipo_sigla].append(n)
        self.assertEqual([n.numero for n in by_sigla["LO"]], ["1", "2236"])
        self.assertEqual([n.numero for n in by_sigla["LOM"]], ["1"])
        self.assertEqual([n.numero for n in by_sigla["LC"]], ["9"])

        lom = by_sigla["LOM"][0]
        self.assertEqual(lom.source_id, 452429049)
        self.assertEqual(
            lom.urn,
            "urn:lex:br;parana;nova.santa.rosa:municipal:lei.organica:2006-11-10;1",
        )
        self.assertEqual(
            lom.url_norma,
            "https://novasantarosa.pr.gov.br/publicacoes/uploads/leiorganica/001-2006_1552330685.pdf",
        )

    def test_iter_normas_detects_source_id_collision(self) -> None:
        cfg = PrefeituraHtmlConfig(
            base_url="https://novasantarosa.pr.gov.br",
            estado="Paraná",
            municipio="Nova Santa Rosa",
            esfera="M",
            delay_seconds=0.0,
            sections=(
                PrefeituraHtmlSection(
                    path="/legislacao/leis/",
                    tipo_id=1,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                ),
            ),
        )
        with (
            mock.patch(
                "scripts.sources.prefeitura_html.fetch_html",
                return_value=SAMPLE_LEIS_HTML,
            ),
            mock.patch(
                "scripts.sources.prefeitura_html.stable_source_id_from_url",
                return_value=12345,
            ),
            self.assertRaisesRegex(ValueError, "source_id collision"),
        ):
            iter_normas(cfg, tipo_ids=[1])

    def test_run_mcr_dispatch_and_non_sapl_site_rendering(self) -> None:
        city = load_city("nsr")
        with mock.patch.object(
            run_mcr, "iter_prefeitura_normas", return_value=[]
        ) as adapter_mock:
            result = run_mcr.fetch_city_catalog(city, tipo_ids=[1, 2, 3], limit=5)
        self.assertEqual(result, [])
        adapter_mock.assert_called_once_with(
            city.prefeitura_html, tipo_ids=[1, 2, 3], limit=5
        )

        # Site generation for a non-SAPL city uses its source_label/source_url, not SAPL.
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "nsr"
            res_dir = root / "resultados" / "nsr"
            out_dir = root / "docs"
            (data_dir / "txt").mkdir(parents=True)
            res_dir.mkdir(parents=True)
            sid = 452429049
            (data_dir / "txt" / f"{sid}.txt").write_text(
                "Art. 1º Lei Orgânica de Nova Santa Rosa.\n", encoding="utf-8"
            )
            catalog = [
                {
                    "urn": "urn:lex:br;parana;nova.santa.rosa:municipal:lei.organica:2006-11-10;1",
                    "source_id": sid,
                    "tipo_id": 3,
                    "tipo_sigla": "LOM",
                    "tipo_descricao": "Lei Orgânica do Município",
                    "numero": "1",
                    "ano": 2006,
                    "data": "2006-11-10",
                    "data_publicacao": None,
                    "ementa": "Lei Orgânica do Município de Nova Santa Rosa",
                    "url_norma": "https://novasantarosa.pr.gov.br/legislacao/lei-organica/",
                    "url_pdf": "https://novasantarosa.pr.gov.br/publicacoes/uploads/leis/0001-2006_1747139878.pdf",
                }
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 1,
                        "normas_com_texto": 1,
                        "total_achados": 0,
                        "por_categoria": {},
                        "por_severidade": {},
                        "achados_por_legislatura": {
                            "dados_ate": "2006-11-10",
                            "legislaturas": [],
                        },
                    }
                ),
                encoding="utf-8",
            )

            gen_site.generate_site(
                res_dir, out_dir / "index.html", city=city, repo_root=root
            )
            html = (out_dir / "index.html").read_text(encoding="utf-8")
            data_js = (out_dir / "assets" / "data.js").read_text(encoding="utf-8")
            self.assertIn("Prefeitura de Nova Santa Rosa", html)
            self.assertIn(
                'href="https://novasantarosa.pr.gov.br/legislacao/leis/"', html
            )
            self.assertIn('\\"adapter\\":\\"prefeitura_html\\"', data_js)
            self.assertIn('\\"tile_label\\":\\"Prefeitura\\"', data_js)
            self.assertIn('\\"sapl_base_url\\":\\"\\"', data_js)
            self.assertIn('\\"is_sapl_only\\":false', data_js)
            self.assertNotIn("Consultar portal SAPL", html)
            self.assertNotIn("SAPL da Câmara Municipal", html)


if __name__ == "__main__":
    unittest.main()
