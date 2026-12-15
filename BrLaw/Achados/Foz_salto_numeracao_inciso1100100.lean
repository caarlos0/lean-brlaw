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

-- LO 3226/2006 | verificada_no_kernel | Salto na numeração de incisos em Art. 11: IV seguido de VI
private def salto_inc_03e838d4480ddc88_c0 : String := "IV - conceder subvenções ou contribuições previstas em dotação orçamentária específica, como\n"
private def salto_inc_03e838d4480ddc88_c1 : String := "mecanismo complementar de manutenção de suas atividades, a entidades filantrópicas e beneficentes de\n"
private def salto_inc_03e838d4480ddc88_c2 : String := "cunho social sem fins lucrativos, na forma da legislação vigente, através de previsão orçamentária\npertinente;\n\n"
private def salto_inc_03e838d4480ddc88_c3 : String := "- contrair operação de crédito por Antecipação de Receita Orçamentária, observado o art. 32 e\n\nnos io do art. 38, da Lei Complementar Federal nº 101, de 4 de maio de 2000; m AO\n\n"
private def salto_inc_03e838d4480ddc88_c4 : String := "Leflitura do Manicípio de Sep do Iguaçu\n\nESTADO DO PARANÁ\n\nVI - firmar Acordos, Convênios e Termos de Parceria, respectivamente, com a União, com os"
def salto_inc_03e838d4480ddc88_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2006-06-30;3226", sourceId := 4444, snapshot := "txt/4444.txt", sha256 := "d94be4fb854c4e04eb6cc7c6067eed3b90193138f638c5c51c510cd9ec0dfa29", trechoExato := "", inicio := 10170, fim := 10802, linhaInicio := 239, linhaFim := 252, ponteiroJson := "", trechoPartes := [salto_inc_03e838d4480ddc88_c0, salto_inc_03e838d4480ddc88_c1, salto_inc_03e838d4480ddc88_c2, salto_inc_03e838d4480ddc88_c3, salto_inc_03e838d4480ddc88_c4] }
private def salto_inc_03e838d4480ddc88_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 93, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_03e838d4480ddc88_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_03e838d4480ddc88_c0 = some (salto_inc_03e838d4480ddc88_s0, [(.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def salto_inc_03e838d4480ddc88_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 194, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_03e838d4480ddc88_p1 : BrLaw.Evidencia.escanearParte salto_inc_03e838d4480ddc88_s0 salto_inc_03e838d4480ddc88_c1 = some (salto_inc_03e838d4480ddc88_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_03e838d4480ddc88_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_03e838d4480ddc88_p2 : BrLaw.Evidencia.escanearParte salto_inc_03e838d4480ddc88_s1 salto_inc_03e838d4480ddc88_c2 = some (salto_inc_03e838d4480ddc88_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_03e838d4480ddc88_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 484, lineCount := 9, prevRefArt := true, prevRefSub := true }
private theorem salto_inc_03e838d4480ddc88_p3 : BrLaw.Evidencia.escanearParte salto_inc_03e838d4480ddc88_s2 salto_inc_03e838d4480ddc88_c3 = some (salto_inc_03e838d4480ddc88_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_03e838d4480ddc88_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 105, Char.ofNat 110, Char.ofNat 85, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 84, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 110, Char.ofNat 234, Char.ofNat 118, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 65, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]], charCount := 632, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_03e838d4480ddc88_p4 : BrLaw.Evidencia.escanearParte salto_inc_03e838d4480ddc88_s3 salto_inc_03e838d4480ddc88_c4 = some (salto_inc_03e838d4480ddc88_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_03e838d4480ddc88_fim : BrLaw.Evidencia.finalizarScan salto_inc_03e838d4480ddc88_s4 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_03e838d4480ddc88 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_03e838d4480ddc88_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_03e838d4480ddc88_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_03e838d4480ddc88_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_03e838d4480ddc88_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_03e838d4480ddc88_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_03e838d4480ddc88_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_03e838d4480ddc88_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_03e838d4480ddc88_fim (by decide +kernel)

-- LO 3025/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 8: II seguido de IV
private def salto_inc_3402cfb9feb1b0b2_c0 : String := "II — órgãos Colegiados de Aconselhamento;\n\nNI — órgãos de Administração Geral:\n\na) de natureza Instrumental ou Órgãos-meio;\n\nb) de natureza Substantiva ou Programática.\n\n"
private def salto_inc_3402cfb9feb1b0b2_c1 : String := "IV — órgãos de Administração Indireta ou Descentralizada."
def salto_inc_3402cfb9feb1b0b2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-01-18;3025", sourceId := 2032, snapshot := "txt/2032.txt", sha256 := "67babb07f082f947ac6a6e3ea4889e37451e0d88360b7fa35875b706bc7ec5d1", trechoExato := "", inicio := 3321, fim := 3548, linhaInicio := 87, linhaFim := 95, ponteiroJson := "", trechoPartes := [salto_inc_3402cfb9feb1b0b2_c0, salto_inc_3402cfb9feb1b0b2_c1] }
private def salto_inc_3402cfb9feb1b0b2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 170, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3402cfb9feb1b0b2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_3402cfb9feb1b0b2_c0 = some (salto_inc_3402cfb9feb1b0b2_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3402cfb9feb1b0b2_f1 : List Char := [Char.ofNat 46, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 65, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 227, Char.ofNat 103, Char.ofNat 114, Char.ofNat 243, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_3402cfb9feb1b0b2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_3402cfb9feb1b0b2_f1 :: salto_inc_3402cfb9feb1b0b2_s0.curFragsRev, charCount := 227, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3402cfb9feb1b0b2_p1 : BrLaw.Evidencia.escanearParte salto_inc_3402cfb9feb1b0b2_s0 salto_inc_3402cfb9feb1b0b2_c1 = some (salto_inc_3402cfb9feb1b0b2_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_3402cfb9feb1b0b2_s0) (p := salto_inc_3402cfb9feb1b0b2_c1) (frag := salto_inc_3402cfb9feb1b0b2_f1) (n := 57) (by decide +kernel) rfl (by decide)
private theorem salto_inc_3402cfb9feb1b0b2_fim : BrLaw.Evidencia.finalizarScan salto_inc_3402cfb9feb1b0b2_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_3402cfb9feb1b0b2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3402cfb9feb1b0b2_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3402cfb9feb1b0b2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3402cfb9feb1b0b2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_3402cfb9feb1b0b2_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_3402cfb9feb1b0b2_fim (by decide +kernel)

end BrLaw.Achados.Foz
