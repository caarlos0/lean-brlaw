import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LO 5023/2018 | verificada_no_kernel | Salto na numeração de artigos: Art. 23 seguido de Art. 25
private def salto_art_b6c347a488d7ee90_c0 : String := "Art. 23. Para o adequado e ininterrupto funcionamento do Conselho\n"
private def salto_art_b6c347a488d7ee90_c1 : String := "Municipal deverá oferecer estrutura física, equipamentos, materiais de expediente e  Municipal dos Direitos da Criança e do Adolescente - CMDCA, o Poder Executivo\n"
private def salto_art_b6c347a488d7ee90_c2 : String := "funcionários do quadro do Município de Marechal Cândido Rondon.\n"
private def salto_art_b6c347a488d7ee90_c3 : String := "necessários ao funcionamento regular e ininterrupto do Conselho Municipal dos Direitos  Art. 24. Constará da Lei Orçamentária Municipal a previsão dos recursos\n"
private def salto_art_b6c347a488d7ee90_c4 : String := "da Criança e do Adolescente - CMDCA, observado o princípio constitucional da\nprioridade absoluta à criança e ao adolescente, nos moldes do previsto no art. 4°, caput\n"
private def salto_art_b6c347a488d7ee90_c5 : String := "e par. único, da Lei Federal n° 8.069/90 e art. 227, caput, da Constituição Federal.\nCAPITULO III\nDO FUNDO MUNICIPAL DA INFÂNCIA E ADOLESCÊNCIA - FIA\nSeção l\n"
private def salto_art_b6c347a488d7ee90_c6 : String := "Da Criação e Natureza do Fundo\nArt. 25. Fica criado o Fundo Municipal da Infância e Adolescência - FIA, que"
def salto_art_b6c347a488d7ee90_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2018-03-16;5023", sourceId := 9326, snapshot := "txt/9326.txt", sha256 := "1e3e54eb001b90c1edae13da5a30a0c1fcbb67cff661b07400591f627acf8870", trechoExato := "", inicio := 23999, fim := 24883, linhaInicio := 389, linhaFim := 400, ponteiroJson := "", trechoPartes := [salto_art_b6c347a488d7ee90_c0, salto_art_b6c347a488d7ee90_c1, salto_art_b6c347a488d7ee90_c2, salto_art_b6c347a488d7ee90_c3, salto_art_b6c347a488d7ee90_c4, salto_art_b6c347a488d7ee90_c5, salto_art_b6c347a488d7ee90_c6] }
private def salto_art_b6c347a488d7ee90_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 66, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b6c347a488d7ee90_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_b6c347a488d7ee90_c0 = some (salto_art_b6c347a488d7ee90_s0, [(.cabecalho .artigo 2300 false, false)]) := by decide +kernel
private def salto_art_b6c347a488d7ee90_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 229, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b6c347a488d7ee90_p1 : BrLaw.Evidencia.escanearParte salto_art_b6c347a488d7ee90_s0 salto_art_b6c347a488d7ee90_c1 = some (salto_art_b6c347a488d7ee90_s1, [(.texto, false)]) := by decide +kernel
private def salto_art_b6c347a488d7ee90_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 293, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b6c347a488d7ee90_p2 : BrLaw.Evidencia.escanearParte salto_art_b6c347a488d7ee90_s1 salto_art_b6c347a488d7ee90_c2 = some (salto_art_b6c347a488d7ee90_s2, [(.texto, false)]) := by decide +kernel
private def salto_art_b6c347a488d7ee90_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 453, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b6c347a488d7ee90_p3 : BrLaw.Evidencia.escanearParte salto_art_b6c347a488d7ee90_s2 salto_art_b6c347a488d7ee90_c3 = some (salto_art_b6c347a488d7ee90_s3, [(.texto, false)]) := by decide +kernel
private def salto_art_b6c347a488d7ee90_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 619, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b6c347a488d7ee90_p4 : BrLaw.Evidencia.escanearParte salto_art_b6c347a488d7ee90_s3 salto_art_b6c347a488d7ee90_c4 = some (salto_art_b6c347a488d7ee90_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_b6c347a488d7ee90_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 777, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b6c347a488d7ee90_p5 : BrLaw.Evidencia.escanearParte salto_art_b6c347a488d7ee90_s4 salto_art_b6c347a488d7ee90_c5 = some (salto_art_b6c347a488d7ee90_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_b6c347a488d7ee90_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 44, Char.ofNat 65, Char.ofNat 73, Char.ofNat 70, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 100, Char.ofNat 65, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 226, Char.ofNat 102, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 117, Char.ofNat 70, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 46, Char.ofNat 53, Char.ofNat 50, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 884, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b6c347a488d7ee90_p6 : BrLaw.Evidencia.escanearParte salto_art_b6c347a488d7ee90_s5 salto_art_b6c347a488d7ee90_c6 = some (salto_art_b6c347a488d7ee90_s6, [(.texto, false)]) := by decide +kernel
private theorem salto_art_b6c347a488d7ee90_fim : BrLaw.Evidencia.finalizarScan salto_art_b6c347a488d7ee90_s6 = some (.cabecalho .artigo 2500 false, false) := by decide +kernel
theorem salto_art_b6c347a488d7ee90 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_b6c347a488d7ee90_evidencia .artigo 2300 2500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b6c347a488d7ee90_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b6c347a488d7ee90_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b6c347a488d7ee90_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b6c347a488d7ee90_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b6c347a488d7ee90_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b6c347a488d7ee90_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b6c347a488d7ee90_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_b6c347a488d7ee90_s6))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_b6c347a488d7ee90_fim (by decide +kernel)

