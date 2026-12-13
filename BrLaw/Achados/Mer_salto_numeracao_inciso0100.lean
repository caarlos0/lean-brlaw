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

-- LO 292/2001 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: I seguido de IV
private def salto_inc_2724b2de2f095bc4_c0 : String := "I-        Acompanhar e avaliar execuyao das ayoes definidas na forma do Paragrafo\n                  1 ° do artigo 2°;\n"
private def salto_inc_2724b2de2f095bc4_c1 : String := "       1I -      Aprovar a relayiio de familias cadastradas pelo Poder Executivo Municipal\n                 como beneficiarias do programa;\n"
private def salto_inc_2724b2de2f095bc4_c2 : String := "       11I -     Aprovar      os   relat6rios       trimestrais      de   freqGencia    escolar   das    crianyas\n                 beneficiarias;\n"
private def salto_inc_2724b2de2f095bc4_c3 : String := "       IV -      Estimular a participayiio comunitaria no controle da execuyiio do programa"
def salto_inc_2724b2de2f095bc4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2001-03-11;292", sourceId := 810508991783, snapshot := "txt/810508991783.txt", sha256 := "c3f3145134d7edd8d7cc2f5134f7a91c3d141406e0553e9c6ec72b65a460f76b", trechoExato := "", inicio := 4872, fim := 5367, linhaInicio := 107, linhaFim := 113, ponteiroJson := "", trechoPartes := [salto_inc_2724b2de2f095bc4_c0, salto_inc_2724b2de2f095bc4_c1, salto_inc_2724b2de2f095bc4_c2, salto_inc_2724b2de2f095bc4_c3] }
private def salto_inc_2724b2de2f095bc4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 118, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2724b2de2f095bc4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_2724b2de2f095bc4_c0 = some (salto_inc_2724b2de2f095bc4_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2724b2de2f095bc4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 258, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2724b2de2f095bc4_p1 : BrLaw.Evidencia.escanearParte salto_inc_2724b2de2f095bc4_s0 salto_inc_2724b2de2f095bc4_c1 = some (salto_inc_2724b2de2f095bc4_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2724b2de2f095bc4_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 404, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2724b2de2f095bc4_p2 : BrLaw.Evidencia.escanearParte salto_inc_2724b2de2f095bc4_s1 salto_inc_2724b2de2f095bc4_c2 = some (salto_inc_2724b2de2f095bc4_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2724b2de2f095bc4_f3 : List Char := [Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 105, Char.ofNat 121, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 105, Char.ofNat 121, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 109, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_2724b2de2f095bc4_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_2724b2de2f095bc4_f3 :: salto_inc_2724b2de2f095bc4_s2.curFragsRev, charCount := 495, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2724b2de2f095bc4_p3 : BrLaw.Evidencia.escanearParte salto_inc_2724b2de2f095bc4_s2 salto_inc_2724b2de2f095bc4_c3 = some (salto_inc_2724b2de2f095bc4_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_2724b2de2f095bc4_s2) (p := salto_inc_2724b2de2f095bc4_c3) (frag := salto_inc_2724b2de2f095bc4_f3) (n := 91) (by decide +kernel) rfl (by decide)
private theorem salto_inc_2724b2de2f095bc4_fim : BrLaw.Evidencia.finalizarScan salto_inc_2724b2de2f095bc4_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_2724b2de2f095bc4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2724b2de2f095bc4_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2724b2de2f095bc4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2724b2de2f095bc4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2724b2de2f095bc4_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2724b2de2f095bc4_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_2724b2de2f095bc4_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_2724b2de2f095bc4_fim (by decide +kernel)

end BrLaw.Achados.Mer
