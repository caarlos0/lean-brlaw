import BrLaw.Evidencia.Base
import BrLaw.Regras.Valores

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 7/2006 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_3d05874a8c19ff86_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2007-03-30;7", sourceId := 83, snapshot := "txt/83.txt", sha256 := "71f2399ff761563914882b35b4d54fdb2814a5502beabf0c4191d05a54c38932", trechoExato := " \nArt. 9º. Fica o Presidente da Câmara Municipal autorizado a abrir \nno orçamento vigente, um crédito adicional suplementar da ordem de R$ 15.", inicio := 3063, fim := 3205, linhaInicio := 70, linhaFim := 72, ponteiroJson := "" }]
theorem cred_legal_3d05874a8c19ff86 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_3d05874a8c19ff86_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 1500000), fonte := .ausente }) := by decide +kernel

end BrLaw.Achados.Cac
