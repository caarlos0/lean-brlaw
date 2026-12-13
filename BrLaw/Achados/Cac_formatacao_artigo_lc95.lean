import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tecnica

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- DL 115/2024 | verificada_no_kernel | Art. 1.: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_1d75d303a5d1310e_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-02-06;115", sourceId := 416, snapshot := "txt/416.txt", sha256 := "0f0923808211dc516b1fc7a90c6b02d0d0f8b645684fbd560a0a6146891240fe", trechoExato := "Art. 1.o Este Decreto Legislativo outorga a Nledalha de Honra ao NI6rito na Seguranca", inicio := 478, fim := 563, linhaInicio := 10, linhaFim := 10, ponteiroJson := "" }
def fmt_art_1d75d303a5d1310e_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-02-06;115", sourceId := 416, snapshot := "catalog.json?source_id=416", sha256 := "ba6a99c31230fa0d83ec0535e63bac4310f41197703738e5a939bc9ba3841527", trechoExato := "\"data\":\"2024-02-06\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_1d75d303a5d1310e : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_1d75d303a5d1310e_cabecalho fmt_art_1d75d303a5d1310e_sancao 1 true false 20240206 := by decide +kernel

-- RES 53/2025 | verificada_no_kernel | Art. 1,: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_3f2d071cae22c29f_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2025-06-04;53", sourceId := 480, snapshot := "txt/480.txt", sha256 := "17feb67c6e240d579af8dde52d6b621621c5c077f3959d184ca0d17cb9ed4704", trechoExato := "Art. 1,\" Fica criado, no imbito da Cdmata Municipal de Cascavel, o Ptograma\"Cdmara no", inicio := 323, fim := 408, linhaInicio := 10, linhaFim := 10, ponteiroJson := "" }
def fmt_art_3f2d071cae22c29f_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2025-06-04;53", sourceId := 480, snapshot := "catalog.json?source_id=480", sha256 := "fe4422c9c2ef9d71f7c7d8c9871cb57016892740ccb0ffa51f9938220b5a771d", trechoExato := "\"data\":\"2025-06-04\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_3f2d071cae22c29f : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_3f2d071cae22c29f_cabecalho fmt_art_3f2d071cae22c29f_sancao 1 true false 20250604 := by decide +kernel

-- DL 153/2024 | verificada_no_kernel | Art. 1.: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_64eb0f2ef14d74e5_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-11-05;153", sourceId := 458, snapshot := "txt/458.txt", sha256 := "aeecbcfc72fa3f5d61bf7854babe10829a472215bc3bfb49bb1e8fece8d4ff1c", trechoExato := "Art. 1.\" Este Decreto Legislativo outorga a Medalha \"Osmar Xiquinho Zimmermann\" i", inicio := 450, fim := 531, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }
def fmt_art_64eb0f2ef14d74e5_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-11-05;153", sourceId := 458, snapshot := "catalog.json?source_id=458", sha256 := "1cbe02243f1ed64fbdcd5adaf904834cc05096a337f13726aafe32c23fba901a", trechoExato := "\"data\":\"2024-11-05\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_64eb0f2ef14d74e5 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_64eb0f2ef14d74e5_cabecalho fmt_art_64eb0f2ef14d74e5_sancao 1 true false 20241105 := by decide +kernel

-- DL 111/2023 | verificada_no_kernel | Art.2: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_86cc6242f6048a2e_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2023-12-05;111", sourceId := 409, snapshot := "txt/409.txt", sha256 := "e774e92722346728c88adea565157be56e59fcc7a28ad4d278178c07261b86d3", trechoExato := "Art.2 Este Decreto Legislativo entra em vigor na data de sua publicagio oficial.", inicio := 496, fim := 576, linhaInicio := 10, linhaFim := 10, ponteiroJson := "" }
def fmt_art_86cc6242f6048a2e_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2023-12-05;111", sourceId := 409, snapshot := "catalog.json?source_id=409", sha256 := "e883a87beb94484c60790c0d719c425787058041ac043df2ab478fd651319538", trechoExato := "\"data\":\"2023-12-05\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_86cc6242f6048a2e : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_86cc6242f6048a2e_cabecalho fmt_art_86cc6242f6048a2e_sancao 2 true false 20231205 := by decide +kernel

