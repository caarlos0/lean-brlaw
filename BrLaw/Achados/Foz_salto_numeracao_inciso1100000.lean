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

-- LC 341/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: II seguido de IV
def salto_inc_eb90898e958f9615_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2020-12-18;341", sourceId := 811, snapshot := "txt/811.txt", sha256 := "1b96de93fcd37563f438aa90e6f417b10cf20b7f309a03190428ccf5121855df", trechoExato := "II - REGIÃO R-03:\n\na) Loteamento Irio Holler.\n\nIV - REGIÃO R-04:", inicio := 882, fim := 946, linhaInicio := 28, linhaFim := 32, ponteiroJson := "" }
theorem salto_inc_eb90898e958f9615 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_eb90898e958f9615_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Foz
