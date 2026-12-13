import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1997/2018 | verificada_no_kernel | Inciso duplicado em Art. 8: II
def inc_dup_1dcd7aa4970b66c6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2018-11-29;1997", sourceId := 1256944745, snapshot := "txt/1256944745.txt", sha256 := "4f08ccefd7d87ef779417f9e5468c745be82b2ae32d89359f17c460aabd09885", trechoExato := "II - Demonstrativo de rateio da contribuição de melhoria e da absorção pelo \nmunicípio; \nII – Valor da Contribuição de Melhoria lançada por contribuinte; ", inicio := 7958, fim := 8112, linhaInicio := 167, linhaFim := 169, ponteiroJson := "" }
theorem inc_dup_1dcd7aa4970b66c6 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1dcd7aa4970b66c6_evidencia .inciso [200] := by decide +kernel

-- LO 1007/2006 | verificada_no_kernel | Inciso duplicado em Art. 5: I, II, III
private def inc_dup_698277db7573c6a4_c0 : String := "I - CARGO: AGENTE COMUNITÁRIO DE SAÚDE\nATRIBUIÇÕES A SEREM DESENVOLVIDAS:\n____________________________________________________________\n"
private def inc_dup_698277db7573c6a4_c1 : String := "Av. Tucunduva, 833 – 85930-000 - Nova Santa Rosa - PR - Fone/Fax: (45) 3253-1144\nCnpj: 77.116.663/0001-09  http://www.novasantarosa.pr.gov.br e-mail:\nnovasantarosa@novasantarosa.pr.gov.br\n"
private def inc_dup_698277db7573c6a4_c2 : String := "O Agente Comunitário de Saúde tem como atribuição o exercício de atividades\nde prevenção de doenças e promoção da saúde, mediante ações domiciliares ou comunitárias,\n"
private def inc_dup_698277db7573c6a4_c3 : String := "individuais ou coletivas, desenvolvidas em conformidade com as diretrizes do SUS e sob\nsupervisão do gestor municipal, distrital, estadual ou federal.\n"
private def inc_dup_698277db7573c6a4_c4 : String := "Parágrafo 1º - São consideradas atividades do Agente Comunitário de Saúde,\nna sua área de atuação:\n"
private def inc_dup_698277db7573c6a4_c5 : String := "I - a utilização de instrumentos para diagnóstico demográfico e sociocultural da comunidade;\nII - a promoção de ações de educação para a saúde individual e coletiva;\n"
private def inc_dup_698277db7573c6a4_c6 : String := "III - o registro, para fins exclusivos de controle e planejamento das ações de saúde, de\nnascimentos, óbitos, doenças e outros agravos à saúde;\n"
private def inc_dup_698277db7573c6a4_c7 : String := "IV - o estímulo à participação da comunidade nas políticas públicas voltadas para a área da\nsaúde;\n"
private def inc_dup_698277db7573c6a4_c8 : String := "V - a realização de visitas domiciliares periódicas para monitoramento de situações de risco à\nfamília; e\n"
private def inc_dup_698277db7573c6a4_c9 : String := "VI - a participação em ações que fortaleçam os elos entre o setor saúde e outras políticas que\npromovam a qualidade de vida.\n"
private def inc_dup_698277db7573c6a4_c10 : String := "Parágrafo 2º - O Agente Comunitário de Saúde deverá preencher os seguintes\nrequisitos para o exercício da atividade:\n"
private def inc_dup_698277db7573c6a4_c11 : String := "I - residir na área da comunidade em que atuar, desde a data da publicação do edital do\nprocesso seletivo público;\n"
private def inc_dup_698277db7573c6a4_c12 : String := "II - haver concluído, com aproveitamento, curso introdutório de formação inicial e continuada;\nIII - haver concluído o ensino fundamental.\n"
private def inc_dup_698277db7573c6a4_c13 : String := "Parágrafo 3º - Compete ao Município responsável pela execução dos\nprogramas à definição da área geográfica de atuação destes agentes, observados os parâmetros\n"
private def inc_dup_698277db7573c6a4_c14 : String := "estabelecidos pelo Ministério da Saúde.\nII - CARGO: AGENTE DA DENGUE – COMBATE ÀS ENDEMIAS\nATRIBUIÇÕES A SEREM DESENVOLVIDAS:\n"
private def inc_dup_698277db7573c6a4_c15 : String := "O Agente de Combate às Endemias tem como atribuição o exercício de\natividades de vigilância, prevenção e controle de doenças e promoção da saúde, desenvolvidas\n"
private def inc_dup_698277db7573c6a4_c16 : String := "em conformidade com as diretrizes do SUS e sob supervisão do gestor de cada ente federado.\nParágrafo 4º - O Agente de Combate às Endemias deverá preencher os\n"
private def inc_dup_698277db7573c6a4_c17 : String := "seguintes requisitos para o exercício da atividade:\nI - haver concluído, com aproveitamento, curso introdutório de formação inicial e continuada;\n"
private def inc_dup_698277db7573c6a4_c18 : String := "II - haver concluído o ensino fundamental."
def inc_dup_698277db7573c6a4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2006-12-22;1007", sourceId := 307860805, snapshot := "txt/307860805.txt", sha256 := "ecfb8e3d1cbfa5df1f432b59e3f403a29c4b6e059b5e7ea5df70a89c1f7f9f19", trechoExato := "", inicio := 1761, fim := 4302, linhaInicio := 32, linhaFim := 71, ponteiroJson := "", trechoPartes := [inc_dup_698277db7573c6a4_c0, inc_dup_698277db7573c6a4_c1, inc_dup_698277db7573c6a4_c2, inc_dup_698277db7573c6a4_c3, inc_dup_698277db7573c6a4_c4, inc_dup_698277db7573c6a4_c5, inc_dup_698277db7573c6a4_c6, inc_dup_698277db7573c6a4_c7, inc_dup_698277db7573c6a4_c8, inc_dup_698277db7573c6a4_c9, inc_dup_698277db7573c6a4_c10, inc_dup_698277db7573c6a4_c11, inc_dup_698277db7573c6a4_c12, inc_dup_698277db7573c6a4_c13, inc_dup_698277db7573c6a4_c14, inc_dup_698277db7573c6a4_c15, inc_dup_698277db7573c6a4_c16, inc_dup_698277db7573c6a4_c17, inc_dup_698277db7573c6a4_c18] }
private def inc_dup_698277db7573c6a4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 135, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_698277db7573c6a4_c0 = some (inc_dup_698277db7573c6a4_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 323, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p1 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s0 inc_dup_698277db7573c6a4_c1 = some (inc_dup_698277db7573c6a4_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 489, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p2 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s1 inc_dup_698277db7573c6a4_c2 = some (inc_dup_698277db7573c6a4_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 640, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p3 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s2 inc_dup_698277db7573c6a4_c3 = some (inc_dup_698277db7573c6a4_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 739, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p4 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s3 inc_dup_698277db7573c6a4_c4 = some (inc_dup_698277db7573c6a4_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 905, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p5 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s4 inc_dup_698277db7573c6a4_c5 = some (inc_dup_698277db7573c6a4_s5, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1049, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p6 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s5 inc_dup_698277db7573c6a4_c6 = some (inc_dup_698277db7573c6a4_s6, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1148, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p7 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s6 inc_dup_698277db7573c6a4_c7 = some (inc_dup_698277db7573c6a4_s7, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1254, lineCount := 20, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p8 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s7 inc_dup_698277db7573c6a4_c8 = some (inc_dup_698277db7573c6a4_s8, [(.cabecalho .inciso 500 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1379, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p9 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s8 inc_dup_698277db7573c6a4_c9 = some (inc_dup_698277db7573c6a4_s9, [(.cabecalho .inciso 600 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1496, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p10 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s9 inc_dup_698277db7573c6a4_c10 = some (inc_dup_698277db7573c6a4_s10, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1611, lineCount := 26, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p11 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s10 inc_dup_698277db7573c6a4_c11 = some (inc_dup_698277db7573c6a4_s11, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1750, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p12 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s11 inc_dup_698277db7573c6a4_c12 = some (inc_dup_698277db7573c6a4_s12, [(.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s13 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1909, lineCount := 30, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p13 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s12 inc_dup_698277db7573c6a4_c13 = some (inc_dup_698277db7573c6a4_s13, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s14 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2035, lineCount := 33, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p14 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s13 inc_dup_698277db7573c6a4_c14 = some (inc_dup_698277db7573c6a4_s14, [(.texto, false), (.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s15 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2195, lineCount := 35, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p15 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s14 inc_dup_698277db7573c6a4_c15 = some (inc_dup_698277db7573c6a4_s15, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s16 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2353, lineCount := 37, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p16 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s15 inc_dup_698277db7573c6a4_c16 = some (inc_dup_698277db7573c6a4_s16, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_s17 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2499, lineCount := 39, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p17 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s16 inc_dup_698277db7573c6a4_c17 = some (inc_dup_698277db7573c6a4_s17, [(.texto, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_698277db7573c6a4_f18 : List Char := [Char.ofNat 46, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 105, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 237, Char.ofNat 117, Char.ofNat 108, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_698277db7573c6a4_s18 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_698277db7573c6a4_f18 :: inc_dup_698277db7573c6a4_s17.curFragsRev, charCount := 2541, lineCount := 39, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_698277db7573c6a4_p18 : BrLaw.Evidencia.escanearParte inc_dup_698277db7573c6a4_s17 inc_dup_698277db7573c6a4_c18 = some (inc_dup_698277db7573c6a4_s18, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_698277db7573c6a4_s17) (p := inc_dup_698277db7573c6a4_c18) (frag := inc_dup_698277db7573c6a4_f18) (n := 42) (by decide +kernel) rfl (by decide)
private theorem inc_dup_698277db7573c6a4_fim : BrLaw.Evidencia.finalizarScan inc_dup_698277db7573c6a4_s18 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_698277db7573c6a4 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_698277db7573c6a4_evidencia .inciso [100, 200, 300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p12 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p13 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p14 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p15 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p16 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p17 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_698277db7573c6a4_p18 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_698277db7573c6a4_s18))))))))))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_698277db7573c6a4_fim (by decide +kernel)

end BrLaw.Achados.Nsr
