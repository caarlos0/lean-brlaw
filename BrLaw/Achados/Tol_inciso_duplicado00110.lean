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

-- LC 20/2016 | verificada_no_kernel | Inciso duplicado em Art. 86, parágrafo único: I
private def inc_dup_2ea73919058be74e_c0 : String := "I — execução de obras por empresas da iniciativa privada, de forma\nremunerada, dentre outras, pela concessão para exploração econômica do serviço\nimplantado;\n\n"
private def inc_dup_2ea73919058be74e_c1 : String := "I — solução habitacional dentro de sua área de abrangência, no caso da"
def inc_dup_2ea73919058be74e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 68478, fim := 68707, linhaInicio := 1758, linhaFim := 1762, ponteiroJson := "", trechoPartes := [inc_dup_2ea73919058be74e_c0, inc_dup_2ea73919058be74e_c1] }
private def inc_dup_2ea73919058be74e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2ea73919058be74e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_2ea73919058be74e_c0 = some (inc_dup_2ea73919058be74e_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2ea73919058be74e_f1 : List Char := [Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 103, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 98, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 108, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_2ea73919058be74e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_2ea73919058be74e_f1 :: inc_dup_2ea73919058be74e_s0.curFragsRev, charCount := 229, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2ea73919058be74e_p1 : BrLaw.Evidencia.escanearParte inc_dup_2ea73919058be74e_s0 inc_dup_2ea73919058be74e_c1 = some (inc_dup_2ea73919058be74e_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_2ea73919058be74e_s0) (p := inc_dup_2ea73919058be74e_c1) (frag := inc_dup_2ea73919058be74e_f1) (n := 70) (by decide +kernel) rfl (by decide)
private theorem inc_dup_2ea73919058be74e_fim : BrLaw.Evidencia.finalizarScan inc_dup_2ea73919058be74e_s1 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_2ea73919058be74e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2ea73919058be74e_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2ea73919058be74e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2ea73919058be74e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_2ea73919058be74e_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_2ea73919058be74e_fim (by decide +kernel)

-- LO 2697/2023 | verificada_no_kernel | Inciso duplicado em Art. 9: XII, XVII
private def inc_dup_a6250665f5cd8f31_c0 : String := "XII - auxiliar na elaboração das informações que devam ser prestadas\nem mandado de segurança pelo Prefeito, Secretários e outras autoridades municipais;\n\n"
private def inc_dup_a6250665f5cd8f31_c1 : String := "XII - propor ao Prefeito, por intermédio do Procurador-Geral do\nMunicípio, projetos e alterações de atos legislativos, revogação ou declaração de\nnulidade de atos administrativos;\n\n"
private def inc_dup_a6250665f5cd8f31_c2 : String := "XIV - requisitar a qualquer Secretaria Municipal ou entidade da\nAdministração Indireta, certidões, cópias, exames, diligências, perícias, informações\n"
private def inc_dup_a6250665f5cd8f31_c3 : String := "e esclarecimentos necessários ao cumprimento de suas finalidades;\n\nXV - zelar pela observância das leis e atos emanados dos poderes\npúblicos;\n\n"
private def inc_dup_a6250665f5cd8f31_c4 : String := "XVI - auxiliar nas informações a serem prestadas pelo Prefeito nas ações\nde controle concentrado de constitucionalidade e nas relativas a medidas\n"
private def inc_dup_a6250665f5cd8f31_c5 : String := "impugnadoras de ato ou omissão municipal;\n\nXVII - exercer o controle documental dos processos e procedimentos sob\nsua responsabilidade;\n\n"
private def inc_dup_a6250665f5cd8f31_c6 : String := "XVII - atuar perante o Tribunal de Contas do Estado, na defesa dos"
def inc_dup_a6250665f5cd8f31_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-11-27;2697", sourceId := 2610, snapshot := "txt/2610.txt", sha256 := "1250938d2a74e5e1a541231c0d4fd0034b94c6a4db491cf150a12e239c2346d6", trechoExato := "", inicio := 14636, fim := 15613, linhaInicio := 369, linhaFim := 390, ponteiroJson := "", trechoPartes := [inc_dup_a6250665f5cd8f31_c0, inc_dup_a6250665f5cd8f31_c1, inc_dup_a6250665f5cd8f31_c2, inc_dup_a6250665f5cd8f31_c3, inc_dup_a6250665f5cd8f31_c4, inc_dup_a6250665f5cd8f31_c5, inc_dup_a6250665f5cd8f31_c6] }
private def inc_dup_a6250665f5cd8f31_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a6250665f5cd8f31_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_a6250665f5cd8f31_c0 = some (inc_dup_a6250665f5cd8f31_s0, [(.cabecalho .inciso 1200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a6250665f5cd8f31_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 335, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a6250665f5cd8f31_p1 : BrLaw.Evidencia.escanearParte inc_dup_a6250665f5cd8f31_s0 inc_dup_a6250665f5cd8f31_c1 = some (inc_dup_a6250665f5cd8f31_s1, [(.cabecalho .inciso 1200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a6250665f5cd8f31_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 485, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a6250665f5cd8f31_p2 : BrLaw.Evidencia.escanearParte inc_dup_a6250665f5cd8f31_s1 inc_dup_a6250665f5cd8f31_c2 = some (inc_dup_a6250665f5cd8f31_s2, [(.cabecalho .inciso 1400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a6250665f5cd8f31_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 628, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a6250665f5cd8f31_p3 : BrLaw.Evidencia.escanearParte inc_dup_a6250665f5cd8f31_s2 inc_dup_a6250665f5cd8f31_c3 = some (inc_dup_a6250665f5cd8f31_s3, [(.texto, false), (.texto, false), (.cabecalho .inciso 1500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a6250665f5cd8f31_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 774, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a6250665f5cd8f31_p4 : BrLaw.Evidencia.escanearParte inc_dup_a6250665f5cd8f31_s3 inc_dup_a6250665f5cd8f31_c4 = some (inc_dup_a6250665f5cd8f31_s4, [(.cabecalho .inciso 1600 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a6250665f5cd8f31_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 911, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a6250665f5cd8f31_p5 : BrLaw.Evidencia.escanearParte inc_dup_a6250665f5cd8f31_s4 inc_dup_a6250665f5cd8f31_c5 = some (inc_dup_a6250665f5cd8f31_s5, [(.texto, false), (.texto, false), (.cabecalho .inciso 1700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a6250665f5cd8f31_f6 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 117, Char.ofNat 98, Char.ofNat 105, Char.ofNat 114, Char.ofNat 84, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86, Char.ofNat 88]
private def inc_dup_a6250665f5cd8f31_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_a6250665f5cd8f31_f6 :: inc_dup_a6250665f5cd8f31_s5.curFragsRev, charCount := 977, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a6250665f5cd8f31_p6 : BrLaw.Evidencia.escanearParte inc_dup_a6250665f5cd8f31_s5 inc_dup_a6250665f5cd8f31_c6 = some (inc_dup_a6250665f5cd8f31_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_a6250665f5cd8f31_s5) (p := inc_dup_a6250665f5cd8f31_c6) (frag := inc_dup_a6250665f5cd8f31_f6) (n := 66) (by decide +kernel) rfl (by decide)
private theorem inc_dup_a6250665f5cd8f31_fim : BrLaw.Evidencia.finalizarScan inc_dup_a6250665f5cd8f31_s6 = some (.cabecalho .inciso 1700 false, false) := by decide +kernel
theorem inc_dup_a6250665f5cd8f31 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a6250665f5cd8f31_evidencia .inciso [1200, 1700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a6250665f5cd8f31_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a6250665f5cd8f31_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a6250665f5cd8f31_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a6250665f5cd8f31_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a6250665f5cd8f31_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a6250665f5cd8f31_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a6250665f5cd8f31_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_a6250665f5cd8f31_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_a6250665f5cd8f31_fim (by decide +kernel)

end BrLaw.Achados.Tol
