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

-- LO 2056/2019 | nao_verificada | Art. 27 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
def par_isolado_b3974953f1dd8c90_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_isolado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2019-12-05;2056", sourceId := 940495476, snapshot := "txt/940495476.txt", sha256 := "162dfd020c5cecd956212f5bdca19221d25eaef6dea1198e40c86eb1480f6559", trechoExato := "§ 1º Para adquirir o direito ao avanço de uma referência de vencimento ", inicio := 30732, fim := 30803, linhaInicio := 520, linhaFim := 520, ponteiroJson := "" }]
theorem par_isolado_b3974953f1dd8c90 : BrLaw.Evidencia.RegraSobreDadosExtraidos par_isolado_b3974953f1dd8c90_evidencias (BrLaw.Regras.paragrafoNumeradoIsolado [100] [] = true) := by decide +kernel

end BrLaw.Achados.Nsr
