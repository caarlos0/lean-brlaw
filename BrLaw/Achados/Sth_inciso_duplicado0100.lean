import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 2949/2022 | verificada_no_kernel | Inciso duplicado em Art. 16: VII
def inc_dup_13f8f3b36ceee682_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-03-30;2949", sourceId := 1964, snapshot := "txt/1964.txt", sha256 := "93d32d14b54f05753630f11362515fb514544bb239b6193ce67c03caa1cc2fb1", trechoExato := "VII - o produto de operação de crédito interna ou externa para financiamento de\nações e atividades do Consórcio;\n\nVII - os usufrutos que lhe forem conferidos;", inicio := 23693, fim := 23851, linhaInicio := 502, linhaFim := 505, ponteiroJson := "" }
theorem inc_dup_13f8f3b36ceee682 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_13f8f3b36ceee682_evidencia .inciso [700] := by decide +kernel

end BrLaw.Achados.Sth
