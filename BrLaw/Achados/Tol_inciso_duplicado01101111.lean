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

-- LC 20/2016 | verificada_no_kernel | Inciso duplicado em Art. 19: VII
private def inc_dup_e5c408d17c611fd2_c0 : String := "VII — incentivo ao desenvolvimento turístico de eventos, de negócios e\neducacional, aumentando a oferta de bens e serviços turísticos essenciais;\n\n"
private def inc_dup_e5c408d17c611fd2_c1 : String := "VII — otimização do aproveitamento econômico do potencial turístico"
def inc_dup_e5c408d17c611fd2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 15269, fim := 15483, linhaInicio := 380, linhaFim := 383, ponteiroJson := "", trechoPartes := [inc_dup_e5c408d17c611fd2_c0, inc_dup_e5c408d17c611fd2_c1] }
private def inc_dup_e5c408d17c611fd2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 147, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e5c408d17c611fd2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_e5c408d17c611fd2_c0 = some (inc_dup_e5c408d17c611fd2_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e5c408d17c611fd2_f1 : List Char := [Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 237, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 109, Char.ofNat 244, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 109, Char.ofNat 105, Char.ofNat 116, Char.ofNat 111, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_e5c408d17c611fd2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_e5c408d17c611fd2_f1 :: inc_dup_e5c408d17c611fd2_s0.curFragsRev, charCount := 214, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e5c408d17c611fd2_p1 : BrLaw.Evidencia.escanearParte inc_dup_e5c408d17c611fd2_s0 inc_dup_e5c408d17c611fd2_c1 = some (inc_dup_e5c408d17c611fd2_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_e5c408d17c611fd2_s0) (p := inc_dup_e5c408d17c611fd2_c1) (frag := inc_dup_e5c408d17c611fd2_f1) (n := 67) (by decide +kernel) rfl (by decide)
private theorem inc_dup_e5c408d17c611fd2_fim : BrLaw.Evidencia.finalizarScan inc_dup_e5c408d17c611fd2_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_e5c408d17c611fd2 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e5c408d17c611fd2_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e5c408d17c611fd2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e5c408d17c611fd2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_e5c408d17c611fd2_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_e5c408d17c611fd2_fim (by decide +kernel)

end BrLaw.Achados.Tol
