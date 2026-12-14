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

-- LO 73/2019 | verificada_no_kernel | Inciso duplicado em Art. 18: IV, V, VI
private def inc_dup_98cb23ab15fded49_c0 : String := "IV — a forma de utilização e montante da reserva de contingência;\n\nV — as condições e exigências para o custeio de despesas de outros entes da\nFederação;\n\n"
private def inc_dup_98cb23ab15fded49_c1 : String := "VI — as normas do Tribunal de Contas do Estado do Paraná e da Secretaria do\nTesouro Nacional quanto à aplicação da classificação institucional, classificação funcional\n"
private def inc_dup_98cb23ab15fded49_c2 : String := "programática, classificação das naturezas de despesa, classificação da receita, fontes de\nrecurso, modalidades de aplicação, indicadores de uso e grupos de arrecadação nos\n"
private def inc_dup_98cb23ab15fded49_c3 : String := "orçamentos fiscal e da seguridade social.\n\nS$ 1º - O montante da despesa a ser empenhada em 2020 não ultrapassará a\nrealização da receita orçamentária no mesmo período.\n\n"
private def inc_dup_98cb23ab15fded49_c4 : String := "RED MUNICÍPIO DE TOLEDO\nJus Estado do Paraná\n\nS 2º — Se verificado que a realização da receita poderá não comportar o\n"
private def inc_dup_98cb23ab15fded49_c5 : String := "cumprimento das metas de resultado primário ou nominal estabelecidas no Anexo de Metas\nFiscais, o Executivo promoverá a limitação de empenhos e movimentação financeira,\n"
private def inc_dup_98cb23ab15fded49_c6 : String := "conforme os seguintes critérios:\n\nI — redução dos investimentos realizados com recursos próprios;\n\nH — redução dos serviços extras (horas-extras) executados pelos servidores\n"
private def inc_dup_98cb23ab15fded49_c7 : String := "públicos;\n\nHI — redução do número de estagiários contratados;\n\nIV — redução das despesas com os serviços de energia elétrica, telefone,\nágua e esgoto;\n\n"
private def inc_dup_98cb23ab15fded49_c8 : String := "V — redução dos custos de manutenção dos veículos automotores;\n\nVI — redução do custo com serviços terceirizados para manutenção da"
def inc_dup_98cb23ab15fded49_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2019-09-12;73", sourceId := 1473, snapshot := "txt/1473.txt", sha256 := "9daddf8ecc64c9831e1a40ca158031263abcecb9b2048a5f01afda555a7c09cb", trechoExato := "", inicio := 15644, fim := 17053, linhaInicio := 358, linhaFim := 392, ponteiroJson := "", trechoPartes := [inc_dup_98cb23ab15fded49_c0, inc_dup_98cb23ab15fded49_c1, inc_dup_98cb23ab15fded49_c2, inc_dup_98cb23ab15fded49_c3, inc_dup_98cb23ab15fded49_c4, inc_dup_98cb23ab15fded49_c5, inc_dup_98cb23ab15fded49_c6, inc_dup_98cb23ab15fded49_c7, inc_dup_98cb23ab15fded49_c8] }
private def inc_dup_98cb23ab15fded49_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_98cb23ab15fded49_c0 = some (inc_dup_98cb23ab15fded49_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 323, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p1 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s0 inc_dup_98cb23ab15fded49_c1 = some (inc_dup_98cb23ab15fded49_s1, [(.cabecalho .inciso 600 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 495, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p2 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s1 inc_dup_98cb23ab15fded49_c2 = some (inc_dup_98cb23ab15fded49_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 665, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p3 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s2 inc_dup_98cb23ab15fded49_c3 = some (inc_dup_98cb23ab15fded49_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 783, lineCount := 18, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p4 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s3 inc_dup_98cb23ab15fded49_c4 = some (inc_dup_98cb23ab15fded49_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 952, lineCount := 20, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p5 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s4 inc_dup_98cb23ab15fded49_c5 = some (inc_dup_98cb23ab15fded49_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1126, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p6 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s5 inc_dup_98cb23ab15fded49_c6 = some (inc_dup_98cb23ab15fded49_s6, [(.texto, false), (.texto, false), (.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1278, lineCount := 32, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p7 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s6 inc_dup_98cb23ab15fded49_c7 = some (inc_dup_98cb23ab15fded49_s7, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_98cb23ab15fded49_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 117, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 231, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 100, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]], charCount := 1409, lineCount := 34, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_98cb23ab15fded49_p8 : BrLaw.Evidencia.escanearParte inc_dup_98cb23ab15fded49_s7 inc_dup_98cb23ab15fded49_c8 = some (inc_dup_98cb23ab15fded49_s8, [(.cabecalho .inciso 500 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_98cb23ab15fded49_fim : BrLaw.Evidencia.finalizarScan inc_dup_98cb23ab15fded49_s8 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_98cb23ab15fded49 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_98cb23ab15fded49_evidencia .inciso [400, 500, 600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_98cb23ab15fded49_p8 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_98cb23ab15fded49_s8))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_98cb23ab15fded49_fim (by decide +kernel)

end BrLaw.Achados.Tol
