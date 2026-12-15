import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 181/1957 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_153bf426e3c42ab8_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1957-12-07;181", sourceId := 2914, snapshot := "txt/2914.txt", sha256 := "0658c1e66664115725ce610619f5cef727beaa113ec7169a6a189502fb366cb2", trechoExato := "Art. 1º. Fica o Poder Executivo autorizado a abrir o crédito especial de Cr$ 316.", inicio := 155, fim := 236, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }]
theorem cred_legal_153bf426e3c42ab8 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_153bf426e3c42ab8_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 31684730), fonte := .ausente }) := by decide +kernel

-- LO 79/1951 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_39161ddc79482121_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1951-11-22;79", sourceId := 2750, snapshot := "txt/2750.txt", sha256 := "47b182087f0556fb5f95fff85120f1568c4d8e3012d0389c39d752e194c24859", trechoExato := "Art. 1º. Fica o Sr. Prefeito Municipal autorizado a abrir um crédito suplementar do Cr$ 2.", inicio := 157, fim := 247, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }]
theorem cred_legal_39161ddc79482121 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_39161ddc79482121_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 200000), fonte := .ausente }) := by decide +kernel

-- LO 330/1962 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_55fb31c249f4bc12_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1962-10-05;330", sourceId := 3062, snapshot := "txt/3062.txt", sha256 := "8143637b6cafba35b356143d30316d8dbacf388a2e5341625f351f28be00b592", trechoExato := "Art. 1º. Fica o senhor Chefe do Executivo autorizado a abrir Crédito Suplementar na importância de Cr$ 771.", inicio := 140, fim := 247, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }]
theorem cred_legal_55fb31c249f4bc12 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_55fb31c249f4bc12_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 77100000), fonte := .ausente }) := by decide +kernel

-- LO 119/1953 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_5ebab404db7509fe_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1953-07-22;119", sourceId := 2859, snapshot := "txt/2859.txt", sha256 := "915ccae7cd9912b25700ba589ddae030934e8d48c0e6a3326323da7865fed954", trechoExato := "Art. 1º. Fica o Poder Executivo autorizado a abrir um crédito especial de Cr$ 10.", inicio := 155, fim := 236, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }]
theorem cred_legal_5ebab404db7509fe : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_5ebab404db7509fe_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 1050000), fonte := .ausente }) := by decide +kernel

-- LO 102/1952 | nao_verificada | Autoriza abertura de crédito adicional sem limite monetário (CF/88, art. 167, VII) e sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_88a3ce2ae3e69a25_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1952-07-31;102", sourceId := 2815, snapshot := "txt/2815.txt", sha256 := "353f67163ed3541feaaa95dff7562ec3268229e8da33338774ae2e49de46a765", trechoExato := "Art. 2º. Para esse fim, fica o Poder Executivo autorizado a abrir o crédito suplementar necessário.", inicio := 333, fim := 432, linhaInicio := 4, linhaFim := 4, ponteiroJson := "" }]
theorem cred_legal_88a3ce2ae3e69a25 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_88a3ce2ae3e69a25_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := .ausente }) := by decide +kernel

-- LO 118/1953 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_88c302283ba8382a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1953-07-22;118", sourceId := 2858, snapshot := "txt/2858.txt", sha256 := "77edbd106b1a47006d7daeb961633fac0a6a5500c618b2feddc97657502d2159", trechoExato := "Art. 1º. Fica o Poder Executivo autorizado a abrir um crédito especial de Cr$ 100.", inicio := 155, fim := 237, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }]
theorem cred_legal_88c302283ba8382a : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_88c302283ba8382a_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 10000000), fonte := .ausente }) := by decide +kernel

-- LO 186/1957 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_acd1fc031c596c40_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1957-12-07;186", sourceId := 2919, snapshot := "txt/2919.txt", sha256 := "5f03ecda81f277736044f3e32e500b056bdf7d24495f6ec315959620f92052a8", trechoExato := "Art. 1º. É o Poder Executivo autorizado a abrir um crédito especial de Cr$ 30.", inicio := 155, fim := 233, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }]
theorem cred_legal_acd1fc031c596c40 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_acd1fc031c596c40_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 3000000), fonte := .ausente }) := by decide +kernel

-- LO 70/1951 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_dee3f562d81410d6_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1951-07-05;70", sourceId := 2743, snapshot := "txt/2743.txt", sha256 := "ebc50ac51eb6b75d72e592240b80389d824198cfe57b06584adbb63e5554086e", trechoExato := "", inicio := 30, fim := 239, linhaInicio := 1, linhaFim := 3, ponteiroJson := "", trechoPartes := [" ESPECIAL\nA Câmara Municipal de Foz do Iguaçu, Estado do Paraná, decretou e eu, Prefeito Municipal, sanciono a seguinte Lei:\n", "Art. único Fica o Senhor Prefeito, autorizado a abrir um crédito especial de Cr$ 15."] }]
theorem cred_legal_dee3f562d81410d6 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_dee3f562d81410d6_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 1500000), fonte := .ausente }) := by decide +kernel

-- LO 228/1959 | nao_verificada | Autoriza abertura de crédito adicional sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)
def cred_legal_e4cf83596f9705a6_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "credito_autorizacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:1959-10-29;228", sourceId := 2967, snapshot := "txt/2967.txt", sha256 := "5120a9d3d4f0502396bc5bd796517d99c6664b4e07eae4744c4a067584eece6c", trechoExato := "Art. 1º. Fica o Poder Executivo autorizado a abrir, neste exercício, um Crédito Especial de Cr$ 117.", inicio := 158, fim := 258, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }]
theorem cred_legal_e4cf83596f9705a6 : BrLaw.Evidencia.RegraSobreDadosExtraidos cred_legal_e4cf83596f9705a6_evidencias (BrLaw.Regras.creditoIlegal { ehLoa := false, ehExtraordinario := false, tetoCentavos := (some 11740000), fonte := .ausente }) := by decide +kernel

end BrLaw.Achados.Foz
