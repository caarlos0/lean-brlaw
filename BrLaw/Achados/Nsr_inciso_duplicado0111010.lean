import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1997/2018 | verificada_no_kernel | Inciso duplicado em Art. 8: II
def inc_dup_2cbb663da1a72ece_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2018-11-29;1997", sourceId := 1256944745, snapshot := "txt/1256944745.txt", sha256 := "dc2d9dbe0289fc3ce7c52101552a1fe0b844d9867f1eb1b2d36d10f82611851d", trechoExato := "II - Demonstrativo de rateio da contribuição de melhoria e da absorção pelo\n     município;\n\n\n     II – Valor da Contribuição de Melhoria lançada por contribuinte;", inicio := 8356, fim := 8519, linhaInicio := 180, linhaFim := 184, ponteiroJson := "" }
theorem inc_dup_2cbb663da1a72ece : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2cbb663da1a72ece_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Nsr
