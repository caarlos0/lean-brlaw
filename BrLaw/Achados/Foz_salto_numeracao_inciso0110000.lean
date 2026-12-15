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

-- LO 4318/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_1b2f9144ccd47673_c0 : String := "I - deixar de cumprir a exigência do art. 2º desta Lei;\n\n       11 - substituir os fins estatutários ou negar-se a prestar serviços nestes compreendidos ou\n"
private def salto_inc_1b2f9144ccd47673_c1 : String := "quando solicitados pela municipalidade, salvo este último por justo motivo;\n\n        111 - alterar sua denominação e, dentro de 30 (trinta) dias contados da averbação no Registro\n"
private def salto_inc_1b2f9144ccd47673_c2 : String := "Público, deixar de enviar a mesma à Câmara Municipal para tornar-se objeto de nova lei;\n\n"
private def salto_inc_1b2f9144ccd47673_c3 : String := "        IV - eleger nova diretoria após esta declaração de utilidade pública e deixar de comprovar a"
def salto_inc_1b2f9144ccd47673_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2015-03-04;4318", sourceId := 928, snapshot := "txt/928.txt", sha256 := "af7dbecbb993e39280c77e629dd4212e1fa358dc4d3152726f8d698f16f4d544", trechoExato := "", inicio := 1537, fim := 2061, linhaInicio := 30, linhaFim := 38, ponteiroJson := "", trechoPartes := [salto_inc_1b2f9144ccd47673_c0, salto_inc_1b2f9144ccd47673_c1, salto_inc_1b2f9144ccd47673_c2, salto_inc_1b2f9144ccd47673_c3] }
private def salto_inc_1b2f9144ccd47673_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1b2f9144ccd47673_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_1b2f9144ccd47673_c0 = some (salto_inc_1b2f9144ccd47673_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1b2f9144ccd47673_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 335, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1b2f9144ccd47673_p1 : BrLaw.Evidencia.escanearParte salto_inc_1b2f9144ccd47673_s0 salto_inc_1b2f9144ccd47673_c1 = some (salto_inc_1b2f9144ccd47673_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1b2f9144ccd47673_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 424, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1b2f9144ccd47673_p2 : BrLaw.Evidencia.escanearParte salto_inc_1b2f9144ccd47673_s1 salto_inc_1b2f9144ccd47673_c2 = some (salto_inc_1b2f9144ccd47673_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1b2f9144ccd47673_f3 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 120, Char.ofNat 105, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 243, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_1b2f9144ccd47673_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_1b2f9144ccd47673_f3 :: salto_inc_1b2f9144ccd47673_s2.curFragsRev, charCount := 524, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1b2f9144ccd47673_p3 : BrLaw.Evidencia.escanearParte salto_inc_1b2f9144ccd47673_s2 salto_inc_1b2f9144ccd47673_c3 = some (salto_inc_1b2f9144ccd47673_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_1b2f9144ccd47673_s2) (p := salto_inc_1b2f9144ccd47673_c3) (frag := salto_inc_1b2f9144ccd47673_f3) (n := 100) (by decide +kernel) rfl (by decide)
private theorem salto_inc_1b2f9144ccd47673_fim : BrLaw.Evidencia.finalizarScan salto_inc_1b2f9144ccd47673_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_1b2f9144ccd47673 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1b2f9144ccd47673_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1b2f9144ccd47673_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1b2f9144ccd47673_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1b2f9144ccd47673_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1b2f9144ccd47673_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_1b2f9144ccd47673_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_1b2f9144ccd47673_fim (by decide +kernel)

-- LO 2853/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 8: II seguido de VI
def salto_inc_ec17fe4225cd82f6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-12-09;2853", sourceId := 4993, snapshot := "txt/4993.txt", sha256 := "7b95c6cf74fc401f7dcb55544197346f284d7666f8f54c234a60dfbaa62ee6e8", trechoExato := "II — composição e decoração de acordo com o t\nHI — composição dos elementos auxiliares;\nIV -cor;\n\nV-— criatividade;\n\nVI — iluminação;", inicio := 3590, fim := 3723, linhaInicio := 102, linhaFim := 108, ponteiroJson := "" }
theorem salto_inc_ec17fe4225cd82f6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ec17fe4225cd82f6_evidencia .inciso 200 600 := by decide +kernel

-- LO 4577/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: II seguido de IV
def salto_inc_fde02654741f553b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-12-19;4577", sourceId := 277, snapshot := "txt/277.txt", sha256 := "762a99b9c85ac987162f295e612ce5d0b99049e05663bd09c3038d33bc50ca92", trechoExato := "II - disponibilidade de áreas municipais;\n\nHI - localização;\n\nIV - dimensão total da área;", inicio := 1854, fim := 1944, linhaInicio := 45, linhaFim := 49, ponteiroJson := "" }
theorem salto_inc_fde02654741f553b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_fde02654741f553b_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Foz
