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

-- LO 2985/2022 | verificada_no_kernel | Inciso duplicado em Art. 4: VII
private def inc_dup_0d7ad4fcc30f3847_c0 : String := "VII - Proporcionar o acompanhamento médico coletivo e individual,\nbem como avaliações técnicas da saúde dos participantes;\n\n"
private def inc_dup_0d7ad4fcc30f3847_c1 : String := "VII - Oportunizar atividades educacionais de prevenção e tratamento"
def inc_dup_0d7ad4fcc30f3847_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-07-20;2985", sourceId := 2003, snapshot := "txt/2003.txt", sha256 := "36184013e1dae9ef834f99aac4a6bc88fab669b84d0b4813df5c583a3daa717b", trechoExato := "", inicio := 2954, fim := 3145, linhaInicio := 74, linhaFim := 77, ponteiroJson := "", trechoPartes := [inc_dup_0d7ad4fcc30f3847_c0, inc_dup_0d7ad4fcc30f3847_c1] }
private def inc_dup_0d7ad4fcc30f3847_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 124, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_0d7ad4fcc30f3847_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_0d7ad4fcc30f3847_c0 = some (inc_dup_0d7ad4fcc30f3847_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_0d7ad4fcc30f3847_f1 : List Char := [Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 99, Char.ofNat 117, Char.ofNat 100, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_0d7ad4fcc30f3847_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_0d7ad4fcc30f3847_f1 :: inc_dup_0d7ad4fcc30f3847_s0.curFragsRev, charCount := 191, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_0d7ad4fcc30f3847_p1 : BrLaw.Evidencia.escanearParte inc_dup_0d7ad4fcc30f3847_s0 inc_dup_0d7ad4fcc30f3847_c1 = some (inc_dup_0d7ad4fcc30f3847_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_0d7ad4fcc30f3847_s0) (p := inc_dup_0d7ad4fcc30f3847_c1) (frag := inc_dup_0d7ad4fcc30f3847_f1) (n := 67) (by decide +kernel) rfl (by decide)
private theorem inc_dup_0d7ad4fcc30f3847_fim : BrLaw.Evidencia.finalizarScan inc_dup_0d7ad4fcc30f3847_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_0d7ad4fcc30f3847 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_0d7ad4fcc30f3847_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_0d7ad4fcc30f3847_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_0d7ad4fcc30f3847_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_0d7ad4fcc30f3847_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_0d7ad4fcc30f3847_fim (by decide +kernel)

-- LO 3029/2022 | verificada_no_kernel | Inciso duplicado em Art. 2: VI
private def inc_dup_8e380f390428cdb0_c0 : String := "VI — Conscientizar os produtores em geral acerca da importância da\npreservação ambiental, plantio de espécies que favoreçam substrato e recurso às abelhas,\n"
private def inc_dup_8e380f390428cdb0_c1 : String := "assim como, preservação das espécies nativas existentes;\n\nVII — Facilitar o acompanhamento técnico aos apicultores do município;\n\n"
private def inc_dup_8e380f390428cdb0_c2 : String := "VI — Facilitar a coleta, centrifugação e envase proporcionando a"
def inc_dup_8e380f390428cdb0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-10-25;3029", sourceId := 2050, snapshot := "txt/2050.txt", sha256 := "65fc97fd0828a2f69c93ff6218d00db80ae8717e6092f80f66ceaaf8ba166acc", trechoExato := "", inicio := 1686, fim := 2036, linhaInicio := 42, linhaFim := 48, ponteiroJson := "", trechoPartes := [inc_dup_8e380f390428cdb0_c0, inc_dup_8e380f390428cdb0_c1, inc_dup_8e380f390428cdb0_c2] }
private def inc_dup_8e380f390428cdb0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_8e380f390428cdb0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_8e380f390428cdb0_c0 = some (inc_dup_8e380f390428cdb0_s0, [(.cabecalho .inciso 600 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8e380f390428cdb0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 286, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8e380f390428cdb0_p1 : BrLaw.Evidencia.escanearParte inc_dup_8e380f390428cdb0_s0 inc_dup_8e380f390428cdb0_c1 = some (inc_dup_8e380f390428cdb0_s1, [(.texto, false), (.texto, false), (.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8e380f390428cdb0_f2 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 103, Char.ofNat 117, Char.ofNat 102, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 70, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_8e380f390428cdb0_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_8e380f390428cdb0_f2 :: inc_dup_8e380f390428cdb0_s1.curFragsRev, charCount := 350, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8e380f390428cdb0_p2 : BrLaw.Evidencia.escanearParte inc_dup_8e380f390428cdb0_s1 inc_dup_8e380f390428cdb0_c2 = some (inc_dup_8e380f390428cdb0_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_8e380f390428cdb0_s1) (p := inc_dup_8e380f390428cdb0_c2) (frag := inc_dup_8e380f390428cdb0_f2) (n := 64) (by decide +kernel) rfl (by decide)
private theorem inc_dup_8e380f390428cdb0_fim : BrLaw.Evidencia.finalizarScan inc_dup_8e380f390428cdb0_s2 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_8e380f390428cdb0 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8e380f390428cdb0_evidencia .inciso [600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8e380f390428cdb0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8e380f390428cdb0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8e380f390428cdb0_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_8e380f390428cdb0_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_8e380f390428cdb0_fim (by decide +kernel)

end BrLaw.Achados.Sth
