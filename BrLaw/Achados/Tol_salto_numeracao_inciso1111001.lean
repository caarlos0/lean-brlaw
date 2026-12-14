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

-- LO 73/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 24, parágrafo único: I seguido de IV
private def salto_inc_3a55c9fbc53105ac_c0 : String := "I — redução das horas-extras realizadas pelos servidores municipais;\n\nH — redução em, pelo menos, vinte por cento das despesas com cargos em\n"
private def salto_inc_3a55c9fbc53105ac_c1 : String := "comissão e funções de confiança, seja pela extinção de cargos e funções ou pela redução de\nvalores a eles atribuídos;\n\nHI — exoneração dos servidores não-estáveis;\n\n"
private def salto_inc_3a55c9fbc53105ac_c2 : String := "IV — exoneração de servidor estável, desde que ato normativo especifique a"
def salto_inc_3a55c9fbc53105ac_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2019-09-12;73", sourceId := 1473, snapshot := "txt/1473.txt", sha256 := "9daddf8ecc64c9831e1a40ca158031263abcecb9b2048a5f01afda555a7c09cb", trechoExato := "", inicio := 22604, fim := 22984, linhaInicio := 501, linhaFim := 509, ponteiroJson := "", trechoPartes := [salto_inc_3a55c9fbc53105ac_c0, salto_inc_3a55c9fbc53105ac_c1, salto_inc_3a55c9fbc53105ac_c2] }
private def salto_inc_3a55c9fbc53105ac_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 141, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3a55c9fbc53105ac_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_3a55c9fbc53105ac_c0 = some (salto_inc_3a55c9fbc53105ac_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3a55c9fbc53105ac_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3a55c9fbc53105ac_p1 : BrLaw.Evidencia.escanearParte salto_inc_3a55c9fbc53105ac_s0 salto_inc_3a55c9fbc53105ac_c1 = some (salto_inc_3a55c9fbc53105ac_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3a55c9fbc53105ac_f2 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 225, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 110, Char.ofNat 111, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_3a55c9fbc53105ac_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_3a55c9fbc53105ac_f2 :: salto_inc_3a55c9fbc53105ac_s1.curFragsRev, charCount := 380, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3a55c9fbc53105ac_p2 : BrLaw.Evidencia.escanearParte salto_inc_3a55c9fbc53105ac_s1 salto_inc_3a55c9fbc53105ac_c2 = some (salto_inc_3a55c9fbc53105ac_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_3a55c9fbc53105ac_s1) (p := salto_inc_3a55c9fbc53105ac_c2) (frag := salto_inc_3a55c9fbc53105ac_f2) (n := 74) (by decide +kernel) rfl (by decide)
private theorem salto_inc_3a55c9fbc53105ac_fim : BrLaw.Evidencia.finalizarScan salto_inc_3a55c9fbc53105ac_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_3a55c9fbc53105ac : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3a55c9fbc53105ac_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3a55c9fbc53105ac_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3a55c9fbc53105ac_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3a55c9fbc53105ac_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_3a55c9fbc53105ac_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_3a55c9fbc53105ac_fim (by decide +kernel)

end BrLaw.Achados.Tol
