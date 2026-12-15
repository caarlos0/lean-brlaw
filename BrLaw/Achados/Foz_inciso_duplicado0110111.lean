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

-- LC 223/2014 | verificada_no_kernel | Inciso duplicado em Art. 38: II
private def inc_dup_124453e80bb7441a_c0 : String := "II - comunicar por escrito aa FOZTRANS qualquer ocorrência ou infração cometida pelos\nPermissionários ou motoristas colaboradores;\n\n"
private def inc_dup_124453e80bb7441a_c1 : String := "II - encaminhar por escrito ao FOZTRANS reivindicações, visando ao bom desempenho"
def inc_dup_124453e80bb7441a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2014-09-01;223", sourceId := 1077, snapshot := "txt/1077.txt", sha256 := "acf47aa8b59b26c31e472d6faad7933d1ec0418c65a6caf6009e3a0339437d06", trechoExato := "", inicio := 27047, fim := 27260, linhaInicio := 644, linhaFim := 647, ponteiroJson := "", trechoPartes := [inc_dup_124453e80bb7441a_c0, inc_dup_124453e80bb7441a_c1] }
private def inc_dup_124453e80bb7441a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 132, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_124453e80bb7441a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_124453e80bb7441a_c0 = some (inc_dup_124453e80bb7441a_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_124453e80bb7441a_f1 : List Char := [Char.ofNat 111, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 98, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 83, Char.ofNat 78, Char.ofNat 65, Char.ofNat 82, Char.ofNat 84, Char.ofNat 90, Char.ofNat 79, Char.ofNat 70, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 97, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_124453e80bb7441a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_124453e80bb7441a_f1 :: inc_dup_124453e80bb7441a_s0.curFragsRev, charCount := 213, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_124453e80bb7441a_p1 : BrLaw.Evidencia.escanearParte inc_dup_124453e80bb7441a_s0 inc_dup_124453e80bb7441a_c1 = some (inc_dup_124453e80bb7441a_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_124453e80bb7441a_s0) (p := inc_dup_124453e80bb7441a_c1) (frag := inc_dup_124453e80bb7441a_f1) (n := 81) (by decide +kernel) rfl (by decide)
private theorem inc_dup_124453e80bb7441a_fim : BrLaw.Evidencia.finalizarScan inc_dup_124453e80bb7441a_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_124453e80bb7441a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_124453e80bb7441a_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_124453e80bb7441a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_124453e80bb7441a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_124453e80bb7441a_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_124453e80bb7441a_fim (by decide +kernel)

end BrLaw.Achados.Foz
