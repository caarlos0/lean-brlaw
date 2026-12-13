import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 2941/2022 | verificada_no_kernel | Palavra repetida: "aos aos"
def rep_d3de07f908a7228c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-02-22;2941", sourceId := 1954, snapshot := "txt/1954.txt", sha256 := "1d500b4b7db62d21ea85029243235c351b6301797561ecba25c45424d43f291d", trechoExato := "aos aos", inicio := 1290, fim := 1297, linhaInicio := 6, linhaFim := 6, ponteiroJson := "" }
theorem rep_d3de07f908a7228c : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_d3de07f908a7228c_evidencia "aos" "aos" := by decide +kernel

end BrLaw.Achados.Sth
