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

-- LC 107/2006 | verificada_no_kernel | Alínea duplicada em Art. 9, inciso I: c)
def ali_dup_2545d2172576ce0f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2006-04-19;107", sourceId := 1825, snapshot := "txt/1825.txt", sha256 := "bde9dfe5f7aef4c3533111e8b0f10618c7e0abe57d28c0ffc3b1394b30f5d0f0", trechoExato := "c) aposentadoria voluntária por idade e tempo de contribuição;\n\n       d) aposentadoria voluntária por implemento de idade;\n\n       c) auxílio-doença;", inicio := 9610, fim := 9760, linhaInicio := 178, linhaFim := 182, ponteiroJson := "" }
theorem ali_dup_2545d2172576ce0f : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_2545d2172576ce0f_evidencia .alinea [300] := by decide +kernel

-- LC 285/2018 | verificada_no_kernel | Alínea duplicada em Art. 31, inciso I: c)
private def ali_dup_3a43a6f7c8fdd470_c0 : String := "c) identificação dos imóveis confrontantes, no entorno da área;\n\n       d) localização dos cursos d'água e nascentes existentes;\n\n"
private def ali_dup_3a43a6f7c8fdd470_c1 : String := "       c) localização de bosques e árvores de grande porte existentes; e"
def ali_dup_3a43a6f7c8fdd470_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2018-05-03;285", sourceId := 220, snapshot := "txt/220.txt", sha256 := "48f8d6a3da1cfd2fe3734b815a5b6aa3e062f883efbd3f53645d2aa8daaa0f30", trechoExato := "", inicio := 47702, fim := 47904, linhaInicio := 919, linhaFim := 923, ponteiroJson := "", trechoPartes := [ali_dup_3a43a6f7c8fdd470_c0, ali_dup_3a43a6f7c8fdd470_c1] }
private def ali_dup_3a43a6f7c8fdd470_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 130, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_3a43a6f7c8fdd470_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_3a43a6f7c8fdd470_c0 = some (ali_dup_3a43a6f7c8fdd470_s0, [(.cabecalho .alinea 300 false, false), (.texto, false), (.cabecalho .alinea 400 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_3a43a6f7c8fdd470_f1 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 59, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 118, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 115, Char.ofNat 111, Char.ofNat 98, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 41, Char.ofNat 99, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def ali_dup_3a43a6f7c8fdd470_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_3a43a6f7c8fdd470_f1 :: ali_dup_3a43a6f7c8fdd470_s0.curFragsRev, charCount := 202, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_3a43a6f7c8fdd470_p1 : BrLaw.Evidencia.escanearParte ali_dup_3a43a6f7c8fdd470_s0 ali_dup_3a43a6f7c8fdd470_c1 = some (ali_dup_3a43a6f7c8fdd470_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_3a43a6f7c8fdd470_s0) (p := ali_dup_3a43a6f7c8fdd470_c1) (frag := ali_dup_3a43a6f7c8fdd470_f1) (n := 72) (by decide +kernel) rfl (by decide)
private theorem ali_dup_3a43a6f7c8fdd470_fim : BrLaw.Evidencia.finalizarScan ali_dup_3a43a6f7c8fdd470_s1 = some (.cabecalho .alinea 300 false, false) := by decide +kernel
theorem ali_dup_3a43a6f7c8fdd470 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_3a43a6f7c8fdd470_evidencia .alinea [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_3a43a6f7c8fdd470_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_3a43a6f7c8fdd470_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_3a43a6f7c8fdd470_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_3a43a6f7c8fdd470_fim (by decide +kernel)

-- LO 4789/2019 | verificada_no_kernel | Alínea duplicada em Art. 7, inciso II: a), b)
private def ali_dup_f9a574103bb52657_c0 : String := "a) pela percepção exclusiva da remuneração do cargo em comissão;\n\nb) pela remuneração do cargo efetivo no ente de origem, acrescido do valor equivalente a\n"
private def ali_dup_f9a574103bb52657_c1 : String := "até 60% (sessenta por cento) a título de Encargos de Confiança, tendo como base de cálculo a\n"
private def ali_dup_f9a574103bb52657_c2 : String := "referência de vencimento nº 100, da Tabela “A”, constante do quadro Financeiro de Referências.\n\nHI - se designado para exercer funções de assessoramento técnico ou coordenações de\n"
private def ali_dup_f9a574103bb52657_c3 : String := "trabalhos específicos:\n\na) pela remuneração do cargo efetivo no ente de origem; ou\n\nb) pela remuneração do cargo efetivo no ente de origem acrescido de gratificação,"
def ali_dup_f9a574103bb52657_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-10-15;4789", sourceId := 455, snapshot := "txt/455.txt", sha256 := "9168f59c6145b3e898303bb25246ff4aab73c2f0b5b47064b7250be8b6696324", trechoExato := "", inicio := 8810, fim := 9403, linhaInicio := 196, linhaFim := 207, ponteiroJson := "", trechoPartes := [ali_dup_f9a574103bb52657_c0, ali_dup_f9a574103bb52657_c1, ali_dup_f9a574103bb52657_c2, ali_dup_f9a574103bb52657_c3] }
private def ali_dup_f9a574103bb52657_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_f9a574103bb52657_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_f9a574103bb52657_c0 = some (ali_dup_f9a574103bb52657_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def ali_dup_f9a574103bb52657_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 248, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_f9a574103bb52657_p1 : BrLaw.Evidencia.escanearParte ali_dup_f9a574103bb52657_s0 ali_dup_f9a574103bb52657_c1 = some (ali_dup_f9a574103bb52657_s1, [(.texto, false)]) := by decide +kernel
private def ali_dup_f9a574103bb52657_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 428, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_f9a574103bb52657_p2 : BrLaw.Evidencia.escanearParte ali_dup_f9a574103bb52657_s1 ali_dup_f9a574103bb52657_c2 = some (ali_dup_f9a574103bb52657_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_f9a574103bb52657_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 103, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]], charCount := 593, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_f9a574103bb52657_p3 : BrLaw.Evidencia.escanearParte ali_dup_f9a574103bb52657_s2 ali_dup_f9a574103bb52657_c3 = some (ali_dup_f9a574103bb52657_s3, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_f9a574103bb52657_fim : BrLaw.Evidencia.finalizarScan ali_dup_f9a574103bb52657_s3 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_f9a574103bb52657 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_f9a574103bb52657_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_f9a574103bb52657_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_f9a574103bb52657_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_f9a574103bb52657_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_f9a574103bb52657_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_f9a574103bb52657_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_f9a574103bb52657_fim (by decide +kernel)

end BrLaw.Achados.Foz
