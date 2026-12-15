import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 4591/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 2, parágrafo único: I seguido de IV
private def salto_inc_0994d955e99051ab_c0 : String := "I - deixar de cumprir a exigência do art. 2º desta Lei;\n\n        11 - substituir os fins estatutários ou negar-se a prestar serviços nestes compreendidos ou\n"
private def salto_inc_0994d955e99051ab_c1 : String := " quando solicitados pela municipalidade, salvo este último por justo motivo;\n\n         111 - alterar sua denominação e, dentro de 30 (trinta) dias contados da averbação no Registro\n"
private def salto_inc_0994d955e99051ab_c2 : String := " Público, deixar de enviar a mesma à Câmara Municipal para tomar-se objeto de nova lei;\n\n"
private def salto_inc_0994d955e99051ab_c3 : String := "        IV - eleger nova diretoria após esta declaração de utilidade pública e deixar de comprovar a"
def salto_inc_0994d955e99051ab_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-03-05;4591", sourceId := 271, snapshot := "txt/271.txt", sha256 := "65038918199403592fded2aa639caaab317eb6195a80d0c996b1f09dc38d9a59", trechoExato := "", inicio := 1500, fim := 2027, linhaInicio := 28, linhaFim := 36, ponteiroJson := "", trechoPartes := [salto_inc_0994d955e99051ab_c0, salto_inc_0994d955e99051ab_c1, salto_inc_0994d955e99051ab_c2, salto_inc_0994d955e99051ab_c3] }
private def salto_inc_0994d955e99051ab_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 157, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_0994d955e99051ab_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_0994d955e99051ab_c0 = some (salto_inc_0994d955e99051ab_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_0994d955e99051ab_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 338, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_0994d955e99051ab_p1 : BrLaw.Evidencia.escanearParte salto_inc_0994d955e99051ab_s0 salto_inc_0994d955e99051ab_c1 = some (salto_inc_0994d955e99051ab_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_0994d955e99051ab_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 427, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_0994d955e99051ab_p2 : BrLaw.Evidencia.escanearParte salto_inc_0994d955e99051ab_s1 salto_inc_0994d955e99051ab_c2 = some (salto_inc_0994d955e99051ab_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_0994d955e99051ab_f3 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 120, Char.ofNat 105, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 243, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_0994d955e99051ab_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_0994d955e99051ab_f3 :: salto_inc_0994d955e99051ab_s2.curFragsRev, charCount := 527, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_0994d955e99051ab_p3 : BrLaw.Evidencia.escanearParte salto_inc_0994d955e99051ab_s2 salto_inc_0994d955e99051ab_c3 = some (salto_inc_0994d955e99051ab_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_0994d955e99051ab_s2) (p := salto_inc_0994d955e99051ab_c3) (frag := salto_inc_0994d955e99051ab_f3) (n := 100) (by decide +kernel) rfl (by decide)
private theorem salto_inc_0994d955e99051ab_fim : BrLaw.Evidencia.finalizarScan salto_inc_0994d955e99051ab_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_0994d955e99051ab : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_0994d955e99051ab_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_0994d955e99051ab_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_0994d955e99051ab_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_0994d955e99051ab_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_0994d955e99051ab_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_0994d955e99051ab_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_0994d955e99051ab_fim (by decide +kernel)

-- LO 3419/2007 | verificada_no_kernel | Salto na numeração de incisos em Art. 10: I seguido de IV
private def salto_inc_970a7654bbcd542b_c0 : String := "I- desvincular-se do órgão de origem da sua representação;\n\nKH - faltar a três reuniões consecutivas não justificadas ou a cinco intercaladas sem justificativa.\n"
private def salto_inc_970a7654bbcd542b_c1 : String := "que deverá ser apresentada na forma prevista no regimento interno do Conselho;\n\nHI - apresentar renúncia ao Conselho que será lida na sessão seguinte a de sua recepção pela\n"
private def salto_inc_970a7654bbcd542b_c2 : String := "Comissão Executiva;\n\nIV - apresentar procedimento incompatível com a dignidade das funções;"
def salto_inc_970a7654bbcd542b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2007-12-19;3419", sourceId := 4327, snapshot := "txt/4327.txt", sha256 := "38bf1fca79b099d9e626eb19b9a185a57c71f4b5e17ad33e512f4e2eca3fadb6", trechoExato := "", inicio := 8340, fim := 8765, linhaInicio := 184, linhaFim := 192, ponteiroJson := "", trechoPartes := [salto_inc_970a7654bbcd542b_c0, salto_inc_970a7654bbcd542b_c1, salto_inc_970a7654bbcd542b_c2] }
private def salto_inc_970a7654bbcd542b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 161, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_970a7654bbcd542b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_970a7654bbcd542b_c0 = some (salto_inc_970a7654bbcd542b_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_970a7654bbcd542b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 334, lineCount := 6, prevRefArt := true, prevRefSub := true }
private theorem salto_inc_970a7654bbcd542b_p1 : BrLaw.Evidencia.escanearParte salto_inc_970a7654bbcd542b_s0 salto_inc_970a7654bbcd542b_c1 = some (salto_inc_970a7654bbcd542b_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_970a7654bbcd542b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 103, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 237, Char.ofNat 116, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 425, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_970a7654bbcd542b_p2 : BrLaw.Evidencia.escanearParte salto_inc_970a7654bbcd542b_s1 salto_inc_970a7654bbcd542b_c2 = some (salto_inc_970a7654bbcd542b_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_970a7654bbcd542b_fim : BrLaw.Evidencia.finalizarScan salto_inc_970a7654bbcd542b_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_970a7654bbcd542b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_970a7654bbcd542b_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_970a7654bbcd542b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_970a7654bbcd542b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_970a7654bbcd542b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_970a7654bbcd542b_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_970a7654bbcd542b_fim (by decide +kernel)

end BrLaw.Achados.Foz
