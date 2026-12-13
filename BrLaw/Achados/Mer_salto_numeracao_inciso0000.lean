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

-- LO 1342/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de IV
private def salto_inc_8c4ce567b8be5f76_c0 : String := "I - taxa de inscrição;\n\n\n                 11 - transporte, hospedagem e alimentação;\n\n\n                 111 - trajes e calçados;\n\n\n"
private def salto_inc_8c4ce567b8be5f76_c1 : String := "                 IV - cabeleireiro, maquiagem, pedicure, manicure e depilação;"
def salto_inc_8c4ce567b8be5f76_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2015-03-23;1342", sourceId := 170983422903, snapshot := "txt/170983422903.txt", sha256 := "e1ba0f3d0008c45bf57139093820204ebe308c22896e28643816a1e43a43263d", trechoExato := "", inicio := 2061, fim := 2270, linhaInicio := 40, linhaFim := 49, ponteiroJson := "", trechoPartes := [salto_inc_8c4ce567b8be5f76_c0, salto_inc_8c4ce567b8be5f76_c1] }
private def salto_inc_8c4ce567b8be5f76_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 131, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8c4ce567b8be5f76_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_8c4ce567b8be5f76_c0 = some (salto_inc_8c4ce567b8be5f76_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8c4ce567b8be5f76_f1 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 105, Char.ofNat 112, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 109, Char.ofNat 101, Char.ofNat 103, Char.ofNat 97, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_8c4ce567b8be5f76_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_8c4ce567b8be5f76_f1 :: salto_inc_8c4ce567b8be5f76_s0.curFragsRev, charCount := 209, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8c4ce567b8be5f76_p1 : BrLaw.Evidencia.escanearParte salto_inc_8c4ce567b8be5f76_s0 salto_inc_8c4ce567b8be5f76_c1 = some (salto_inc_8c4ce567b8be5f76_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_8c4ce567b8be5f76_s0) (p := salto_inc_8c4ce567b8be5f76_c1) (frag := salto_inc_8c4ce567b8be5f76_f1) (n := 78) (by decide +kernel) rfl (by decide)
private theorem salto_inc_8c4ce567b8be5f76_fim : BrLaw.Evidencia.finalizarScan salto_inc_8c4ce567b8be5f76_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_8c4ce567b8be5f76 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8c4ce567b8be5f76_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8c4ce567b8be5f76_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8c4ce567b8be5f76_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_8c4ce567b8be5f76_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_8c4ce567b8be5f76_fim (by decide +kernel)

end BrLaw.Achados.Mer
