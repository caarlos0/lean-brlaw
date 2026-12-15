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

-- LC 154/2010 | verificada_no_kernel | Inciso duplicado em Art. 35: I
private def inc_dup_b41e54e2c701c467_c0 : String := "I - O deelive máximo tolerável para as ruas será de 10% (dez por cento);\n\n                                   11 - Deverá haver pelo menos uma rua principal, com largura mínima de 4m\n"
private def inc_dup_b41e54e2c701c467_c1 : String := "                                   (quatro metros), ladeada por calçadas de, no mínimo, I,SOm (um metro e cinqüenta\n                                   centímetros ).\n\n"
private def inc_dup_b41e54e2c701c467_c2 : String := "                              Ar!. 36. As numerações das sepulturas, quadras e ruas obedecerão as seguintes regras:\n\n"
private def inc_dup_b41e54e2c701c467_c3 : String := "                                   I - as sepulturas serão numeradas com algarismos arábicos, em relação à quadra em"
def inc_dup_b41e54e2c701c467_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2010-07-12;154", sourceId := 3711, snapshot := "txt/3711.txt", sha256 := "c8b9998f6ff947ff2fac654bc42a61283680db3cfce5733f31d19fde3da482f5", trechoExato := "", inicio := 26486, fim := 27068, linhaInicio := 507, linhaFim := 515, ponteiroJson := "", trechoPartes := [inc_dup_b41e54e2c701c467_c0, inc_dup_b41e54e2c701c467_c1, inc_dup_b41e54e2c701c467_c2, inc_dup_b41e54e2c701c467_c3] }
private def inc_dup_b41e54e2c701c467_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 182, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b41e54e2c701c467_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_b41e54e2c701c467_c0 = some (inc_dup_b41e54e2c701c467_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b41e54e2c701c467_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 349, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b41e54e2c701c467_p1 : BrLaw.Evidencia.escanearParte inc_dup_b41e54e2c701c467_s0 inc_dup_b41e54e2c701c467_c1 = some (inc_dup_b41e54e2c701c467_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b41e54e2c701c467_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 466, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b41e54e2c701c467_p2 : BrLaw.Evidencia.escanearParte inc_dup_b41e54e2c701c467_s1 inc_dup_b41e54e2c701c467_c2 = some (inc_dup_b41e54e2c701c467_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b41e54e2c701c467_f3 : List Char := [Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 98, Char.ofNat 225, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 109, Char.ofNat 115, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 103, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 109, Char.ofNat 117, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 108, Char.ofNat 117, Char.ofNat 112, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def inc_dup_b41e54e2c701c467_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_b41e54e2c701c467_f3 :: inc_dup_b41e54e2c701c467_s2.curFragsRev, charCount := 582, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b41e54e2c701c467_p3 : BrLaw.Evidencia.escanearParte inc_dup_b41e54e2c701c467_s2 inc_dup_b41e54e2c701c467_c3 = some (inc_dup_b41e54e2c701c467_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_b41e54e2c701c467_s2) (p := inc_dup_b41e54e2c701c467_c3) (frag := inc_dup_b41e54e2c701c467_f3) (n := 116) (by decide +kernel) rfl (by decide)
private theorem inc_dup_b41e54e2c701c467_fim : BrLaw.Evidencia.finalizarScan inc_dup_b41e54e2c701c467_s3 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_b41e54e2c701c467 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b41e54e2c701c467_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b41e54e2c701c467_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b41e54e2c701c467_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b41e54e2c701c467_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b41e54e2c701c467_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_b41e54e2c701c467_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_b41e54e2c701c467_fim (by decide +kernel)

end BrLaw.Achados.Foz
