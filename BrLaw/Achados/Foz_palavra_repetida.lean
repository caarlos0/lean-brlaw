import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 2236/1999 | verificada_no_kernel | Palavra repetida: "entra entra"
def rep_7b769f2c00a16790_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1999-08-31;2236", sourceId := 1974, snapshot := "txt/1974.txt", sha256 := "f56831832437f848891b0fa21e463c4ac52f8e6317b1eb18cb84dbcedcf234b6", trechoExato := "entra entra", inicio := 2442, fim := 2453, linhaInicio := 13, linhaFim := 13, ponteiroJson := "" }
theorem rep_7b769f2c00a16790 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_7b769f2c00a16790_evidencia "entra" "entra" := by decide +kernel

-- DEC 32586/2024 | verificada_no_kernel | Palavra repetida: "remanejados remanejados"
def rep_ce6dc7d7f95163b4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:decreto:2024-05-27;32586", sourceId := 2116, snapshot := "txt/2116.txt", sha256 := "f8d6fe82c0828a0ccfaaa6da75ce9984a68722fc1704cc67ed1da747ffd609d7", trechoExato := "remanejados remanejados", inicio := 8657, fim := 8680, linhaInicio := 35, linhaFim := 35, ponteiroJson := "" }
theorem rep_ce6dc7d7f95163b4 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_ce6dc7d7f95163b4_evidencia "remanejados" "remanejados" := by decide +kernel

end BrLaw.Achados.Foz
