import BrLaw.Evidencia.Base
import BrLaw.Regras.Valores

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1432/2017 | nao_verificada | Autoriza abertura de crédito adicional sem limite monetário (CF/88, art. 167, VII) e sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_4b2c275df30f774b_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2017-03-15;1432", sourceId := 119041380032, snapshot := "txt/119041380032.txt", sha256 := "b99a7e32ad2a0435ee3a9afc942f53e56f29a72aa8c5b9d57648f93f33c2e878", trechoExato := "Art. 10. As despesas decorrentes da presente Lei correrao a conta das dotayoes\nconsignadas no oryamento vigente, ficando o Poder Executivo autorizado a abrir\ncreditos adicionais suplementares, se necessario.", inicio := 9298, fim := 9505, linhaInicio := 157, linhaFim := 159, ponteiroJson := "" }]
theorem cred_legal_4b2c275df30f774b : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_4b2c275df30f774b_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := .ausente }) := by decide +kernel

-- LO 860/2009 | nao_verificada | Cobertura declarada no art. 43 (R$ 15.000,00) é inferior ao crédito autorizado (R$ 45.000,00)
def cred_legal_520f5ded80cc07f0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-05-07;860", sourceId := 96468106336, snapshot := "txt/96468106336.txt", sha256 := "3eec1f4516a50e713fa8825dbd87f98a14914a4237dfebbf974d1ecab7217715", trechoExato := "Art. 1° Fica o Poder Executivo Municipal autorizado a abrir no corrente exercício financeiro,\nCrédito Adicional Suplementar no valor de RS 45.", inicio := 400, fim := 542, linhaInicio := 17, linhaFim := 18, ponteiroJson := "" }, { papel := "credito_fonte", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-05-07;860", sourceId := 96468106336, snapshot := "txt/96468106336.txt", sha256 := "3eec1f4516a50e713fa8825dbd87f98a14914a4237dfebbf974d1ecab7217715", trechoExato := "para cobertura do Crédito autorizado pelo Art. 1°, de acordo com o\nartigo 43, da Lei Federal 4.320, de 17 de março de 1964 o Poder Executivo utilizar-se-á dos\nrecursos provenientes de redução parcial e/ou total de dotação orçamentâria, a seguir\ndiscriminada:\n117 - SECIU:TARIA IJF: VIAÇAo, OURAS E SE", inicio := 932, fim := 1232, linhaInicio := 26, linhaFim := 30, ponteiroJson := "" }]
theorem cred_legal_520f5ded80cc07f0 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_520f5ded80cc07f0_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 4500000), fonte := (.art43Especificada 1500000) }) := by decide +kernel

-- LO 980/2010 | nao_verificada | Autoriza abertura de crédito adicional sem limite monetário (CF/88, art. 167, VII) e sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_a07a2aca6fc5a9c4_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-05-13;980", sourceId := 587650781590, snapshot := "txt/587650781590.txt", sha256 := "247a6a63386d87da88cf5444ecd50c9e2b35fdde8bb6090029eeaa0b326ca32a", trechoExato := "Art. 13. Fica 0 Poder Executivo autorizado a abrir credito adicional suplementar, para prover\nas despesas decorrentes do cumprimento desta Lei.", inicio := 11315, fim := 11458, linhaInicio := 204, linhaFim := 205, ponteiroJson := "" }]
theorem cred_legal_a07a2aca6fc5a9c4 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_a07a2aca6fc5a9c4_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := .ausente }) := by decide +kernel

-- LO 833/2009 | nao_verificada | Cobertura declarada no art. 43 (R$ 700,00) é inferior ao crédito autorizado (R$ 1.800,00)
def cred_legal_b293dd6dd83cb1db_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-03-05;833", sourceId := 784625345881, snapshot := "txt/784625345881.txt", sha256 := "7167eaf6143f3dd3e60c6bb02e2a49b0fba3aac7a78c1cfb3de6716f1307acbc", trechoExato := "Art. 1° Fica o Poder Executivo Municipal autorizado a abrir no corrente exercicio financeiro,\nCrédito Adicional Especial no valor de R$ 1.", inicio := 373, fim := 511, linhaInicio := 12, linhaFim := 13, ponteiroJson := "" }, { papel := "credito_fonte", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-03-05;833", sourceId := 784625345881, snapshot := "txt/784625345881.txt", sha256 := "7167eaf6143f3dd3e60c6bb02e2a49b0fba3aac7a78c1cfb3de6716f1307acbc", trechoExato := "para cobertura do Crédito autorizado pelo Art. 1°, de acordo com o\nartigo 43, da Lei Federal 4.320, de 17 de março de 1964 o Poder Executivo utilizar-se-á do\nsaldo das disponibilidades financeiras líquidas das fontes de recursos apuradas em 31 de\ndezembro de 2008, bem como dos recursos provenientes ", inicio := 1008, fim := 1308, linhaInicio := 23, linhaFim := 26, ponteiroJson := "" }]
theorem cred_legal_b293dd6dd83cb1db : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_b293dd6dd83cb1db_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 180000), fonte := (.art43Especificada 70000) }) := by decide +kernel

end BrLaw.Achados.Mer
