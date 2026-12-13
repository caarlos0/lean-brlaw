import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 2081/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 7: V seguido de VII
def salto_inc_7376611accd6c6ac_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-03-13;2081", sourceId := 333, snapshot := "txt/333.txt", sha256 := "98515ab48d36882b7524cc6b01cb6033c642756277f6ccb3ddcb9d6bbbed4e8f", trechoExato := "V -  Grupo Ocupacional do Corpo da Guarda - GOG; \nVII - Grupo Ocupacional do Cargos em Extinção - GCEX. ", inicio := 1833, fim := 1937, linhaInicio := 40, linhaFim := 41, ponteiroJson := "" }
theorem salto_inc_7376611accd6c6ac : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7376611accd6c6ac_evidencia .inciso 500 700 := by decide +kernel

end BrLaw.Achados.Gua