-- LO 4412/2012 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 6
private def salto_art_e18803f8599cb7b4_c0 : String := "Art. 2 ｰ - As despesas decorrentes das desapropria鋏es e indeniza鈬\no, incluindo as referentes ・lavratura de escrituras e registros e Certid s Negativas,\n"
private def salto_art_e18803f8599cb7b4_c1 : String := "referentes aos bens recebidos pelo Munic厓io correr縊 por conta de dota鈬o pr ria\nconstante do or軋mento do presente exerc兤io, enquanto que as despesas referentes\n"
private def salto_art_e18803f8599cb7b4_c2 : String := "ao bem recebido pelos particulares, inclusive impostos, correr縊 灣 expensas dos\nmesmos.\n               Art. 6 ｺ - Esta Lei entra em vigor na data de sua publica鈬o."
def salto_art_e18803f8599cb7b4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2012-03-20;4412", sourceId := 1400, snapshot := "txt/1400.txt", sha256 := "99a342b368f5370dd2704fa7a2d853291fb4356049f7ebcd45e12853973cb4aa", trechoExato := "", inicio := 1151, fim := 1624, linhaInicio := 17, linhaFim := 23, ponteiroJson := "", trechoPartes := [salto_art_e18803f8599cb7b4_c0, salto_art_e18803f8599cb7b4_c1, salto_art_e18803f8599cb7b4_c2] }
private def salto_art_e18803f8599cb7b4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 152, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_e18803f8599cb7b4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_e18803f8599cb7b4_c0 = some (salto_art_e18803f8599cb7b4_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_e18803f8599cb7b4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 311, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e18803f8599cb7b4_p1 : BrLaw.Evidencia.escanearParte salto_art_e18803f8599cb7b4_s0 salto_art_e18803f8599cb7b4_c1 = some (salto_art_e18803f8599cb7b4_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e18803f8599cb7b4_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 37420, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 65402, Char.ofNat 32, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 473, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e18803f8599cb7b4_p2 : BrLaw.Evidencia.escanearParte salto_art_e18803f8599cb7b4_s1 salto_art_e18803f8599cb7b4_c2 = some (salto_art_e18803f8599cb7b4_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_e18803f8599cb7b4_fim : BrLaw.Evidencia.finalizarScan salto_art_e18803f8599cb7b4_s2 = some (.cabecalho .artigo 600 false, false) := by decide +kernel
theorem salto_art_e18803f8599cb7b4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_e18803f8599cb7b4_evidencia .artigo 200 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e18803f8599cb7b4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e18803f8599cb7b4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e18803f8599cb7b4_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_e18803f8599cb7b4_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_e18803f8599cb7b4_fim (by decide +kernel)

end BrLaw.Achados.Mcr
