import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 1761/2008 | verificada_no_kernel | Inciso duplicado em Art. 30: I, II, III, IV, V, VI, VII, VIII, IX
private def inc_dup_7dad00201fa2f816_c0 : String := "I – participação na elaboração e execução de projetos e/ou planejamento na área pedagógica da escola;\nII – responsabilidade com o patrimônio público;\n"
private def inc_dup_7dad00201fa2f816_c1 : String := "III – gestão de classe com a participação dos alunos mantendo disciplina e responsabilidade;\nIV – domínio dos conteúdos aplicados em sala de aula;\n"
private def inc_dup_7dad00201fa2f816_c2 : String := "V – interesse e cooperação nas atividades de articulação da escola com a comunidade;\nVI – relacionamento humano no trabalho;\n"
private def inc_dup_7dad00201fa2f816_c3 : String := "VII – iniciativa e criatividade nas atividades curriculares que inovam o trabalho docente;\nVIII – autodesenvolvimento nas disciplinas pedagógicas;\nIX – qualidade do trabalho.\n"
private def inc_dup_7dad00201fa2f816_c4 : String := "b) PROFESSOR EXERCENDO A FUNÇÃO DE COORDENAÇÃO PEDAGÓGICA E/OU ORIENTAÇÃO EDUCACIONAL:\n"
private def inc_dup_7dad00201fa2f816_c5 : String := "I - coordenação, participação, elaboração e orientação para a execução do Projeto Político Pedagógico - PPP da Escola;\nII - responsabilidade com o patrimônio público;\n"
private def inc_dup_7dad00201fa2f816_c6 : String := "III - gestão pedagógica com a participação do corpo docente na disciplina e responsabilidade;\n"
private def inc_dup_7dad00201fa2f816_c7 : String := "IV - domínio e Aplicabilidade da Proposta adotada pela Rede Municipal de Ensino, bem como do PPP da Unidade Escolar;\n"
private def inc_dup_7dad00201fa2f816_c8 : String := "V - interesse e cooperação nas atividades de articulação da escola com a comunidade escolar;\nVI - relacionamento humano no trabalho;\n"
private def inc_dup_7dad00201fa2f816_c9 : String := "VII - iniciativa e criatividade nas atividades administrativas e pedagógicas que inovam o trabalho na Unidade Escolar;\nVIII - auto desenvolvimento, conhecimento teórico prático;\n"
private def inc_dup_7dad00201fa2f816_c10 : String := "IX - qualidade do trabalho.\nc) PROFESSOR EXERCENDO A FUNÇÃO DE DIREÇÃO ESCOLAR:\n"
private def inc_dup_7dad00201fa2f816_c11 : String := "I - participação no redimensionamento do PPP, elaboração de metas, projetos e sua execução na área Administrativa/Pedagógica da unidade escolar;\n"
private def inc_dup_7dad00201fa2f816_c12 : String := "II - responsabilidade com o patrimônio público;\nIII - gestão colegiada envolvendo a comunidade escolar;\n"
private def inc_dup_7dad00201fa2f816_c13 : String := "IV - domínio e Aplicabilidade da Proposta de Gestão adotada pela Rede Municipal de Ensino;\nV - interesse e cooperação nas atividades de articulação da escola com a comunidade escolar;\n"
private def inc_dup_7dad00201fa2f816_c14 : String := "VI - relacionamento humano no trabalho;\nVII - iniciativa e criatividade nas atividades administrativas e pedagógicas que inovam o trabalho na Unidade Escolar;\n"
private def inc_dup_7dad00201fa2f816_c15 : String := "VIII - autodesenvolvimento, conhecimento administrativo/pedagógico;\nIX - qualidade do trabalho."
def inc_dup_7dad00201fa2f816_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2008-04-02;1761", sourceId := 664, snapshot := "txt/664.txt", sha256 := "67b14d769c0c97a553f5562c8a0ac378b2ba05045f2cf86e7e7832bf04e8a2f8", trechoExato := "", inicio := 34071, fim := 36211, linhaInicio := 197, linhaFim := 225, ponteiroJson := "", trechoPartes := [inc_dup_7dad00201fa2f816_c0, inc_dup_7dad00201fa2f816_c1, inc_dup_7dad00201fa2f816_c2, inc_dup_7dad00201fa2f816_c3, inc_dup_7dad00201fa2f816_c4, inc_dup_7dad00201fa2f816_c5, inc_dup_7dad00201fa2f816_c6, inc_dup_7dad00201fa2f816_c7, inc_dup_7dad00201fa2f816_c8, inc_dup_7dad00201fa2f816_c9, inc_dup_7dad00201fa2f816_c10, inc_dup_7dad00201fa2f816_c11, inc_dup_7dad00201fa2f816_c12, inc_dup_7dad00201fa2f816_c13, inc_dup_7dad00201fa2f816_c14, inc_dup_7dad00201fa2f816_c15] }
private def inc_dup_7dad00201fa2f816_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 150, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_7dad00201fa2f816_c0 = some (inc_dup_7dad00201fa2f816_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 297, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p1 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s0 inc_dup_7dad00201fa2f816_c1 = some (inc_dup_7dad00201fa2f816_s1, [(.cabecalho .inciso 300 false, false), (.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 422, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p2 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s1 inc_dup_7dad00201fa2f816_c2 = some (inc_dup_7dad00201fa2f816_s2, [(.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 597, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p3 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s2 inc_dup_7dad00201fa2f816_c3 = some (inc_dup_7dad00201fa2f816_s3, [(.cabecalho .inciso 700 false, false), (.cabecalho .inciso 800 false, false), (.cabecalho .inciso 900 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 684, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p4 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s3 inc_dup_7dad00201fa2f816_c4 = some (inc_dup_7dad00201fa2f816_s4, [(.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 851, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p5 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s4 inc_dup_7dad00201fa2f816_c5 = some (inc_dup_7dad00201fa2f816_s5, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 945, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p6 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s5 inc_dup_7dad00201fa2f816_c6 = some (inc_dup_7dad00201fa2f816_s6, [(.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1062, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p7 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s6 inc_dup_7dad00201fa2f816_c7 = some (inc_dup_7dad00201fa2f816_s7, [(.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1195, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p8 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s7 inc_dup_7dad00201fa2f816_c8 = some (inc_dup_7dad00201fa2f816_s8, [(.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1373, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p9 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s8 inc_dup_7dad00201fa2f816_c9 = some (inc_dup_7dad00201fa2f816_s9, [(.cabecalho .inciso 700 false, false), (.cabecalho .inciso 800 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1453, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p10 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s9 inc_dup_7dad00201fa2f816_c10 = some (inc_dup_7dad00201fa2f816_s10, [(.cabecalho .inciso 900 false, false), (.cabecalho .alinea 300 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1598, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p11 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s10 inc_dup_7dad00201fa2f816_c11 = some (inc_dup_7dad00201fa2f816_s11, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1702, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p12 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s11 inc_dup_7dad00201fa2f816_c12 = some (inc_dup_7dad00201fa2f816_s12, [(.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s13 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1886, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p13 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s12 inc_dup_7dad00201fa2f816_c13 = some (inc_dup_7dad00201fa2f816_s13, [(.cabecalho .inciso 400 false, false), (.cabecalho .inciso 500 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s14 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2045, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p14 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s13 inc_dup_7dad00201fa2f816_c14 = some (inc_dup_7dad00201fa2f816_s14, [(.cabecalho .inciso 600 false, false), (.cabecalho .inciso 700 false, false)]) := by decide +kernel
private def inc_dup_7dad00201fa2f816_s15 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 104, Char.ofNat 108, Char.ofNat 97, Char.ofNat 98, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73]], charCount := 2140, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7dad00201fa2f816_p15 : BrLaw.Evidencia.escanearParte inc_dup_7dad00201fa2f816_s14 inc_dup_7dad00201fa2f816_c15 = some (inc_dup_7dad00201fa2f816_s15, [(.cabecalho .inciso 800 false, false)]) := by decide +kernel
private theorem inc_dup_7dad00201fa2f816_fim : BrLaw.Evidencia.finalizarScan inc_dup_7dad00201fa2f816_s15 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem inc_dup_7dad00201fa2f816 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_7dad00201fa2f816_evidencia .inciso [100, 200, 300, 400, 500, 600, 700, 800, 900] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p12 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p13 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p14 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7dad00201fa2f816_p15 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_7dad00201fa2f816_s15)))))))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_7dad00201fa2f816_fim (by decide +kernel)

end BrLaw.Achados.Sth
