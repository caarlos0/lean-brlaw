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

-- LO 4.571/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_16db3056b764f5d6_c0 : String := "I - deixar de cumprir a exigência do art. 2º desta Lei;\n\n       H - substituir os fins estatutários ou negar-se a prestar serviços nestes compreendidos ou\n"
private def salto_inc_16db3056b764f5d6_c1 : String := "quando solicitados pela municipalidade, salvo este último por justo motivo;\n\n        IH - alterar sua denominação e, dentro de 30 (trinta) dias contados da averbação no Registro\n"
private def salto_inc_16db3056b764f5d6_c2 : String := "Público, deixar de enviar a mesma à Câmara Municipal para tornar-se objeto de nova lei;\n\n"
private def salto_inc_16db3056b764f5d6_c3 : String := "        IV - eleger nova diretoria após esta declaração de utilidade pública e deixar de comprovar a"
def salto_inc_16db3056b764f5d6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-12-19;4571", sourceId := 165, snapshot := "txt/165.txt", sha256 := "e1b00f090448c2a1546b51fdae54337934b7f0dffda060f8c58219cae3c1baf6", trechoExato := "", inicio := 1540, fim := 2062, linhaInicio := 31, linhaFim := 39, ponteiroJson := "", trechoPartes := [salto_inc_16db3056b764f5d6_c0, salto_inc_16db3056b764f5d6_c1, salto_inc_16db3056b764f5d6_c2, salto_inc_16db3056b764f5d6_c3] }
private def salto_inc_16db3056b764f5d6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_16db3056b764f5d6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_16db3056b764f5d6_c0 = some (salto_inc_16db3056b764f5d6_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_16db3056b764f5d6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 333, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_16db3056b764f5d6_p1 : BrLaw.Evidencia.escanearParte salto_inc_16db3056b764f5d6_s0 salto_inc_16db3056b764f5d6_c1 = some (salto_inc_16db3056b764f5d6_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_16db3056b764f5d6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 422, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_16db3056b764f5d6_p2 : BrLaw.Evidencia.escanearParte salto_inc_16db3056b764f5d6_s1 salto_inc_16db3056b764f5d6_c2 = some (salto_inc_16db3056b764f5d6_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_16db3056b764f5d6_f3 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 120, Char.ofNat 105, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 243, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_16db3056b764f5d6_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_16db3056b764f5d6_f3 :: salto_inc_16db3056b764f5d6_s2.curFragsRev, charCount := 522, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_16db3056b764f5d6_p3 : BrLaw.Evidencia.escanearParte salto_inc_16db3056b764f5d6_s2 salto_inc_16db3056b764f5d6_c3 = some (salto_inc_16db3056b764f5d6_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_16db3056b764f5d6_s2) (p := salto_inc_16db3056b764f5d6_c3) (frag := salto_inc_16db3056b764f5d6_f3) (n := 100) (by decide +kernel) rfl (by decide)
private theorem salto_inc_16db3056b764f5d6_fim : BrLaw.Evidencia.finalizarScan salto_inc_16db3056b764f5d6_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_16db3056b764f5d6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_16db3056b764f5d6_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_16db3056b764f5d6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_16db3056b764f5d6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_16db3056b764f5d6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_16db3056b764f5d6_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_16db3056b764f5d6_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_16db3056b764f5d6_fim (by decide +kernel)

end BrLaw.Achados.Foz
