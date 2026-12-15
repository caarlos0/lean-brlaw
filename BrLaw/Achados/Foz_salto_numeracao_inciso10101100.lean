import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 3792/2011 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: IV seguido de VI
private def salto_inc_9a01a2cb04c906be_c0 : String := "IV - 01 (um) representante da Associação Brasileira de Bares e Restaurantes PR —\nABRASEL;\n\nV-01 (um) representante do Sindicato de Hotéis, Restaurantes, Bares e Similares de Foz do\n"
private def salto_inc_9a01a2cb04c906be_c1 : String := "Iguaçu — SINDIHOTEIS;\n\nVI- 01 (um) representante do Convention & Visitors Bureau."
def salto_inc_9a01a2cb04c906be_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2011-03-11;3792", sourceId := 3456, snapshot := "txt/3456.txt", sha256 := "7beeabbf063b7d0e19fef544eeada29d2c684af0e8500a5fdcd0eda73f3ba12d", trechoExato := "", inicio := 1297, fim := 1559, linhaInicio := 34, linhaFim := 40, ponteiroJson := "", trechoPartes := [salto_inc_9a01a2cb04c906be_c0, salto_inc_9a01a2cb04c906be_c1] }
private def salto_inc_9a01a2cb04c906be_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 4, prevRefArt := true, prevRefSub := true }
private theorem salto_inc_9a01a2cb04c906be_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_9a01a2cb04c906be_c0 = some (salto_inc_9a01a2cb04c906be_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_9a01a2cb04c906be_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 117, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 117, Char.ofNat 66, Char.ofNat 32, Char.ofNat 115, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 115, Char.ofNat 105, Char.ofNat 86, Char.ofNat 32, Char.ofNat 38, Char.ofNat 32, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 41, Char.ofNat 109, Char.ofNat 117, Char.ofNat 40, Char.ofNat 32, Char.ofNat 49, Char.ofNat 48, Char.ofNat 32, Char.ofNat 45, Char.ofNat 73, Char.ofNat 86]], charCount := 262, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9a01a2cb04c906be_p1 : BrLaw.Evidencia.escanearParte salto_inc_9a01a2cb04c906be_s0 salto_inc_9a01a2cb04c906be_c1 = some (salto_inc_9a01a2cb04c906be_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_9a01a2cb04c906be_fim : BrLaw.Evidencia.finalizarScan salto_inc_9a01a2cb04c906be_s1 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_9a01a2cb04c906be : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9a01a2cb04c906be_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9a01a2cb04c906be_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9a01a2cb04c906be_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_9a01a2cb04c906be_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_9a01a2cb04c906be_fim (by decide +kernel)

-- LO 3961/2012 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_cea6f955475c37f4_c0 : String := "II - Acordante — AE: órgãos, autarquias, fundações ou unidades administrativas do Poder\nExecutivo, hierarquicamente superior ao acordado, responsável pela instituição, acompanhamento\n"
private def salto_inc_cea6f955475c37f4_c1 : String := "e pelo controle dos resultados e, no que couber, pelo provimento dos recursos e meios necessários\nao atingimento das metas pactuadas no Acordo de Metas assinado junto ao Chefe do Poder\n"
private def salto_inc_cea6f955475c37f4_c2 : String := "Executivo.\n\nHI - Acordado — AO: Servidores lotados nos órgãos, autarquias, fundações ou unidades\n"
private def salto_inc_cea6f955475c37f4_c3 : String := "administrativas, em efetivo exercício, que tenham firmado o Acordo de Metas, hierarquicamente\nsubordinados ou vinculados ao acordante, comprometidos com a obtenção dos resultados\n"
private def salto_inc_cea6f955475c37f4_c4 : String := "pactuados e responsável pela execução das ações e medidas necessárias para sua obtenção.\n\nIV - Período Avaliatório - PA: período em que irá vigorar o Acordo de Metas, ou seja, o"
def salto_inc_cea6f955475c37f4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2012-04-10;3961", sourceId := 2618, snapshot := "txt/2618.txt", sha256 := "9713b73d0ff7de47b62080b8045e27847bf7ea559fba8f4f4a94f67ecf7f5ba7", trechoExato := "", inicio := 2051, fim := 2872, linhaInicio := 57, linhaFim := 68, ponteiroJson := "", trechoPartes := [salto_inc_cea6f955475c37f4_c0, salto_inc_cea6f955475c37f4_c1, salto_inc_cea6f955475c37f4_c2, salto_inc_cea6f955475c37f4_c3, salto_inc_cea6f955475c37f4_c4] }
private def salto_inc_cea6f955475c37f4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cea6f955475c37f4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_cea6f955475c37f4_c0 = some (salto_inc_cea6f955475c37f4_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_cea6f955475c37f4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 368, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cea6f955475c37f4_p1 : BrLaw.Evidencia.escanearParte salto_inc_cea6f955475c37f4_s0 salto_inc_cea6f955475c37f4_c1 = some (salto_inc_cea6f955475c37f4_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_cea6f955475c37f4_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 465, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cea6f955475c37f4_p2 : BrLaw.Evidencia.escanearParte salto_inc_cea6f955475c37f4_s1 salto_inc_cea6f955475c37f4_c2 = some (salto_inc_cea6f955475c37f4_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_cea6f955475c37f4_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 644, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cea6f955475c37f4_p3 : BrLaw.Evidencia.escanearParte salto_inc_cea6f955475c37f4_s2 salto_inc_cea6f955475c37f4_c3 = some (salto_inc_cea6f955475c37f4_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_cea6f955475c37f4_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 106, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 77, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 111, Char.ofNat 237, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 58, Char.ofNat 65, Char.ofNat 80, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 243, Char.ofNat 116, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 111, Char.ofNat 237, Char.ofNat 114, Char.ofNat 101, Char.ofNat 80, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 821, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cea6f955475c37f4_p4 : BrLaw.Evidencia.escanearParte salto_inc_cea6f955475c37f4_s3 salto_inc_cea6f955475c37f4_c4 = some (salto_inc_cea6f955475c37f4_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_cea6f955475c37f4_fim : BrLaw.Evidencia.finalizarScan salto_inc_cea6f955475c37f4_s4 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_cea6f955475c37f4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_cea6f955475c37f4_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cea6f955475c37f4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cea6f955475c37f4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cea6f955475c37f4_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cea6f955475c37f4_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cea6f955475c37f4_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_cea6f955475c37f4_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_cea6f955475c37f4_fim (by decide +kernel)

end BrLaw.Achados.Foz
