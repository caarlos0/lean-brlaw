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

-- LO 86/2021 | verificada_no_kernel | Alínea duplicada em Art. 3, inciso I: a), b)
private def ali_dup_9d984a76cfd17317_c0 : String := "a) fonte 103 — 5% sobre Transferências Constitucionais FUNDEB, no\nvalor de R$ 1.000.000,00 (um milhão de reais);\n\n"
private def ali_dup_9d984a76cfd17317_c1 : String := "b) fonte 104 — Demais Impostos Vinculados à Educação Básica, no valor\nde R$ 1.000.000,00 (um milhão de reais).\n\nHI - recursos provenientes de transferências financeiras nas seguintes\n"
private def ali_dup_9d984a76cfd17317_c2 : String := "fontes:\n\na) fonte 10235 - Emenda 202128490003 - Transferência Especial, no\nvalor de R$ 100.000,00 (cem mil reais);\n\nb) fonte 10236 - EMENDA 202130410004 - Transferência Especial, no"
def ali_dup_9d984a76cfd17317_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-10-19;86", sourceId := 1881, snapshot := "txt/1881.txt", sha256 := "a358e29be6bfebe8c85f6340105c8e7ee8c04132013ca4260f1636bc2758a921", trechoExato := "", inicio := 16442, fim := 16920, linhaInicio := 222, linhaFim := 234, ponteiroJson := "", trechoPartes := [ali_dup_9d984a76cfd17317_c0, ali_dup_9d984a76cfd17317_c1, ali_dup_9d984a76cfd17317_c2] }
private def ali_dup_9d984a76cfd17317_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 114, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_9d984a76cfd17317_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_9d984a76cfd17317_c0 = some (ali_dup_9d984a76cfd17317_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_9d984a76cfd17317_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 297, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_9d984a76cfd17317_p1 : BrLaw.Evidencia.escanearParte ali_dup_9d984a76cfd17317_s0 ali_dup_9d984a76cfd17317_c1 = some (ali_dup_9d984a76cfd17317_s1, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_9d984a76cfd17317_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 115, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 84, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 52, Char.ofNat 48, Char.ofNat 48, Char.ofNat 48, Char.ofNat 49, Char.ofNat 52, Char.ofNat 48, Char.ofNat 51, Char.ofNat 49, Char.ofNat 50, Char.ofNat 48, Char.ofNat 50, Char.ofNat 32, Char.ofNat 65, Char.ofNat 68, Char.ofNat 78, Char.ofNat 69, Char.ofNat 77, Char.ofNat 69, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 54, Char.ofNat 51, Char.ofNat 50, Char.ofNat 48, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]], charCount := 478, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_9d984a76cfd17317_p2 : BrLaw.Evidencia.escanearParte ali_dup_9d984a76cfd17317_s1 ali_dup_9d984a76cfd17317_c2 = some (ali_dup_9d984a76cfd17317_s2, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_9d984a76cfd17317_fim : BrLaw.Evidencia.finalizarScan ali_dup_9d984a76cfd17317_s2 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_9d984a76cfd17317 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_9d984a76cfd17317_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_9d984a76cfd17317_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_9d984a76cfd17317_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_9d984a76cfd17317_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_9d984a76cfd17317_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_9d984a76cfd17317_fim (by decide +kernel)

-- LO 2426/2022 | verificada_no_kernel | Alínea duplicada em Art. 2, parágrafo único, inciso I: a), b)
private def ali_dup_d5aa352299063e08_c0 : String := "a) 80 (oitenta) cargos de Professor I; e\n\nb) 25 (vinte e cinco) cargos de Professor de Educação Infantil; e\n\nI-a criação de:\n\na) mais 40 (quarenta) cargos de Professor IT20; e\n\n"
private def ali_dup_d5aa352299063e08_c1 : String := "b) mais 15 (quinze) de Professor de E ducação Infantil T40."
def ali_dup_d5aa352299063e08_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-05-10;2426", sourceId := 2259, snapshot := "txt/2259.txt", sha256 := "e4a69d95c49b2af08c8b3a991c5f47545eb36af324eac0a7dc29166abf21acef", trechoExato := "", inicio := 892, fim := 1128, linhaInicio := 26, linhaFim := 34, ponteiroJson := "", trechoPartes := [ali_dup_d5aa352299063e08_c0, ali_dup_d5aa352299063e08_c1] }
private def ali_dup_d5aa352299063e08_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_d5aa352299063e08_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_d5aa352299063e08_c0 = some (ali_dup_d5aa352299063e08_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d5aa352299063e08_f1 : List Char := [Char.ofNat 46, Char.ofNat 48, Char.ofNat 52, Char.ofNat 84, Char.ofNat 32, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 102, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 117, Char.ofNat 100, Char.ofNat 32, Char.ofNat 69, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 102, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101, Char.ofNat 122, Char.ofNat 110, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 40, Char.ofNat 32, Char.ofNat 53, Char.ofNat 49, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]
private def ali_dup_d5aa352299063e08_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_d5aa352299063e08_f1 :: ali_dup_d5aa352299063e08_s0.curFragsRev, charCount := 236, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_d5aa352299063e08_p1 : BrLaw.Evidencia.escanearParte ali_dup_d5aa352299063e08_s0 ali_dup_d5aa352299063e08_c1 = some (ali_dup_d5aa352299063e08_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_d5aa352299063e08_s0) (p := ali_dup_d5aa352299063e08_c1) (frag := ali_dup_d5aa352299063e08_f1) (n := 59) (by decide +kernel) rfl (by decide)
private theorem ali_dup_d5aa352299063e08_fim : BrLaw.Evidencia.finalizarScan ali_dup_d5aa352299063e08_s1 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_d5aa352299063e08 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_d5aa352299063e08_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d5aa352299063e08_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d5aa352299063e08_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_d5aa352299063e08_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_d5aa352299063e08_fim (by decide +kernel)

end BrLaw.Achados.Tol
