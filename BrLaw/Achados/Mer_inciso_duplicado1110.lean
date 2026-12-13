import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LC 47/2019 | nao_verificada | Inciso duplicado em Art. 103: I
def inc_dup_1cd2225bbb6d40a9_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "9f81d0f3ac4cedfbf125b1d35f9fba542350d767b052d9f268a714753fe89cc8", trechoExato := "I - Instrumentos de Planejamento: ", inicio := 62782, fim := 62816, linhaInicio := 1232, linhaFim := 1232, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "9f81d0f3ac4cedfbf125b1d35f9fba542350d767b052d9f268a714753fe89cc8", trechoExato := "I) transferência do direito de construir; ", inicio := 63580, fim := 63622, linhaInicio := 1251, linhaFim := 1251, ponteiroJson := "" }]
theorem inc_dup_1cd2225bbb6d40a9 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_1cd2225bbb6d40a9_evidencias (BrLaw.todosDuplicados [100, 200, 100, 300, 400] [100] = true) := by decide +kernel

-- LO 1003/2010 | verificada_no_kernel | Inciso duplicado em Art. 44: I
private def inc_dup_8715265f96e971c9_c0 : String := "I - formulac;ao de quеstбеs abjetivas;\n11 - fогmulэс;:эо de quеstбеs subjelivas:\n111 - соггес;зо de provas subjetivas е te6rica-praticas;\nIV - avaliaryao de titulos, е\n"
private def inc_dup_8715265f96e971c9_c1 : String := "v - егго material.\nParagrafo ипјсо. О гecurso sera admitido uma UПlса vez, пао cabendo\npedido de гесопsidегауэо ou recurso а instancia superioг.\n"
private def inc_dup_8715265f96e971c9_c2 : String := "дгt. 45. Os recuгsos а que se referem os incisos 1, 11, 111 е IV do aгtigo anterior\nserao julgados pela Ьапса examinadora е, па sua falta, pela рг6ргја Comissao\n"
private def inc_dup_8715265f96e971c9_c3 : String := "Especial de Concuгso, com о subsidio da empresa ou instituic;:ao especializada\ncontratada рага а realizac;:ao do concuгso, se foг о caso.\n"
private def inc_dup_8715265f96e971c9_c4 : String := "910 О recuгso а que se refere о inciso V do aгtigo anterior sera julgado pela\nentidade executora do concuгso, se houver sido рага tanto contratada, е па sua\n"
private def inc_dup_8715265f96e971c9_c5 : String := "falta, tambem pela рг6ргја Comissao Especial de Concuгso.\n9 20 Os recuгsos previstos neste aгtigo пао terao efeito suspensivo_\n"
private def inc_dup_8715265f96e971c9_c6 : String := "9 ЗО Serao liminarmente indeferidos 05 recursos que пао estiverem redigidos\nconforme especificado em edital, ou se baseiem em гаzбеs de carater subjetivo е os\n"
private def inc_dup_8715265f96e971c9_c7 : String := "que foгem interpostos intempestivamente\nдгt. 46. О recuгso devera ser interposto, sob репа de preclusao deste dlrelto,\n"
private def inc_dup_8715265f96e971c9_c8 : String := "по prazo de 2 (dois) dias uteis, а contar do dia imediato а data de:\nI - divulga9ao do gabarito;"
def inc_dup_8715265f96e971c9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-07-02;1003", sourceId := 1001499185226, snapshot := "txt/1001499185226.txt", sha256 := "0faff28fd09f5805445021d8f1996505b1d64170fe64bdd92221abdd78e35734", trechoExato := "", inicio := 20003, fim := 21273, linhaInicio := 373, linhaFim := 393, ponteiroJson := "", trechoPartes := [inc_dup_8715265f96e971c9_c0, inc_dup_8715265f96e971c9_c1, inc_dup_8715265f96e971c9_c2, inc_dup_8715265f96e971c9_c3, inc_dup_8715265f96e971c9_c4, inc_dup_8715265f96e971c9_c5, inc_dup_8715265f96e971c9_c6, inc_dup_8715265f96e971c9_c7, inc_dup_8715265f96e971c9_c8] }
private def inc_dup_8715265f96e971c9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 168, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_8715265f96e971c9_c0 = some (inc_dup_8715265f96e971c9_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 313, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p1 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s0 inc_dup_8715265f96e971c9_c1 = some (inc_dup_8715265f96e971c9_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 474, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p2 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s1 inc_dup_8715265f96e971c9_c2 = some (inc_dup_8715265f96e971c9_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 612, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p3 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s2 inc_dup_8715265f96e971c9_c3 = some (inc_dup_8715265f96e971c9_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 769, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p4 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s3 inc_dup_8715265f96e971c9_c4 = some (inc_dup_8715265f96e971c9_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 896, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p5 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s4 inc_dup_8715265f96e971c9_c5 = some (inc_dup_8715265f96e971c9_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1055, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p6 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s5 inc_dup_8715265f96e971c9_c6 = some (inc_dup_8715265f96e971c9_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1174, lineCount := 19, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p7 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s6 inc_dup_8715265f96e971c9_c7 = some (inc_dup_8715265f96e971c9_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8715265f96e971c9_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 98, Char.ofNat 97, Char.ofNat 103, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 57, Char.ofNat 97, Char.ofNat 103, Char.ofNat 108, Char.ofNat 117, Char.ofNat 118, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]], charCount := 1270, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8715265f96e971c9_p8 : BrLaw.Evidencia.escanearParte inc_dup_8715265f96e971c9_s7 inc_dup_8715265f96e971c9_c8 = some (inc_dup_8715265f96e971c9_s8, [(.texto, false)]) := by decide +kernel
private theorem inc_dup_8715265f96e971c9_fim : BrLaw.Evidencia.finalizarScan inc_dup_8715265f96e971c9_s8 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_8715265f96e971c9 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8715265f96e971c9_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8715265f96e971c9_p8 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_8715265f96e971c9_s8))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_8715265f96e971c9_fim (by decide +kernel)

end BrLaw.Achados.Mer
