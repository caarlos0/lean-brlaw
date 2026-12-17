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

-- DEC 151/2025 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso XXIV: a), b)
private def ali_dup_3d1bf7cef572622e_c0 : String := "a)      Milton Luís Wolf – Titular\nb)      Bertilo Bourscheidt – Suplente\n\x0cXXV - Sindicato dos Servidores Públicos do Estado de Santa Catarina:\n\na)      Itamara Bagatini – Titular\n"
private def ali_dup_3d1bf7cef572622e_c1 : String := "b)      Augustinho José Petry – Suplente"
def ali_dup_3d1bf7cef572622e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-10-14;151", sourceId := 7663501, snapshot := "txt/7663501.txt", sha256 := "ee529906a86dcbe8c0d39d2d2cb76bd985cb948c7a6edc25d6f0d0244295e46d", trechoExato := "", inicio := 3717, fim := 3937, linhaInicio := 142, linhaFim := 147, ponteiroJson := "", trechoPartes := [ali_dup_3d1bf7cef572622e_c0, ali_dup_3d1bf7cef572622e_c1] }
private def ali_dup_3d1bf7cef572622e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 180, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_3d1bf7cef572622e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_3d1bf7cef572622e_c0 = some (ali_dup_3d1bf7cef572622e_s0, [(.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_3d1bf7cef572622e_f1 : List Char := [Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 83, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 121, Char.ofNat 114, Char.ofNat 116, Char.ofNat 101, Char.ofNat 80, Char.ofNat 32, Char.ofNat 233, Char.ofNat 115, Char.ofNat 111, Char.ofNat 74, Char.ofNat 32, Char.ofNat 111, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 117, Char.ofNat 103, Char.ofNat 117, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]
private def ali_dup_3d1bf7cef572622e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_3d1bf7cef572622e_f1 :: ali_dup_3d1bf7cef572622e_s0.curFragsRev, charCount := 220, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_3d1bf7cef572622e_p1 : BrLaw.Evidencia.escanearParte ali_dup_3d1bf7cef572622e_s0 ali_dup_3d1bf7cef572622e_c1 = some (ali_dup_3d1bf7cef572622e_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_3d1bf7cef572622e_s0) (p := ali_dup_3d1bf7cef572622e_c1) (frag := ali_dup_3d1bf7cef572622e_f1) (n := 40) (by decide +kernel) rfl (by decide)
private theorem ali_dup_3d1bf7cef572622e_fim : BrLaw.Evidencia.finalizarScan ali_dup_3d1bf7cef572622e_s1 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_3d1bf7cef572622e : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_3d1bf7cef572622e_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_3d1bf7cef572622e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_3d1bf7cef572622e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_3d1bf7cef572622e_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_3d1bf7cef572622e_fim (by decide +kernel)

-- DEC 105/2026 | verificada_no_kernel | Alínea duplicada em Art. 2, inciso II: b)
def ali_dup_ae8331553384d320_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-08-12;105", sourceId := 8602345, snapshot := "txt/8602345.txt", sha256 := "3355346f1c87fc8242c16eadc11e74f12cd384a220c2cd9b875f8ca6f75d4452", trechoExato := "b) Débora Sichilero.\nSuplentes: a) Ana Paula Scottá;\nb) Cristiana Schröder.", inicio := 2384, fim := 2459, linhaInicio := 17, linhaFim := 19, ponteiroJson := "" }
theorem ali_dup_ae8331553384d320 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_ae8331553384d320_evidencia .alinea [200] := by decide +kernel

-- DEC 108/2026 | verificada_no_kernel | Alínea duplicada em Art. 4, inciso IX: a)
private def ali_dup_edc6a8dded3a9a2a_c0 : String := "a) CRISTIANA SCHRÖDER - Vice-Presidente do Conselho Municipal de Educação – CME.\n\x0c     X - Assessoria Técnica da Secretaria Municipal de Educação:\n\n"
private def ali_dup_edc6a8dded3a9a2a_c1 : String := "     a) MAIKE ELIZE TECHIO - Assessora Educacional."
def ali_dup_edc6a8dded3a9a2a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-08-20;108", sourceId := 8628530, snapshot := "txt/8628530.txt", sha256 := "a6b3f542286130ab776c066afd96dda97b4c01a31641f50d67127f10a714a299", trechoExato := "", inicio := 6972, fim := 7171, linhaInicio := 148, linhaFim := 151, ponteiroJson := "", trechoPartes := [ali_dup_edc6a8dded3a9a2a_c0, ali_dup_edc6a8dded3a9a2a_c1] }
private def ali_dup_edc6a8dded3a9a2a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 148, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_edc6a8dded3a9a2a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_edc6a8dded3a9a2a_c0 = some (ali_dup_edc6a8dded3a9a2a_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_edc6a8dded3a9a2a_f1 : List Char := [Char.ofNat 46, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 99, Char.ofNat 117, Char.ofNat 100, Char.ofNat 69, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 79, Char.ofNat 73, Char.ofNat 72, Char.ofNat 67, Char.ofNat 69, Char.ofNat 84, Char.ofNat 32, Char.ofNat 69, Char.ofNat 90, Char.ofNat 73, Char.ofNat 76, Char.ofNat 69, Char.ofNat 32, Char.ofNat 69, Char.ofNat 75, Char.ofNat 73, Char.ofNat 65, Char.ofNat 77, Char.ofNat 32, Char.ofNat 41, Char.ofNat 97, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def ali_dup_edc6a8dded3a9a2a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_edc6a8dded3a9a2a_f1 :: ali_dup_edc6a8dded3a9a2a_s0.curFragsRev, charCount := 199, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_edc6a8dded3a9a2a_p1 : BrLaw.Evidencia.escanearParte ali_dup_edc6a8dded3a9a2a_s0 ali_dup_edc6a8dded3a9a2a_c1 = some (ali_dup_edc6a8dded3a9a2a_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_edc6a8dded3a9a2a_s0) (p := ali_dup_edc6a8dded3a9a2a_c1) (frag := ali_dup_edc6a8dded3a9a2a_f1) (n := 51) (by decide +kernel) rfl (by decide)
private theorem ali_dup_edc6a8dded3a9a2a_fim : BrLaw.Evidencia.finalizarScan ali_dup_edc6a8dded3a9a2a_s1 = some (.cabecalho .alinea 100 false, false) := by decide +kernel
theorem ali_dup_edc6a8dded3a9a2a : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_edc6a8dded3a9a2a_evidencia .alinea [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_edc6a8dded3a9a2a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_edc6a8dded3a9a2a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_edc6a8dded3a9a2a_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_edc6a8dded3a9a2a_fim (by decide +kernel)

end BrLaw.Achados.Ido
