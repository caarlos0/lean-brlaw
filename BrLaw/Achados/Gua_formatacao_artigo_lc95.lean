import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tecnica

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 2025/2017 | verificada_no_kernel | Art. 11º: LC 95/1998, art. 10, I prevê numeração cardinal a partir do 10
def fmt_art_4c700e6626cb8779_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "txt/275.txt", sha256 := "0c396936ca6f4583412016d4258d5dfc58b52bd40368291ccec3aa3e3bc24408", trechoExato := "Art. 11º Fica criado o efetivo da Guarda Municipal de Guaíra em ", inicio := 7764, fim := 7828, linhaInicio := 132, linhaFim := 132, ponteiroJson := "" }
def fmt_art_4c700e6626cb8779_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "catalog.json?source_id=275", sha256 := "ae1c1c5d194e9786b6a13b996aaa8a6eeef61eb699caf8d64168938684444f8d", trechoExato := "\"data\":\"2017-10-11\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_4c700e6626cb8779 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_4c700e6626cb8779_cabecalho fmt_art_4c700e6626cb8779_sancao 11 true true 20171011 := by decide +kernel

-- LO 2025/2017 | verificada_no_kernel | Art. 10º: LC 95/1998, art. 10, I prevê numeração cardinal a partir do 10
def fmt_art_ab0c06709d4e9aea_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "txt/275.txt", sha256 := "0c396936ca6f4583412016d4258d5dfc58b52bd40368291ccec3aa3e3bc24408", trechoExato := "Art. 10º Os Guardas Municipais de Guaíra estão sujeitos ao mesmo ", inicio := 7578, fim := 7643, linhaInicio := 129, linhaFim := 129, ponteiroJson := "" }
def fmt_art_ab0c06709d4e9aea_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "catalog.json?source_id=275", sha256 := "ae1c1c5d194e9786b6a13b996aaa8a6eeef61eb699caf8d64168938684444f8d", trechoExato := "\"data\":\"2017-10-11\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_ab0c06709d4e9aea : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_ab0c06709d4e9aea_cabecalho fmt_art_ab0c06709d4e9aea_sancao 10 true true 20171011 := by decide +kernel

end BrLaw.Achados.Gua
