import BrLaw.Evidencia.Base
import BrLaw.Regras.Valores

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 923/1991 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_30e397a8a06fddca_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1991-09-09;923", sourceId := 1807, snapshot := "txt/1807.txt", sha256 := "ecd7a0ef708a93e800e1efd7a2ba85e43fac6ce1abe825637ad45594367835f3", trechoExato := "Art. 11. Fica o Prefeito Municipal autorizado a abrir crédito especial no valor de Cr$5.", inicio := 7126, fim := 7214, linhaInicio := 76, linhaFim := 76, ponteiroJson := "" }]
theorem cred_legal_30e397a8a06fddca : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_30e397a8a06fddca_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 500000000), fonte := .ausente }) := by decide +kernel

-- LO 1672/2010 | nao_verificada | Autoriza abertura de crédito adicional sem limite monetário (CF/88, art. 167, VII) e sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_74c3ac25403c2ff3_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2010-05-12;1672", sourceId := 1806, snapshot := "txt/1806.txt", sha256 := "e55af72cef40676e6984e4ca33d1ed7fa218f753c543aa0345f6a7c8cf3e8a33", trechoExato := "ção orçamentária das receitas se processará através da obtenção do seu produto nas fontes determinadas nesta Lei.\nDISPOSIÇÕES FINAIS\nI - Fica o Poder Executivo autorizado a abrir crédito adicional suplementar, para prover as despesas decorrentes do cumprimento desta Lei.", inicio := 10129, fim := 10400, linhaInicio := 88, linhaFim := 90, ponteiroJson := "" }]
theorem cred_legal_74c3ac25403c2ff3 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_74c3ac25403c2ff3_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := .ausente }) := by decide +kernel

-- LO 905/1991 | nao_verificada | Autoriza abertura de crédito adicional sem limite monetário (crédito ilimitado, viola CF/88, art. 167, VII)
def cred_legal_7bd53724d7beca2b_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1991-02-04;905", sourceId := 1790, snapshot := "txt/1790.txt", sha256 := "e509cd78ad48fc9e54bd3c01040345993d5ca2b9ae103a21d210bc1cb82fd2e1", trechoExato := "Art. 4º. Fica o Prefeito Municipal autorizado a abrir créditos adicionais suplementares no orçamento vigente, para a cobertura de despesas criadas por esta lei, usando como recurso os constantes no art.", inicio := 992, fim := 1194, linhaInicio := 8, linhaFim := 8, ponteiroJson := "" }]
theorem cred_legal_7bd53724d7beca2b : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_7bd53724d7beca2b_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := (.art43Especificada 0) }) := by decide +kernel

-- LO 1413/2006 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_961e9ffd48454c84_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-08-24;1413", sourceId := 2343, snapshot := "txt/2343.txt", sha256 := "1a0dca57b8906d290b921d70282eefae28a4b43a5e65427f82dc31af3355c1b8", trechoExato := "Art. 2º. Para atender as despesas decorrentes desta Lei, fica o Prefeito Municipal autorizado a abrir no Orçamento Geral do Município, um Crédito Adicional Suplementar, no valor de R$ 600.", inicio := 1320, fim := 1508, linhaInicio := 6, linhaFim := 6, ponteiroJson := "" }]
theorem cred_legal_961e9ffd48454c84 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_961e9ffd48454c84_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 60000000), fonte := .ausente }) := by decide +kernel

-- LO 1100/1997 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_d0f136988ee73be7_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1997-05-07;1100", sourceId := 1943, snapshot := "txt/1943.txt", sha256 := "f97b7bc5eb8d6b5990f68cfd089c2c5c06b5370d99dafd62398021b4650f5fc2", trechoExato := "Art. 6º. Fica o Prefeito Municipal autorizado a abrir, por decreto, um crédito adicional especial até o valor de R$ 6.", inicio := 3752, fim := 3870, linhaInicio := 31, linhaFim := 31, ponteiroJson := "" }]
theorem cred_legal_d0f136988ee73be7 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_d0f136988ee73be7_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 600000), fonte := .ausente }) := by decide +kernel

-- LO 950/1992 | nao_verificada | Autoriza abertura de crédito adicional sem limite monetário (CF/88, art. 167, VII) e sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_d857e9dc230dda5d_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1992-05-29;950", sourceId := 1513, snapshot := "txt/1513.txt", sha256 := "2493e13ab4a7d1931df6d4c369e4aa5ce4de6f81601c454f7b3f6185e0817f66", trechoExato := "Art. 34. Fica o Poder Executivo Municipal autorizado a abrir crédito suplementar para as despesas iniciais decorrentes do cumprimento desta lei.", inicio := 19094, fim := 19238, linhaInicio := 177, linhaFim := 177, ponteiroJson := "" }]
theorem cred_legal_d857e9dc230dda5d : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_d857e9dc230dda5d_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := .ausente }) := by decide +kernel

-- LO 1105/1997 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_dd84ffef622d2a59_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1997-07-04;1105", sourceId := 1948, snapshot := "txt/1948.txt", sha256 := "6df680abae21f9fa0c6326b7ac62226dd5598841d50c2f264410040f27f0f6a8", trechoExato := "inte que quitar a obrigação tributária até a data aprazada para o pagamento a vista.\n§ 2º Os prêmios consistirão em bens móveis.\n§ 3º Fica o Chefe do Executivo autorizado a abrir por decreto, crédito adicional especial até ao limite de R$ 5.", inicio := 936, fim := 1177, linhaInicio := 7, linhaFim := 9, ponteiroJson := "" }]
theorem cred_legal_dd84ffef622d2a59 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_dd84ffef622d2a59_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 500000), fonte := .ausente }) := by decide +kernel

-- LO 1306/2005 | nao_verificada | Autoriza abertura de crédito adicional sem limite monetário (crédito ilimitado, viola CF/88, art. 167, VII)
def cred_legal_e4f48f56cd35cb90_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2005-06-24;1306", sourceId := 2243, snapshot := "txt/2243.txt", sha256 := "f2f6b7ce21b6b4cef6cca5270e4290eff7c13655cb1277d9aa120920f8de348a", trechoExato := "Art. 7º. Para fazer face as despesas iniciais decorrentes desta Lei, fica o Chefe do Poder Executivo autorizado a abrir, no corrente exercício financeiro, um Crédito Adicional Especial, utilizando como recurso um dos definidos no § 1º do Art.", inicio := 2095, fim := 2337, linhaInicio := 12, linhaFim := 12, ponteiroJson := "" }]
theorem cred_legal_e4f48f56cd35cb90 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_e4f48f56cd35cb90_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := (.art43Especificada 0) }) := by decide +kernel

end BrLaw.Achados.Gua
