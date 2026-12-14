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

-- LO 7/2020 | nao_verificada | Alínea duplicada em Art. 3, inciso I: a), b)
def ali_dup_62b83769d67b1165_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-03-09;7", sourceId := 1534, snapshot := "txt/1534.txt", sha256 := "40c2e65fdbeff286fbe61dd1582094971a7577435bc04ce0c4a4ee13f2ef34f6", trechoExato := "a) os cancelamentos parciais das seguintes naturezas de despesa e fontes de", inicio := 7688, fim := 7763, linhaInicio := 155, linhaFim := 155, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-03-09;7", sourceId := 1534, snapshot := "txt/1534.txt", sha256 := "40c2e65fdbeff286fbe61dd1582094971a7577435bc04ce0c4a4ee13f2ef34f6", trechoExato := "a) os cancelamentos parciais das seguintes naturezas de despesa e fontes de", inicio := 12824, fim := 12899, linhaInicio := 229, linhaFim := 229, ponteiroJson := "" }]
theorem ali_dup_62b83769d67b1165 : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_62b83769d67b1165_evidencias (BrLaw.todosDuplicados [100, 200, 300, 100, 200] [100, 200] = true) := by decide +kernel

-- LO 24/2015 | verificada_no_kernel | Alínea duplicada em Art. 3, inciso I: a), b)
private def ali_dup_ab545518fa93855d_c0 : String := "a) Fonte 208 - Programa Nacional de Alimentação Escolar - PNAE, no valor\nde R$ 160.981,09 (cento e sessenta mil novecentos e oitenta e um reais e nove centavos);\n\n"
private def ali_dup_ab545518fa93855d_c1 : String := "b) Fonte 496 - Atenção de Média e Alta Complexidade Ambulatorial e\nHospitalar, no valor de R$ 210.000,00 (duzentos e dez mil reais).\n\n"
private def ali_dup_ab545518fa93855d_c2 : String := "HI - superávit financeiro de exercício anterior nas seguintes fontes:\n\na) Fonte 107 - Salário-Educação, no valor de R$ 792.851,83 (setecentos e\n"
private def ali_dup_ab545518fa93855d_c3 : String := "noventa e dois mil oitocentos e cinquenta e um reais e oitenta e três centavos);\n\nb) Fonte 213 - Convênio Frigobrás/BR FOODS Manutenção de Creches, no"
def ali_dup_ab545518fa93855d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2015-04-14;24", sourceId := 566, snapshot := "txt/566.txt", sha256 := "faa604425cb5f747c2a87643cb2750ca2d425b464dbb09699a69019ebb45a7c8", trechoExato := "", inicio := 26288, fim := 26879, linhaInicio := 371, linhaFim := 382, ponteiroJson := "", trechoPartes := [ali_dup_ab545518fa93855d_c0, ali_dup_ab545518fa93855d_c1, ali_dup_ab545518fa93855d_c2, ali_dup_ab545518fa93855d_c3] }
private def ali_dup_ab545518fa93855d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 163, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_ab545518fa93855d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_ab545518fa93855d_c0 = some (ali_dup_ab545518fa93855d_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_ab545518fa93855d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 297, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_ab545518fa93855d_p1 : BrLaw.Evidencia.escanearParte ali_dup_ab545518fa93855d_s0 ali_dup_ab545518fa93855d_c1 = some (ali_dup_ab545518fa93855d_s1, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_ab545518fa93855d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 441, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_ab545518fa93855d_p2 : BrLaw.Evidencia.escanearParte ali_dup_ab545518fa93855d_s1 ali_dup_ab545518fa93855d_c2 = some (ali_dup_ab545518fa93855d_s2, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_ab545518fa93855d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 104, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 117, Char.ofNat 110, Char.ofNat 97, Char.ofNat 77, Char.ofNat 32, Char.ofNat 83, Char.ofNat 68, Char.ofNat 79, Char.ofNat 79, Char.ofNat 70, Char.ofNat 32, Char.ofNat 82, Char.ofNat 66, Char.ofNat 47, Char.ofNat 115, Char.ofNat 225, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 114, Char.ofNat 70, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 110, Char.ofNat 234, Char.ofNat 118, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 51, Char.ofNat 49, Char.ofNat 50, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 70, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]], charCount := 591, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_ab545518fa93855d_p3 : BrLaw.Evidencia.escanearParte ali_dup_ab545518fa93855d_s2 ali_dup_ab545518fa93855d_c3 = some (ali_dup_ab545518fa93855d_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_ab545518fa93855d_fim : BrLaw.Evidencia.finalizarScan ali_dup_ab545518fa93855d_s3 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_ab545518fa93855d : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_ab545518fa93855d_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_ab545518fa93855d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_ab545518fa93855d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_ab545518fa93855d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_ab545518fa93855d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_ab545518fa93855d_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_ab545518fa93855d_fim (by decide +kernel)

end BrLaw.Achados.Tol
