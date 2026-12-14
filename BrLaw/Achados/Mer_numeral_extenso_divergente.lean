import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1732/2022 | verificada_no_kernel | Valor numérico (10,00%) diverge do valor por extenso (30,00%)
def num_extenso_39ae916bc935a4cd_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-03-28;1732", sourceId := 22657022055, snapshot := "txt/22657022055.txt", sha256 := "9150400b9ed86a3748243c53f6fb8256c4517db79374c07400307fabcc9faac7", trechoExato := "10% (trinta por cento)", inicio := 8021, fim := 8043, linhaInicio := 223, linhaFim := 223, ponteiroJson := "" }
theorem num_extenso_39ae916bc935a4cd : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_39ae916bc935a4cd_evidencia none .centesimosPercentuais 1000 3000 := by decide +kernel

-- LO 1732/2022 | verificada_no_kernel | Valor numérico (20,00%) diverge do valor por extenso (30,00%)
def num_extenso_40856ac90238e76d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-03-28;1732", sourceId := 22657022055, snapshot := "txt/22657022055.txt", sha256 := "9150400b9ed86a3748243c53f6fb8256c4517db79374c07400307fabcc9faac7", trechoExato := "20% (trinta\npor cento)", inicio := 7621, fim := 7643, linhaInicio := 214, linhaFim := 215, ponteiroJson := "" }
theorem num_extenso_40856ac90238e76d : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_40856ac90238e76d_evidencia none .centesimosPercentuais 2000 3000 := by decide +kernel

-- LO 1872/2025 | verificada_no_kernel | Valor numérico (60,00%) diverge do valor por extenso (30,00%)
def num_extenso_69588b896b0dfb1d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-18;1872", sourceId := 1080674756448, snapshot := "txt/1080674756448.txt", sha256 := "7db67d9befba7cb30d2a7e78bc9c9f2b161b26391900d032d30cc43f557093f0", trechoExato := "60% (trinta por cento)", inicio := 9758, fim := 9780, linhaInicio := 177, linhaFim := 177, ponteiroJson := "" }
theorem num_extenso_69588b896b0dfb1d : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_69588b896b0dfb1d_evidencia none .centesimosPercentuais 6000 3000 := by decide +kernel

-- LO 1612/2020 | verificada_no_kernel | Valor numérico (R$ 6.600,00) diverge do valor por extenso (R$ 6.600.000,00)
def num_extenso_6f256eb7248fb60e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2020-03-16;1612", sourceId := 361764105511, snapshot := "txt/361764105511.txt", sha256 := "9ea1962444dcc8d0003ce11900640096a107dd08825f46280b9c8e79148385b4", trechoExato := "R$ 6.600,00 (seis milhões e seiscentos mil reais)", inicio := 20079, fim := 20128, linhaInicio := 531, linhaFim := 531, ponteiroJson := "" }
theorem num_extenso_6f256eb7248fb60e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_6f256eb7248fb60e_evidencia none (.centavos .brl) 660000 660000000 := by decide +kernel

-- LO 1508/2018 | verificada_no_kernel | Valor numérico (15,00%) diverge do valor por extenso (10,00%)
def num_extenso_c44ab5e3b8010ba3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2018-07-25;1508", sourceId := 461286221246, snapshot := "txt/461286221246.txt", sha256 := "d056651be9e7acab2b358b5eeffd14252e276cdd9fe07cbf375606ea0196275e", trechoExato := "15% (dez por cento)", inicio := 648, fim := 667, linhaInicio := 25, linhaFim := 25, ponteiroJson := "" }
theorem num_extenso_c44ab5e3b8010ba3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_c44ab5e3b8010ba3_evidencia none .centesimosPercentuais 1500 1000 := by decide +kernel

end BrLaw.Achados.Mer
