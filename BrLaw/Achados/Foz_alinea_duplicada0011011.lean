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

-- LC 260/2016 | verificada_no_kernel | Alínea duplicada em Art. 49, inciso I: a), b), e)
private def ali_dup_d64da09575a7131a_c0 : String := "a) deixarem de comunicar e promover. dentro dos prazos legais. as alterações cadastrais exigidas:\n\n"
private def ali_dup_d64da09575a7131a_c1 : String := "                               b) deixarem de atender as notificações da Fazenda Pública Municipal no prazo determinado;\n\n"
private def ali_dup_d64da09575a7131a_c2 : String := "                               e) negarem-se a apresentar a licença para publicidade à fiscalização. quando solicitado.\n\n"
private def ali_dup_d64da09575a7131a_c3 : String := "                               11- multa de 40 (quarenta) Unidades Fiscais de Foz do Iguaçu - UrFls. aos que:\n\n"
private def ali_dup_d64da09575a7131a_c4 : String := "                               a) explorarem ou utilizarem meio de publicidade. sem prévia licença do Município ou em\n                      desacordo com a licença emitida;\n\n"
private def ali_dup_d64da09575a7131a_c5 : String := "                               b) desacatarem ou ameaçarem de qualquer forma a autoridade fiscal municipal:\n\n"
private def ali_dup_d64da09575a7131a_c6 : String := "                                e) negarem-se a prestar informações ou. por qualquer outro modo. tentarem embaraçar. iludir."
def ali_dup_d64da09575a7131a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2016-09-19;260", sourceId := 2268, snapshot := "txt/2268.txt", sha256 := "ca2352e5a2346a20b1a6e09d6c23cd66368933da55a1013af2ba565c6d44928b", trechoExato := "", inicio := 45528, fim := 46388, linhaInicio := 773, linhaFim := 786, ponteiroJson := "", trechoPartes := [ali_dup_d64da09575a7131a_c0, ali_dup_d64da09575a7131a_c1, ali_dup_d64da09575a7131a_c2, ali_dup_d64da09575a7131a_c3, ali_dup_d64da09575a7131a_c4, ali_dup_d64da09575a7131a_c5, ali_dup_d64da09575a7131a_c6] }
private def ali_dup_d64da09575a7131a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 99, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d64da09575a7131a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_d64da09575a7131a_c0 = some (ali_dup_d64da09575a7131a_s0, [(.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d64da09575a7131a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 221, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d64da09575a7131a_p1 : BrLaw.Evidencia.escanearParte ali_dup_d64da09575a7131a_s0 ali_dup_d64da09575a7131a_c1 = some (ali_dup_d64da09575a7131a_s1, [(.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d64da09575a7131a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 342, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d64da09575a7131a_p2 : BrLaw.Evidencia.escanearParte ali_dup_d64da09575a7131a_s1 ali_dup_d64da09575a7131a_c2 = some (ali_dup_d64da09575a7131a_s2, [(.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d64da09575a7131a_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 453, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d64da09575a7131a_p3 : BrLaw.Evidencia.escanearParte ali_dup_d64da09575a7131a_s2 ali_dup_d64da09575a7131a_c3 = some (ali_dup_d64da09575a7131a_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d64da09575a7131a_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 627, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d64da09575a7131a_p4 : BrLaw.Evidencia.escanearParte ali_dup_d64da09575a7131a_s3 ali_dup_d64da09575a7131a_c4 = some (ali_dup_d64da09575a7131a_s4, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d64da09575a7131a_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 736, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d64da09575a7131a_p5 : BrLaw.Evidencia.escanearParte ali_dup_d64da09575a7131a_s4 ali_dup_d64da09575a7131a_c5 = some (ali_dup_d64da09575a7131a_s5, [(.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d64da09575a7131a_f6 : List Char := [Char.ofNat 46, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 117, Char.ofNat 108, Char.ofNat 105, Char.ofNat 32, Char.ofNat 46, Char.ofNat 114, Char.ofNat 97, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 98, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 46, Char.ofNat 111, Char.ofNat 100, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 46, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 45, Char.ofNat 109, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def ali_dup_d64da09575a7131a_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_d64da09575a7131a_f6 :: ali_dup_d64da09575a7131a_s5.curFragsRev, charCount := 860, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d64da09575a7131a_p6 : BrLaw.Evidencia.escanearParte ali_dup_d64da09575a7131a_s5 ali_dup_d64da09575a7131a_c6 = some (ali_dup_d64da09575a7131a_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_d64da09575a7131a_s5) (p := ali_dup_d64da09575a7131a_c6) (frag := ali_dup_d64da09575a7131a_f6) (n := 124) (by decide +kernel) rfl (by decide)
private theorem ali_dup_d64da09575a7131a_fim : BrLaw.Evidencia.finalizarScan ali_dup_d64da09575a7131a_s6 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_d64da09575a7131a : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_d64da09575a7131a_evidencia .alinea [100, 200, 500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d64da09575a7131a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d64da09575a7131a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d64da09575a7131a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d64da09575a7131a_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d64da09575a7131a_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d64da09575a7131a_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d64da09575a7131a_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_d64da09575a7131a_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_d64da09575a7131a_fim (by decide +kernel)

end BrLaw.Achados.Foz
