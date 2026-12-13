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

-- LO 4384/2011 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 6
private def salto_art_189f3a1d09654568_c0 : String := "Art. 2° - As despesas decorrentes das desapropriações e indenização,\nincluindo as referentes à lavratura de escrituras e registros e Certidões Negativas,\n"
private def salto_art_189f3a1d09654568_c1 : String := "referentes aos bens recebidos pelo Município correrão por conta de dotação própria\nconstante do orçamento do presente exercício, enquanto que as despesas referentes ao\n"
private def salto_art_189f3a1d09654568_c2 : String := "bem recebido pelos particulares, inclusive impostos, correrão às expensas dos mesmos.\n               Art. 6º - Esta Lei entra em vigor na data de sua publicação, revogando-se"
def salto_art_189f3a1d09654568_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2011-12-13;4384", sourceId := 1526, snapshot := "txt/1526.txt", sha256 := "4f783bbf1c5e3028b62ab5e371dd78fbb759a03ad50a530358217229e56c9fca", trechoExato := "", inicio := 1252, fim := 1748, linhaInicio := 22, linhaFim := 27, ponteiroJson := "", trechoPartes := [salto_art_189f3a1d09654568_c0, salto_art_189f3a1d09654568_c1, salto_art_189f3a1d09654568_c2] }
private def salto_art_189f3a1d09654568_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_189f3a1d09654568_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_189f3a1d09654568_c0 = some (salto_art_189f3a1d09654568_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_189f3a1d09654568_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 322, lineCount := 4, prevRefArt := true, prevRefSub := true }
private theorem salto_art_189f3a1d09654568_p1 : BrLaw.Evidencia.escanearParte salto_art_189f3a1d09654568_s0 salto_art_189f3a1d09654568_c1 = some (salto_art_189f3a1d09654568_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_189f3a1d09654568_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 115, Char.ofNat 45, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 103, Char.ofNat 111, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 186, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 496, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_189f3a1d09654568_p2 : BrLaw.Evidencia.escanearParte salto_art_189f3a1d09654568_s1 salto_art_189f3a1d09654568_c2 = some (salto_art_189f3a1d09654568_s2, [(.texto, false)]) := by decide +kernel
private theorem salto_art_189f3a1d09654568_fim : BrLaw.Evidencia.finalizarScan salto_art_189f3a1d09654568_s2 = some (.cabecalho .artigo 600 false, false) := by decide +kernel
theorem salto_art_189f3a1d09654568 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_189f3a1d09654568_evidencia .artigo 200 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_189f3a1d09654568_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_189f3a1d09654568_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_189f3a1d09654568_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_189f3a1d09654568_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_189f3a1d09654568_fim (by decide +kernel)

end BrLaw.Achados.Mcr
