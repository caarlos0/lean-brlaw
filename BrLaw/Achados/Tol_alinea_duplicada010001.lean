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

-- LO 88/2021 | verificada_no_kernel | Alínea duplicada em Art. 3, inciso I: a), b)
private def ali_dup_8e9569a033edeb65_c0 : String := "a) fonte 10218 - Emendas de Bancadas (Art. 166, 8 12 E.C. 100/2019)\nIncremento PAB, no valor de R$ 100.000,00 (cem mil reais); .\n\nb) fonte 10241 - CONVENIO 01-2021 PONTE ENTRE TOLEDO E SÃO\n"
private def ali_dup_8e9569a033edeb65_c1 : String := "PEDRO DO IGUAÇU, no valor de R$ 117.941,67 (cento e dezessete mil novecentos\ne quarenta e um reais e sessenta e sete centavos).\n\n"
private def ali_dup_8e9569a033edeb65_c2 : String := "NI - recursos provenientes de provável excesso de arrecadação nas\nseguintes fontes:\n\na) fonte 103 - 5% sobre Transferências Constitucionais FUNDEB, no\n"
private def ali_dup_8e9569a033edeb65_c3 : String := "valor de R$ 1.500.000,00 (um milhão e quinhentos mil reais);\n\nb) fonte 104 - Demais Impostos Vinculados à Educação Básica (E.C."
def ali_dup_8e9569a033edeb65_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-11-09;88", sourceId := 1885, snapshot := "txt/1885.txt", sha256 := "6e2acfac5dffbbdda71abd1841e864ebe49cf9a4ce1b7c7e759b277410cede62", trechoExato := "", inicio := 17384, fim := 17980, linhaInicio := 239, linhaFim := 252, ponteiroJson := "", trechoPartes := [ali_dup_8e9569a033edeb65_c0, ali_dup_8e9569a033edeb65_c1, ali_dup_8e9569a033edeb65_c2, ali_dup_8e9569a033edeb65_c3] }
private def ali_dup_8e9569a033edeb65_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 189, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_8e9569a033edeb65_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_8e9569a033edeb65_c0 = some (ali_dup_8e9569a033edeb65_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def ali_dup_8e9569a033edeb65_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 318, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_8e9569a033edeb65_p1 : BrLaw.Evidencia.escanearParte ali_dup_8e9569a033edeb65_s0 ali_dup_8e9569a033edeb65_c1 = some (ali_dup_8e9569a033edeb65_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_8e9569a033edeb65_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 469, lineCount := 11, prevRefArt := true, prevRefSub := true }
private theorem ali_dup_8e9569a033edeb65_p2 : BrLaw.Evidencia.escanearParte ali_dup_8e9569a033edeb65_s1 ali_dup_8e9569a033edeb65_c2 = some (ali_dup_8e9569a033edeb65_s2, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_8e9569a033edeb65_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 67, Char.ofNat 46, Char.ofNat 69, Char.ofNat 40, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 115, Char.ofNat 225, Char.ofNat 66, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 117, Char.ofNat 100, Char.ofNat 69, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 86, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 109, Char.ofNat 73, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 52, Char.ofNat 48, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]], charCount := 596, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_8e9569a033edeb65_p3 : BrLaw.Evidencia.escanearParte ali_dup_8e9569a033edeb65_s2 ali_dup_8e9569a033edeb65_c3 = some (ali_dup_8e9569a033edeb65_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_8e9569a033edeb65_fim : BrLaw.Evidencia.finalizarScan ali_dup_8e9569a033edeb65_s3 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_8e9569a033edeb65 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_8e9569a033edeb65_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_8e9569a033edeb65_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_8e9569a033edeb65_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_8e9569a033edeb65_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_8e9569a033edeb65_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_8e9569a033edeb65_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_8e9569a033edeb65_fim (by decide +kernel)

end BrLaw.Achados.Tol
