import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 151/2025 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso XXXIV: a), b)
private def ali_dup_7f288b10194c8e51_c0 : String := "a)      Cleonice Reinehr – Titular\nb)      Daiane Formentão Paludo – Suplente\n\x0c     XXXV - Associação Comercial e Industrial de Iporã do Oeste (ACIIO)\n\n"
private def ali_dup_7f288b10194c8e51_c1 : String := "     a)       Alessandra Kerber Kaiser – Titular\n     b)       Ângela Zilles Trevisan – Suplente"
def ali_dup_7f288b10194c8e51_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-10-14;151", sourceId := 7663501, snapshot := "txt/7663501.txt", sha256 := "ee529906a86dcbe8c0d39d2d2cb76bd985cb948c7a6edc25d6f0d0244295e46d", trechoExato := "", inicio := 5039, fim := 5287, linhaInicio := 191, linhaFim := 196, ponteiroJson := "", trechoPartes := [ali_dup_7f288b10194c8e51_c0, ali_dup_7f288b10194c8e51_c1] }
private def ali_dup_7f288b10194c8e51_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 152, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7f288b10194c8e51_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_7f288b10194c8e51_c0 = some (ali_dup_7f288b10194c8e51_s0, [(.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_7f288b10194c8e51_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 83, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 110, Char.ofNat 97, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 84, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 108, Char.ofNat 108, Char.ofNat 105, Char.ofNat 90, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 103, Char.ofNat 110, Char.ofNat 194, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 248, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7f288b10194c8e51_p1 : BrLaw.Evidencia.escanearParte ali_dup_7f288b10194c8e51_s0 ali_dup_7f288b10194c8e51_c1 = some (ali_dup_7f288b10194c8e51_s1, [(.cabecalho .alinea 100 false, false)]) := by decide +kernel
private theorem ali_dup_7f288b10194c8e51_fim : BrLaw.Evidencia.finalizarScan ali_dup_7f288b10194c8e51_s1 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_7f288b10194c8e51 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_7f288b10194c8e51_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7f288b10194c8e51_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7f288b10194c8e51_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_7f288b10194c8e51_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_7f288b10194c8e51_fim (by decide +kernel)

end BrLaw.Achados.Ido
