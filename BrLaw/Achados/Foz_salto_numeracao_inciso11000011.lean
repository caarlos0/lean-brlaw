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

-- LO 3083/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: II seguido de IV
def salto_inc_060d441d0ea69433_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-07-28;3083", sourceId := 4724, snapshot := "txt/4724.txt", sha256 := "7861793f1d662911bff998b65cd62dcb589857ebcb2960639636ebcd788fcc5f", trechoExato := "II - instituições religiosas de diferentes expressões de fé, existentes no município; e\n\nIV - movimentos populares organizados, associações comunitárias e organizações não-", inicio := 3388, fim := 3560, linhaInicio := 79, linhaFim := 81, ponteiroJson := "" }
theorem salto_inc_060d441d0ea69433 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_060d441d0ea69433_evidencia .inciso 200 400 := by decide +kernel

-- LO 3226/2006 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: I seguido de III
def salto_inc_348a1180e545fd02_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2006-06-30;3226", sourceId := 4444, snapshot := "txt/4444.txt", sha256 := "d94be4fb854c4e04eb6cc7c6067eed3b90193138f638c5c51c510cd9ec0dfa29", trechoExato := "I- pessoal e encargos sociais;\nKI - juros e encargos da dívida;\nIII - outras despesas correntes;", inicio := 4679, fim := 4775, linhaInicio := 109, linhaFim := 111, ponteiroJson := "" }
theorem salto_inc_348a1180e545fd02 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_348a1180e545fd02_evidencia .inciso 100 300 := by decide +kernel

-- RES 30/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 16: IV seguido de VI
private def salto_inc_61765aa701b6d114_c0 : String := "IV - devolver à Tesouraria da Prefeitura o saldo de caixa existente na Câmara ao final de\ncada exercício;\n\nV-orientar os serviços administrativos da Câmara e elaborar o seu regulamento;\n\n"
private def salto_inc_61765aa701b6d114_c1 : String := "VI - proceder a redação final das resoluções, modificando o Regimento Interno ou"
def salto_inc_61765aa701b6d114_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2005-09-16;30", sourceId := 3828, snapshot := "txt/3828.txt", sha256 := "8b72ab4dee289aaccddb869dc2a1ddc52206c1e41d48d42d27b36ce5407a0f24", trechoExato := "", inicio := 9123, fim := 9390, linhaInicio := 258, linhaFim := 263, ponteiroJson := "", trechoPartes := [salto_inc_61765aa701b6d114_c0, salto_inc_61765aa701b6d114_c1] }
private def salto_inc_61765aa701b6d114_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 187, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_61765aa701b6d114_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_61765aa701b6d114_c0 = some (salto_inc_61765aa701b6d114_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_61765aa701b6d114_f1 : List Char := [Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 100, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 117, Char.ofNat 108, Char.ofNat 111, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 100, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]
private def salto_inc_61765aa701b6d114_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_61765aa701b6d114_f1 :: salto_inc_61765aa701b6d114_s0.curFragsRev, charCount := 267, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_61765aa701b6d114_p1 : BrLaw.Evidencia.escanearParte salto_inc_61765aa701b6d114_s0 salto_inc_61765aa701b6d114_c1 = some (salto_inc_61765aa701b6d114_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_61765aa701b6d114_s0) (p := salto_inc_61765aa701b6d114_c1) (frag := salto_inc_61765aa701b6d114_f1) (n := 80) (by decide +kernel) rfl (by decide)
private theorem salto_inc_61765aa701b6d114_fim : BrLaw.Evidencia.finalizarScan salto_inc_61765aa701b6d114_s1 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_61765aa701b6d114 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_61765aa701b6d114_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_61765aa701b6d114_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_61765aa701b6d114_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_61765aa701b6d114_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_61765aa701b6d114_fim (by decide +kernel)

-- LO 4681/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_d7488c62ad89f5b9_c0 : String := "I - deixar de cumprir a exigência do art. 2º desta Lei;\n\n       11 - substituir os fins estatutários ou negar-se a prestar serviços nestes compreendidos ou\n"
private def salto_inc_d7488c62ad89f5b9_c1 : String := "quando solicitados pela municipalidade, salvo este último por justo motivo;\n\n        111 - alterar sua denominação e, dentro de 30 (trinta) dias contados da averbação no Registro\n"
private def salto_inc_d7488c62ad89f5b9_c2 : String := "Público, deixar de enviar a mesma à Câmara Municipal para tornar-se objeto de nova lei;\n\n"
private def salto_inc_d7488c62ad89f5b9_c3 : String := "       IV - eleger nova diretoria após esta declaração de utilidade pública e deixar de comprovar a"
def salto_inc_d7488c62ad89f5b9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-12-14;4681", sourceId := 83, snapshot := "txt/83.txt", sha256 := "9b96c7d11cee1a6ef3f49ef2f2b877be2fe29e7c996f2f44daa9fcba7f49d895", trechoExato := "", inicio := 1123, fim := 1646, linhaInicio := 26, linhaFim := 34, ponteiroJson := "", trechoPartes := [salto_inc_d7488c62ad89f5b9_c0, salto_inc_d7488c62ad89f5b9_c1, salto_inc_d7488c62ad89f5b9_c2, salto_inc_d7488c62ad89f5b9_c3] }
private def salto_inc_d7488c62ad89f5b9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d7488c62ad89f5b9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_d7488c62ad89f5b9_c0 = some (salto_inc_d7488c62ad89f5b9_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d7488c62ad89f5b9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 335, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d7488c62ad89f5b9_p1 : BrLaw.Evidencia.escanearParte salto_inc_d7488c62ad89f5b9_s0 salto_inc_d7488c62ad89f5b9_c1 = some (salto_inc_d7488c62ad89f5b9_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d7488c62ad89f5b9_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 424, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d7488c62ad89f5b9_p2 : BrLaw.Evidencia.escanearParte salto_inc_d7488c62ad89f5b9_s1 salto_inc_d7488c62ad89f5b9_c2 = some (salto_inc_d7488c62ad89f5b9_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d7488c62ad89f5b9_f3 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 120, Char.ofNat 105, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 243, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_d7488c62ad89f5b9_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_d7488c62ad89f5b9_f3 :: salto_inc_d7488c62ad89f5b9_s2.curFragsRev, charCount := 523, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d7488c62ad89f5b9_p3 : BrLaw.Evidencia.escanearParte salto_inc_d7488c62ad89f5b9_s2 salto_inc_d7488c62ad89f5b9_c3 = some (salto_inc_d7488c62ad89f5b9_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_d7488c62ad89f5b9_s2) (p := salto_inc_d7488c62ad89f5b9_c3) (frag := salto_inc_d7488c62ad89f5b9_f3) (n := 99) (by decide +kernel) rfl (by decide)
private theorem salto_inc_d7488c62ad89f5b9_fim : BrLaw.Evidencia.finalizarScan salto_inc_d7488c62ad89f5b9_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_d7488c62ad89f5b9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_d7488c62ad89f5b9_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d7488c62ad89f5b9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d7488c62ad89f5b9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d7488c62ad89f5b9_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d7488c62ad89f5b9_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_d7488c62ad89f5b9_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_d7488c62ad89f5b9_fim (by decide +kernel)

end BrLaw.Achados.Foz