-- DL 18/2019 | verificada_no_kernel | Art. 1.: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_8997401a2f49b96c_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2019-11-06;18", sourceId := 282, snapshot := "txt/282.txt", sha256 := "edf243966496df7d7b3bc2f288be1e854746e707a7b3d20fac144c0143528fb9", trechoExato := "Art. 1.\" Outorga o f'ítulo de Honra ao Médto ao senhor Soldado QPN{ 1-0 Daniel", inicio := 453, fim := 531, linhaInicio := 10, linhaFim := 10, ponteiroJson := "" }
def fmt_art_8997401a2f49b96c_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2019-11-06;18", sourceId := 282, snapshot := "catalog.json?source_id=282", sha256 := "5a02c8405424c9964523f2b901d21ece367ee7b47acbfb9a83f31fe7b30538ae", trechoExato := "\"data\":\"2019-11-06\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_8997401a2f49b96c : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_8997401a2f49b96c_cabecalho fmt_art_8997401a2f49b96c_sancao 1 true false 20191106 := by decide +kernel

-- RES 13/2018 | verificada_no_kernel | Art. 1: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_cbd94735a41c59b5_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "txt/255.txt", sha256 := "f4d162e3fcca08de64fea8a628882389e9116c846fc8c7ad899ee0775f6a872b", trechoExato := "Art. 1 1. Consrdcrar-se-á r.ago qualquer cargo da N{esa, quando:", inicio := 10004, fim := 10068, linhaInicio := 173, linhaFim := 173, ponteiroJson := "" }
def fmt_art_cbd94735a41c59b5_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "catalog.json?source_id=255", sha256 := "8391aedb1cd87e4142d88d98d60775c99211ee46ac3e45e173c03995baaae31b", trechoExato := "\"data\":\"2018-12-14\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_cbd94735a41c59b5 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_cbd94735a41c59b5_cabecalho fmt_art_cbd94735a41c59b5_sancao 1 true false 20181214 := by decide +kernel

-- DL 158/2024 | verificada_no_kernel | Art. 1.: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_d096ef06a3ce1157_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-12-17;158", sourceId := 468, snapshot := "txt/468.txt", sha256 := "ff422c5b97c7cf168ff424f5546e50ab30c4f44eee2638814979b77fe52ae7ef", trechoExato := "Art. 1.\" Este Decreto Legislativo ", inicio := 12426, fim := 12460, linhaInicio := 233, linhaFim := 233, ponteiroJson := "" }
def fmt_art_d096ef06a3ce1157_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-12-17;158", sourceId := 468, snapshot := "catalog.json?source_id=468", sha256 := "3de50e7b4beaa00a100d33e0ebdbd06c781c20e51c3472cc64a5d497a84717d5", trechoExato := "\"data\":\"2024-12-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_d096ef06a3ce1157 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_d096ef06a3ce1157_cabecalho fmt_art_d096ef06a3ce1157_sancao 1 true false 20241217 := by decide +kernel

-- DL 37/2021 | verificada_no_kernel | Art. 1.: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_fc938dcb23a8f008_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2021-05-11;37", sourceId := 311, snapshot := "txt/311.txt", sha256 := "9323c6a8846619b156754c0daa7a2282f75cf3b7e11f380929a0e96a86e9c6ef", trechoExato := "Art. 1.\" Este Decreto Legislativo outoÍga a Medalha Esportiva Osmar", inicio := 359, fim := 426, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }
def fmt_art_fc938dcb23a8f008_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2021-05-11;37", sourceId := 311, snapshot := "catalog.json?source_id=311", sha256 := "0b422fa5181d37380712ca127f57a75f619b399b4d2fd5104b924c3d33606bf4", trechoExato := "\"data\":\"2021-05-11\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_fc938dcb23a8f008 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_fc938dcb23a8f008_cabecalho fmt_art_fc938dcb23a8f008_sancao 1 true false 20210511 := by decide +kernel

end BrLaw.Achados.Cac
