import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1021/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 9: I seguido de IV
def salto_inc_1b5bb7264c3c6527_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-08-26;1021", sourceId := 79011110291, snapshot := "txt/79011110291.txt", sha256 := "22606adddbbee62cf8101f9748c5cfc3be62d98dfcddc79e4d74c165161cbd70", trechoExato := "I - a identifica9ào do agente de fiscalizac;âo;\n,,- 0 local, data e horario da fiscaliza9ào;\n111 - a qualifica\x1fo do infralor;\nIV - a data da aplica9âo da advertência;", inicio := 5626, fim := 5792, linhaInicio := 90, linhaFim := 93, ponteiroJson := "" }
theorem salto_inc_1b5bb7264c3c6527 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1b5bb7264c3c6527_evidencia .inciso 100 400 := by decide +kernel

-- LO 411/2004 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de III
private def salto_inc_31f2681adccce36a_c0 : String := "I - O dever da família, da sociedade e do Estado em assegurar ao\nidoso todos os direitos da cidadania, garantindo a sua plena convivência\n"
private def salto_inc_31f2681adccce36a_c1 : String := "familiar e participação na comunidade, defendendo sua dignidade, bem­\nestar e o direito à vida;\nAv. João XXIII. 1157. Fone/Fax 1451 256.1241. CEP 85998-000 - Mercedes. PR\n"
private def salto_inc_31f2681adccce36a_c2 : String := "E-mail: pmercedes@fsnet.com.br. CNPJ 95.719.373/0001-23\nPrefeitura do Municipio de Mercedes\nEstado do Parana\nLei n° 411/2004 - fls. u\n"
private def salto_inc_31f2681adccce36a_c3 : String := "[J - A divulgac;:do dos conhecimentos quanto aa processo natural de\nenvelhecimento, atraves dos meios de comunicac;:do;\nIII - 0 tratamento aa idoso sem discriminac;:do em qualquer natureza;"
def salto_inc_31f2681adccce36a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2004-11-05;411", sourceId := 1094959669927, snapshot := "txt/1094959669927.txt", sha256 := "923329c5f203d385b22dd09eb5a5a464b703468fde44afad3ec98c6b9d247e15", trechoExato := "", inicio := 1102, fim := 1734, linhaInicio := 32, linhaFim := 43, ponteiroJson := "", trechoPartes := [salto_inc_31f2681adccce36a_c0, salto_inc_31f2681adccce36a_c1, salto_inc_31f2681adccce36a_c2, salto_inc_31f2681adccce36a_c3] }
private def salto_inc_31f2681adccce36a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 138, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_31f2681adccce36a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_31f2681adccce36a_c0 = some (salto_inc_31f2681adccce36a_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_31f2681adccce36a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 309, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_31f2681adccce36a_p1 : BrLaw.Evidencia.escanearParte salto_inc_31f2681adccce36a_s0 salto_inc_31f2681adccce36a_c1 = some (salto_inc_31f2681adccce36a_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_31f2681adccce36a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 443, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_31f2681adccce36a_p2 : BrLaw.Evidencia.escanearParte salto_inc_31f2681adccce36a_s1 salto_inc_31f2681adccce36a_c2 = some (salto_inc_31f2681adccce36a_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_31f2681adccce36a_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 97, Char.ofNat 122, Char.ofNat 101, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 58, Char.ofNat 59, Char.ofNat 99, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 48, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73]], charCount := 632, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_31f2681adccce36a_p3 : BrLaw.Evidencia.escanearParte salto_inc_31f2681adccce36a_s2 salto_inc_31f2681adccce36a_c3 = some (salto_inc_31f2681adccce36a_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_31f2681adccce36a_fim : BrLaw.Evidencia.finalizarScan salto_inc_31f2681adccce36a_s3 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem salto_inc_31f2681adccce36a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_31f2681adccce36a_evidencia .inciso 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_31f2681adccce36a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_31f2681adccce36a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_31f2681adccce36a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_31f2681adccce36a_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_31f2681adccce36a_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_31f2681adccce36a_fim (by decide +kernel)

-- LO 1342/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de IV
def salto_inc_324dcce21b736da4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2015-03-23;1342", sourceId := 170983422903, snapshot := "txt/170983422903.txt", sha256 := "e4963300f0e021da6a50f684405a08d08a13031e67f7d7ce2bafd8a407dcd993", trechoExato := "I - taxa de inscrição;\n11 - transporte, hospedagem e alimentação;\n111 - trajes e calçados;\nIV - cabeleireiro, maquiagem, pedicure, manicure e depilação;", inicio := 1174, fim := 1326, linhaInicio := 31, linhaFim := 34, ponteiroJson := "" }
theorem salto_inc_324dcce21b736da4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_324dcce21b736da4_evidencia .inciso 100 400 := by decide +kernel

-- LO 292/2001 | nao_verificada | Salto na numeração de incisos em Art. 4: V seguido de X
def salto_inc_99e3fd5c5354d35c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2001-03-11;292", sourceId := 810508991783, snapshot := "txt/810508991783.txt", sha256 := "ae206722f58f5a5d0c9f1e2069cdc8c4b36c75c44c8649722592727bcaf19b8a", trechoExato := "V - Desempenhar as funyoes reservadas no Regulamento do Programa Nacional", inicio := 3411, fim := 3484, linhaInicio := 70, linhaFim := 70, ponteiroJson := "" }, { papel := "inciso_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2001-03-11;292", sourceId := 810508991783, snapshot := "txt/810508991783.txt", sha256 := "ae206722f58f5a5d0c9f1e2069cdc8c4b36c75c44c8649722592727bcaf19b8a", trechoExato := "X-", inicio := 3944, fim := 3946, linhaInicio := 89, linhaFim := 89, ponteiroJson := "" }]
theorem salto_inc_99e3fd5c5354d35c : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_inc_99e3fd5c5354d35c_evidencias ((BrLaw.saltos [100, 400, 500, 1000]).contains (500, 1000) = true) := by decide +kernel

end BrLaw.Achados.Mer
