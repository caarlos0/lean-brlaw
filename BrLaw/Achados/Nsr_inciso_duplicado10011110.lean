import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 2156/2023 | verificada_no_kernel | Inciso duplicado em Art. 6: XII
private def inc_dup_839b1a3bcc305cec_c0 : String := "XII - manifestar-se sobre pedido de autorização de funcionamento de estabelecimento de \n"
private def inc_dup_839b1a3bcc305cec_c1 : String := "Educação Infantil e de Ensino Fundamental, no âmbito do Município, observadas as normas estabelecidas pelo \n"
private def inc_dup_839b1a3bcc305cec_c2 : String := "Conselho Estadual de Educação, pelo Conselho Municipal de Educação e pelas normas administrativas do \nMunicípio; \n"
private def inc_dup_839b1a3bcc305cec_c3 : String := "XII - manifestar-se sobre a criação e expansão, no âmbito do Município, de cursos de qualquer "
def inc_dup_839b1a3bcc305cec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-03-23;2156", sourceId := 75389525, snapshot := "txt/75389525.txt", sha256 := "47bbab781b7ed020f33f244f871fef3b873b8fcfd6a04ffa45dbed5ca407d281", trechoExato := "", inicio := 4653, fim := 5057, linhaInicio := 80, linhaFim := 84, ponteiroJson := "", trechoPartes := [inc_dup_839b1a3bcc305cec_c0, inc_dup_839b1a3bcc305cec_c1, inc_dup_839b1a3bcc305cec_c2, inc_dup_839b1a3bcc305cec_c3] }
private def inc_dup_839b1a3bcc305cec_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 88, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_839b1a3bcc305cec_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_839b1a3bcc305cec_c0 = some (inc_dup_839b1a3bcc305cec_s0, [(.cabecalho .inciso 1200 false, false)]) := by decide +kernel
private def inc_dup_839b1a3bcc305cec_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 196, lineCount := 2, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_839b1a3bcc305cec_p1 : BrLaw.Evidencia.escanearParte inc_dup_839b1a3bcc305cec_s0 inc_dup_839b1a3bcc305cec_c1 = some (inc_dup_839b1a3bcc305cec_s1, [(.texto, false)]) := by decide +kernel
private def inc_dup_839b1a3bcc305cec_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 310, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_839b1a3bcc305cec_p2 : BrLaw.Evidencia.escanearParte inc_dup_839b1a3bcc305cec_s1 inc_dup_839b1a3bcc305cec_c2 = some (inc_dup_839b1a3bcc305cec_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_839b1a3bcc305cec_f3 : List Char := [Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 98, Char.ofNat 109, Char.ofNat 226, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 110, Char.ofNat 97, Char.ofNat 112, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 45, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 102, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 88]
private def inc_dup_839b1a3bcc305cec_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_839b1a3bcc305cec_f3 :: inc_dup_839b1a3bcc305cec_s2.curFragsRev, charCount := 404, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_839b1a3bcc305cec_p3 : BrLaw.Evidencia.escanearParte inc_dup_839b1a3bcc305cec_s2 inc_dup_839b1a3bcc305cec_c3 = some (inc_dup_839b1a3bcc305cec_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_839b1a3bcc305cec_s2) (p := inc_dup_839b1a3bcc305cec_c3) (frag := inc_dup_839b1a3bcc305cec_f3) (n := 94) (by decide +kernel) rfl (by decide)
private theorem inc_dup_839b1a3bcc305cec_fim : BrLaw.Evidencia.finalizarScan inc_dup_839b1a3bcc305cec_s3 = some (.cabecalho .inciso 1200 false, false) := by decide +kernel
theorem inc_dup_839b1a3bcc305cec : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_839b1a3bcc305cec_evidencia .inciso [1200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_839b1a3bcc305cec_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_839b1a3bcc305cec_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_839b1a3bcc305cec_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_839b1a3bcc305cec_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_839b1a3bcc305cec_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_839b1a3bcc305cec_fim (by decide +kernel)

end BrLaw.Achados.Nsr
