import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 13/2018 | nao_verificada | Inciso duplicado em Art. 44, § 2º: I, II, IV, VI
def inc_dup_bf9a65ed2bd0b0be_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "txt/255.txt", sha256 := "f6d93fd25a26b68fa8cdb0142d8345eeaa15e02255911e85fcf7d1ffd0217864", trechoExato := "I - de todos os processos atinentes à tealização de obras e à exccução de sen'iços pclcr", inicio := 56073, fim := 56161, linhaInicio := 967, linhaFim := 967, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "txt/255.txt", sha256 := "f6d93fd25a26b68fa8cdb0142d8345eeaa15e02255911e85fcf7d1ffd0217864", trechoExato := "I - matéria que afcta a educação em âmbito municipal;", inicio := 56852, fim := 56905, linhaInicio := 980, linhaFim := 980, ponteiroJson := "" }]
theorem inc_dup_bf9a65ed2bd0b0be : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_bf9a65ed2bd0b0be_evidencias (BrLaw.todosDuplicados [100, 200, 400, 600, 100, 200, 300, 400, 500, 600] [100, 200, 400, 600] = true) := by decide +kernel

-- RES 13/2018 | verificada_no_kernel | Inciso duplicado em Art. 190: I, II, III
private def inc_dup_dc07b5d265a937a2_c0 : String := "I - usat da palavra com finalidadc diversa do motivo alegado;\n          II - desviat-se da matéria em debate;\n          III - falar sobre matétia vencida;\n"
private def inc_dup_dc07b5d265a937a2_c1 : String := "          IY - usar de Iinguagem imprópria;\n          V - ulttapassar o prâzo que lhe compeú;\n          \\rI - deixar de ztendet às advertências do Ptesidcnte;\n\n"
private def inc_dup_dc07b5d265a937a2_c2 : String := "          Árt. 191. O Presidcnte solicitará ao orador, por iniciativa própria ou a pedido ric\nqualquet Veteador, quc intenompâ o seu discutso nos scguintes casos:\n"
private def inc_dup_dc07b5d265a937a2_c3 : String := "         I - pata leituta de requerimcnto de urgência;\n         II - pata comunicaçào irnpoÍtaflte à Câmata;\n         III - pata recepçào de visiuntes;\n"
private def inc_dup_dc07b5d265a937a2_c4 : String := "          fV - pata atcndet ao pedido \"pela otdem\", a fim de ptopor questào dc ordem\nregimental;\n\n"
private def inc_dup_dc07b5d265a937a2_c5 : String := "        Patágtafo írnico. Quand<-r o otadot for interrornpido ern scu pr()nunciamento, orr por\nconcessão de aparte, o prazo dc interrupcào nào será computa<1o no tempo que lhe cabe.\n\n"
private def inc_dup_dc07b5d265a937a2_c6 : String := "          Àrt. 192. Quando mais de um Vercador soücitar a palavra, simultancâmcnte,\nPrcsidente a concedetá obedcccndo à segurnte ordem de prcccdência:\n"
private def inc_dup_dc07b5d265a937a2_c7 : String := "          I - autor da proposiçào:\n          II - mcmbros da comissão para discussào do parecer;"
def inc_dup_dc07b5d265a937a2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "txt/255.txt", sha256 := "f6d93fd25a26b68fa8cdb0142d8345eeaa15e02255911e85fcf7d1ffd0217864", trechoExato := "", inicio := 199836, fim := 200994, linhaInicio := 3467, linhaFim := 3488, ponteiroJson := "", trechoPartes := [inc_dup_dc07b5d265a937a2_c0, inc_dup_dc07b5d265a937a2_c1, inc_dup_dc07b5d265a937a2_c2, inc_dup_dc07b5d265a937a2_c3, inc_dup_dc07b5d265a937a2_c4, inc_dup_dc07b5d265a937a2_c5, inc_dup_dc07b5d265a937a2_c6, inc_dup_dc07b5d265a937a2_c7] }
private def inc_dup_dc07b5d265a937a2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_dc07b5d265a937a2_c0 = some (inc_dup_dc07b5d265a937a2_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_dc07b5d265a937a2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 315, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p1 : BrLaw.Evidencia.escanearParte inc_dup_dc07b5d265a937a2_s0 inc_dup_dc07b5d265a937a2_c1 = some (inc_dup_dc07b5d265a937a2_s1, [(.texto, false), (.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dc07b5d265a937a2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 478, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p2 : BrLaw.Evidencia.escanearParte inc_dup_dc07b5d265a937a2_s1 inc_dup_dc07b5d265a937a2_c2 = some (inc_dup_dc07b5d265a937a2_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dc07b5d265a937a2_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 630, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p3 : BrLaw.Evidencia.escanearParte inc_dup_dc07b5d265a937a2_s2 inc_dup_dc07b5d265a937a2_c3 = some (inc_dup_dc07b5d265a937a2_s3, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_dc07b5d265a937a2_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 728, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p4 : BrLaw.Evidencia.escanearParte inc_dup_dc07b5d265a937a2_s3 inc_dup_dc07b5d265a937a2_c4 = some (inc_dup_dc07b5d265a937a2_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dc07b5d265a937a2_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 911, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p5 : BrLaw.Evidencia.escanearParte inc_dup_dc07b5d265a937a2_s4 inc_dup_dc07b5d265a937a2_c5 = some (inc_dup_dc07b5d265a937a2_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dc07b5d265a937a2_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1062, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p6 : BrLaw.Evidencia.escanearParte inc_dup_dc07b5d265a937a2_s5 inc_dup_dc07b5d265a937a2_c6 = some (inc_dup_dc07b5d265a937a2_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dc07b5d265a937a2_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 114, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 224, Char.ofNat 115, Char.ofNat 115, Char.ofNat 117, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 115, Char.ofNat 105, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 98, Char.ofNat 109, Char.ofNat 99, Char.ofNat 109, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 1158, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc07b5d265a937a2_p7 : BrLaw.Evidencia.escanearParte inc_dup_dc07b5d265a937a2_s6 inc_dup_dc07b5d265a937a2_c7 = some (inc_dup_dc07b5d265a937a2_s7, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private theorem inc_dup_dc07b5d265a937a2_fim : BrLaw.Evidencia.finalizarScan inc_dup_dc07b5d265a937a2_s7 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_dc07b5d265a937a2 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_dc07b5d265a937a2_evidencia .inciso [100, 200, 300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc07b5d265a937a2_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_dc07b5d265a937a2_s7)))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_dc07b5d265a937a2_fim (by decide +kernel)

end BrLaw.Achados.Cac
