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

-- LO 890/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: IX seguido de XI
private def salto_inc_5deeb66e6549b076_c0 : String := "IX - das instituições de ensino superior públicas e privadas;\nX • de entidades não-governamentais (ONGs, igrejas, pastorais, etc.);\n"
private def salto_inc_5deeb66e6549b076_c1 : String := "XI - das cooperativas agrícolas instaladas no Município;"
def salto_inc_5deeb66e6549b076_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-08-13;890", sourceId := 737182302436, snapshot := "txt/737182302436.txt", sha256 := "4536ad438a0ec4505bafbb862cb81293ba40f20eaf881b4cc97d45dbf030a06b", trechoExato := "", inicio := 1627, fim := 1815, linhaInicio := 34, linhaFim := 36, ponteiroJson := "", trechoPartes := [salto_inc_5deeb66e6549b076_c0, salto_inc_5deeb66e6549b076_c1] }
private def salto_inc_5deeb66e6549b076_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 132, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5deeb66e6549b076_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5deeb66e6549b076_c0 = some (salto_inc_5deeb66e6549b076_s0, [(.cabecalho .inciso 900 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5deeb66e6549b076_f1 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 237, Char.ofNat 114, Char.ofNat 103, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 88]
private def salto_inc_5deeb66e6549b076_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_5deeb66e6549b076_f1 :: salto_inc_5deeb66e6549b076_s0.curFragsRev, charCount := 188, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5deeb66e6549b076_p1 : BrLaw.Evidencia.escanearParte salto_inc_5deeb66e6549b076_s0 salto_inc_5deeb66e6549b076_c1 = some (salto_inc_5deeb66e6549b076_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_5deeb66e6549b076_s0) (p := salto_inc_5deeb66e6549b076_c1) (frag := salto_inc_5deeb66e6549b076_f1) (n := 56) (by decide +kernel) rfl (by decide)
private theorem salto_inc_5deeb66e6549b076_fim : BrLaw.Evidencia.finalizarScan salto_inc_5deeb66e6549b076_s1 = some (.cabecalho .inciso 1100 false, false) := by decide +kernel
theorem salto_inc_5deeb66e6549b076 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5deeb66e6549b076_evidencia .inciso 900 1100 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5deeb66e6549b076_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5deeb66e6549b076_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5deeb66e6549b076_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5deeb66e6549b076_fim (by decide +kernel)

-- LO 391/2004 | nao_verificada | Salto na numeração de incisos em Art. 2: I seguido de III
def salto_inc_8c495a30e573070e_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2004-07-06;391", sourceId := 1065941651210, snapshot := "txt/1065941651210.txt", sha256 := "95aec3e579c359e5932d0c794bbc9c099aacec1ead09e85087ff4824ba4643ce", trechoExato := "I - firmar convênios com Colégios Agrícolas Associações e", inicio := 908, fim := 965, linhaInicio := 28, linhaFim := 28, ponteiroJson := "" }, { papel := "inciso_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2004-07-06;391", sourceId := 1065941651210, snapshot := "txt/1065941651210.txt", sha256 := "95aec3e579c359e5932d0c794bbc9c099aacec1ead09e85087ff4824ba4643ce", trechoExato := "III - elaborar materiais informativos e educativos sobre plantas", inicio := 1157, fim := 1221, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }]
theorem salto_inc_8c495a30e573070e : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_inc_8c495a30e573070e_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Mer
