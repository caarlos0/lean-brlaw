import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LC 115/2006 | verificada_no_kernel | Inciso duplicado em Art. 21: II
def inc_dup_b39dd39d3b2b8306_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2006-10-09;115", sourceId := 3770, snapshot := "txt/3770.txt", sha256 := "0dd593f251987adca56de106006c707601125de95675b9f0124d50696b94e120", trechoExato := "II - garantir a mobilidade do trânsito com fluidez e segurança;\n\nII - garantir a conservação e recuperação da paisagem e do patrimônio socioambiental;", inicio := 15336, fim := 15486, linhaInicio := 393, linhaFim := 395, ponteiroJson := "" }
theorem inc_dup_b39dd39d3b2b8306 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b39dd39d3b2b8306_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Foz
