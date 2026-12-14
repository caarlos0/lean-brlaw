import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tecnica

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 90/2021 | verificada_no_kernel | Art. 8-A: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_00fd62d59c770fbc_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-11-16;90", sourceId := 1887, snapshot := "txt/1887.txt", sha256 := "3314efe2fd3ff218258c15612d1ed2b90efe163da2d27761d026f0e1915193a7", trechoExato := "Art. 8-A - Para pleitear a concessão do benefício “Atleta na Universidade” a", inicio := 3568, fim := 3644, linhaInicio := 61, linhaFim := 61, ponteiroJson := "" }
def fmt_art_00fd62d59c770fbc_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-11-16;90", sourceId := 1887, snapshot := "catalog.json?source_id=1887", sha256 := "e9bc4373768779d84fdd016b3ef9ec2e7aef5dcd76e0f0c35d30a654c1b059b8", trechoExato := "\"data\":\"2021-11-16\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_00fd62d59c770fbc : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_00fd62d59c770fbc_cabecalho fmt_art_00fd62d59c770fbc_sancao 8 true false 20211116 := by decide +kernel

-- LO 59/2017 | verificada_no_kernel | Art. 4-: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_4ad48e461423c209_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-07-20;59", sourceId := 1052, snapshot := "txt/1052.txt", sha256 := "a53c5f2bc11eb07fa5831182cf50516034e7ad63d0010512e886b5b2ccf25eec", trechoExato := "Art. 4- A Lei de Diretrizes Orçamentárias de cada exercício financeiro", inicio := 4127, fim := 4197, linhaInicio := 99, linhaFim := 99, ponteiroJson := "" }
def fmt_art_4ad48e461423c209_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-07-20;59", sourceId := 1052, snapshot := "catalog.json?source_id=1052", sha256 := "7a1d0ce8f79482665dbd5b6d56655f99f5f40f04a5dce657187111a58cc04f06", trechoExato := "\"data\":\"2017-07-20\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_4ad48e461423c209 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_4ad48e461423c209_cabecalho fmt_art_4ad48e461423c209_sancao 4 true false 20170720 := by decide +kernel

-- LO 85/2020 | verificada_no_kernel | Art. 4: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_5a8b7844d593b99d_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-11-30;85", sourceId := 1640, snapshot := "txt/1640.txt", sha256 := "495e3a6c386580e5316b26536aeb2ccc1c00f6021935329ee9b819895f1d1744", trechoExato := "Art. 4 Esta Lei entra em vigor na data de sua publicação.", inicio := 8823, fim := 8880, linhaInicio := 173, linhaFim := 173, ponteiroJson := "" }
def fmt_art_5a8b7844d593b99d_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-11-30;85", sourceId := 1640, snapshot := "catalog.json?source_id=1640", sha256 := "d7be18e0b45d9869941f8d16155cd43f0b3b73ce8b42cf9e3468e7c0be7f391d", trechoExato := "\"data\":\"2020-11-30\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_5a8b7844d593b99d : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_5a8b7844d593b99d_cabecalho fmt_art_5a8b7844d593b99d_sancao 4 true false 20201130 := by decide +kernel

-- LO 57/2021 | verificada_no_kernel | Art. 4: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_965522cfe6c90356_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-14;57", sourceId := 1743, snapshot := "txt/1743.txt", sha256 := "00a678ea3f8a0db8adf521bf00cd44006784f9be9b3089b72081dc6fcf2beeca", trechoExato := "Art. 4 A Lei de Diretrizes Orçamentárias de cada exercício financeiro", inicio := 4318, fim := 4387, linhaInicio := 103, linhaFim := 103, ponteiroJson := "" }
def fmt_art_965522cfe6c90356_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-14;57", sourceId := 1743, snapshot := "catalog.json?source_id=1743", sha256 := "0462b959fc09a1417983c36d750b3cf882cde0dd966592812a39561ac78dbbd3", trechoExato := "\"data\":\"2021-07-14\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_965522cfe6c90356 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_965522cfe6c90356_cabecalho fmt_art_965522cfe6c90356_sancao 4 true false 20210714 := by decide +kernel

-- LO 2/2021 | verificada_no_kernel | Art. 8-A: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_f60e824fd6aff47b_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-01-21;2", sourceId := 1670, snapshot := "txt/1670.txt", sha256 := "5756dae733dc40e8333c3158ebcfb3224ba9d523899bb8b7bd9818316309636e", trechoExato := "Art. 8-A — Para pleitear a concessão do benefício “Atleta na Universidade” no ano", inicio := 786, fim := 867, linhaInicio := 17, linhaFim := 17, ponteiroJson := "" }
def fmt_art_f60e824fd6aff47b_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-01-21;2", sourceId := 1670, snapshot := "catalog.json?source_id=1670", sha256 := "29c9fb5897f15feaa8aa74d20335776e44edd0b585820093d22b6a4a6cc127fb", trechoExato := "\"data\":\"2021-01-21\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_f60e824fd6aff47b : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_f60e824fd6aff47b_cabecalho fmt_art_f60e824fd6aff47b_sancao 8 true false 20210121 := by decide +kernel

end BrLaw.Achados.Tol
