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

-- LO 8/2014 | verificada_no_kernel | Alínea duplicada em Art. 2, inciso I: a), b)
private def ali_dup_955baab1c93782d0_c0 : String := "a) lotes urbanos nºs 13 e 45, com área de 250,00 m? (duzentos e\ncinquenta metros quadrados) cada;\n\nb) lotes urbanos nºs 54, 63, 72, 81, 90, 99, 108, 117, 126, 135 e\n"
private def ali_dup_955baab1c93782d0_c1 : String := "144, com área de 225,00 m? (duzentos e vinte e cinco metros quadrados) cada.\n\nN — da quadra nº 216:\n\na) lotes urbanos nºs 11 e 21, com área de 212,00 m? (duzentos e\n"
private def ali_dup_955baab1c93782d0_c2 : String := "doze metros quadrados) cada;\n\nb) lote urbano nº 52, com área de 216,00 m? (duzentos e"
def ali_dup_955baab1c93782d0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-02-26;8", sourceId := 25, snapshot := "txt/25.txt", sha256 := "71318b265da6f72bc9eaf8c1564f97531ef80b5323363a8b532470bf4f50757b", trechoExato := "", inicio := 658, fim := 1073, linhaInicio := 21, linhaFim := 32, ponteiroJson := "", trechoPartes := [ali_dup_955baab1c93782d0_c0, ali_dup_955baab1c93782d0_c1, ali_dup_955baab1c93782d0_c2] }
private def ali_dup_955baab1c93782d0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 165, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_955baab1c93782d0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_955baab1c93782d0_c0 = some (ali_dup_955baab1c93782d0_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def ali_dup_955baab1c93782d0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 330, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_955baab1c93782d0_p1 : BrLaw.Evidencia.escanearParte ali_dup_955baab1c93782d0_s0 ali_dup_955baab1c93782d0_c1 = some (ali_dup_955baab1c93782d0_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_955baab1c93782d0_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 122, Char.ofNat 117, Char.ofNat 100, Char.ofNat 40, Char.ofNat 32, Char.ofNat 63, Char.ofNat 109, Char.ofNat 32, Char.ofNat 48, Char.ofNat 48, Char.ofNat 44, Char.ofNat 54, Char.ofNat 49, Char.ofNat 50, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 50, Char.ofNat 53, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]], charCount := 415, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_955baab1c93782d0_p2 : BrLaw.Evidencia.escanearParte ali_dup_955baab1c93782d0_s1 ali_dup_955baab1c93782d0_c2 = some (ali_dup_955baab1c93782d0_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_955baab1c93782d0_fim : BrLaw.Evidencia.finalizarScan ali_dup_955baab1c93782d0_s2 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_955baab1c93782d0 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_955baab1c93782d0_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_955baab1c93782d0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_955baab1c93782d0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_955baab1c93782d0_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_955baab1c93782d0_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_955baab1c93782d0_fim (by decide +kernel)

end BrLaw.Achados.Tol
