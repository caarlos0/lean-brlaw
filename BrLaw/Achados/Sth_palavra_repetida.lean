import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 2942/2022 | verificada_no_kernel | Palavra repetida: "aos aos"
def rep_042bea8a9d252477_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-02-23;2942", sourceId := 1955, snapshot := "txt/1955.txt", sha256 := "abfe4403a2765f327106b0f1563dce4cb32d9945fd0b4a51ce790410f57f37f4", trechoExato := "aos aos", inicio := 1486, fim := 1493, linhaInicio := 33, linhaFim := 33, ponteiroJson := "" }
theorem rep_042bea8a9d252477 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_042bea8a9d252477_evidencia "aos" "aos" := by decide +kernel

-- LO 2941/2022 | verificada_no_kernel | Palavra repetida: "aos aos"
def rep_d3de07f908a7228c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-02-22;2941", sourceId := 1954, snapshot := "txt/1954.txt", sha256 := "1d500b4b7db62d21ea85029243235c351b6301797561ecba25c45424d43f291d", trechoExato := "aos aos", inicio := 1290, fim := 1297, linhaInicio := 6, linhaFim := 6, ponteiroJson := "" }
theorem rep_d3de07f908a7228c : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_d3de07f908a7228c_evidencia "aos" "aos" := by decide +kernel

-- LO 3174/2023 | verificada_no_kernel | Palavra repetida: "sede sede"
def rep_dc015a840e837ed2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-12-15;3174", sourceId := 855, snapshot := "txt/855.txt", sha256 := "a2e4f502cd72e6b598079281e80766d6b10c17a096fa7c31d1cbbbfdd8ee9604", trechoExato := "sede sede", inicio := 8812, fim := 8821, linhaInicio := 204, linhaFim := 204, ponteiroJson := "" }
theorem rep_dc015a840e837ed2 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_dc015a840e837ed2_evidencia "sede" "sede" := by decide +kernel

-- LO 3174/2023 | verificada_no_kernel | Palavra repetida: "residente residente"
def rep_fe5e42c80a46b58e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-12-15;3174", sourceId := 855, snapshot := "txt/855.txt", sha256 := "a2e4f502cd72e6b598079281e80766d6b10c17a096fa7c31d1cbbbfdd8ee9604", trechoExato := "residente residente", inicio := 8051, fim := 8070, linhaInicio := 192, linhaFim := 192, ponteiroJson := "" }
theorem rep_fe5e42c80a46b58e : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_fe5e42c80a46b58e_evidencia "residente" "residente" := by decide +kernel

end BrLaw.Achados.Sth
