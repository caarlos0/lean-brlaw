import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 76/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: VII seguido de IX
def salto_inc_7c609ea536ec7122_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-08-29;76", sourceId := 1248, snapshot := "txt/1248.txt", sha256 := "fcb181c2d762e1fb171f4443e51d6908d532afaeb0b2f70a3c10542847df6ac8", trechoExato := "VII - o Anexo de Riscos Fiscais;\n\nIX - as disposições gerais.", inicio := 1393, fim := 1454, linhaInicio := 39, linhaFim := 41, ponteiroJson := "" }
theorem salto_inc_7c609ea536ec7122 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7c609ea536ec7122_evidencia .inciso 700 900 := by decide +kernel

-- LC 11/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_7e57330fb2f5b2b9_c0 : String := "II - assessorar o Prefeito nos assuntos politicos, administrativos.\nsociais e economicos;\n                       III auxiliar o Prefeito para desempenhar missoes oticiais:\n"
private def salto_inc_7e57330fb2f5b2b9_c1 : String := "                       IV - promover a articula^ao do Prefeito com institui^oes"
def salto_inc_7e57330fb2f5b2b9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2009-06-25;11", sourceId := 2196, snapshot := "txt/2196.txt", sha256 := "c7afedf1e7cbf9b7fab1e8d9e69099595be43e627fa384b136c6bab57cf92e1c", trechoExato := "", inicio := 888, fim := 1139, linhaInicio := 21, linhaFim := 24, ponteiroJson := "", trechoPartes := [salto_inc_7e57330fb2f5b2b9_c0, salto_inc_7e57330fb2f5b2b9_c1] }
private def salto_inc_7e57330fb2f5b2b9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 172, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7e57330fb2f5b2b9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_7e57330fb2f5b2b9_c0 = some (salto_inc_7e57330fb2f5b2b9_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_7e57330fb2f5b2b9_f1 : List Char := [Char.ofNat 115, Char.ofNat 101, Char.ofNat 111, Char.ofNat 94, Char.ofNat 105, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 94, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_7e57330fb2f5b2b9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_7e57330fb2f5b2b9_f1 :: salto_inc_7e57330fb2f5b2b9_s0.curFragsRev, charCount := 251, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7e57330fb2f5b2b9_p1 : BrLaw.Evidencia.escanearParte salto_inc_7e57330fb2f5b2b9_s0 salto_inc_7e57330fb2f5b2b9_c1 = some (salto_inc_7e57330fb2f5b2b9_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_7e57330fb2f5b2b9_s0) (p := salto_inc_7e57330fb2f5b2b9_c1) (frag := salto_inc_7e57330fb2f5b2b9_f1) (n := 79) (by decide +kernel) rfl (by decide)
private theorem salto_inc_7e57330fb2f5b2b9_fim : BrLaw.Evidencia.finalizarScan salto_inc_7e57330fb2f5b2b9_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_7e57330fb2f5b2b9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7e57330fb2f5b2b9_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7e57330fb2f5b2b9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7e57330fb2f5b2b9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_7e57330fb2f5b2b9_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_7e57330fb2f5b2b9_fim (by decide +kernel)

-- LO 127/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
def salto_inc_dfd8338bdceaa2f5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-12-12;127", sourceId := 1120, snapshot := "txt/1120.txt", sha256 := "a48dce594afae192aa6072ed8e917f1c1f134032ebe2bf7e612ca8285516f3ca", trechoExato := "II - orçamento total ou parcial do custo das obras, em conformidade\ncom o Anexo Único desta Lei;\n\nIV - determinação da parcela do custo das obras a ser ressarcida pela", inicio := 3480, fim := 3647, linhaInicio := 77, linhaFim := 80, ponteiroJson := "" }
theorem salto_inc_dfd8338bdceaa2f5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_dfd8338bdceaa2f5_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Tol
