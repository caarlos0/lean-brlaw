import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1538/2008 | verificada_no_kernel | Salto na numeração de artigos: Art. 15 seguido de Art. 17
private def salto_art_14b0283b0c9ee411_c0 : String := "Art. 15. Fica alterado o anexo I - da Lei 1530/2007 de 13/12/2007, PPA 2006-2009 —\n"
private def salto_art_14b0283b0c9ee411_c1 : String := "Relação de Programas e Ações para o quadriênio 2006 a 2009, referenciado no art. 3º da Lei 1.530/2007, alterando\n"
private def salto_art_14b0283b0c9ee411_c2 : String := "na planilha do Órgão 13, Unidade 03, Função 26, Sub-função 782, Programa 0053 e Projeto/Atividade 1025,\n"
private def salto_art_14b0283b0c9ee411_c3 : String := "PRINCIPAIS METAS, o item 01 cuja especificação passará ser - Adquirir máquina pesada com recursos de\n"
private def salto_art_14b0283b0c9ee411_c4 : String := "financiamento da SEDU e Agência de Fomento do Estado do Paraná, sendo a unidade a máquina e a quantidade 02.\n\n"
private def salto_art_14b0283b0c9ee411_c5 : String := "Parágrafo Único: A redação da nova planilha com a alteração prevista neste artigo\ncorresponde ao ANEXO P desta lei.\n\nArt. 17. Esta Lei entrará em vigor na data d publicação."
def salto_art_14b0283b0c9ee411_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-03-13;1538", sourceId := 2463, snapshot := "txt/2463.txt", sha256 := "6084882ef33e923ccac16cafeae5455bdd7a5225a858ccb932f5c1d26bdda51f", trechoExato := "", inicio := 11922, fim := 12606, linhaInicio := 190, linhaFim := 199, ponteiroJson := "", trechoPartes := [salto_art_14b0283b0c9ee411_c0, salto_art_14b0283b0c9ee411_c1, salto_art_14b0283b0c9ee411_c2, salto_art_14b0283b0c9ee411_c3, salto_art_14b0283b0c9ee411_c4, salto_art_14b0283b0c9ee411_c5] }
private def salto_art_14b0283b0c9ee411_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 83, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem salto_art_14b0283b0c9ee411_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_14b0283b0c9ee411_c0 = some (salto_art_14b0283b0c9ee411_s0, [(.cabecalho .artigo 1500 false, false)]) := by decide +kernel
private def salto_art_14b0283b0c9ee411_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 196, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_14b0283b0c9ee411_p1 : BrLaw.Evidencia.escanearParte salto_art_14b0283b0c9ee411_s0 salto_art_14b0283b0c9ee411_c1 = some (salto_art_14b0283b0c9ee411_s1, [(.texto, false)]) := by decide +kernel
private def salto_art_14b0283b0c9ee411_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 300, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem salto_art_14b0283b0c9ee411_p2 : BrLaw.Evidencia.escanearParte salto_art_14b0283b0c9ee411_s1 salto_art_14b0283b0c9ee411_c2 = some (salto_art_14b0283b0c9ee411_s2, [(.texto, false)]) := by decide +kernel
private def salto_art_14b0283b0c9ee411_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 401, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_14b0283b0c9ee411_p3 : BrLaw.Evidencia.escanearParte salto_art_14b0283b0c9ee411_s2 salto_art_14b0283b0c9ee411_c3 = some (salto_art_14b0283b0c9ee411_s3, [(.texto, false)]) := by decide +kernel
private def salto_art_14b0283b0c9ee411_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 511, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_14b0283b0c9ee411_p4 : BrLaw.Evidencia.escanearParte salto_art_14b0283b0c9ee411_s3 salto_art_14b0283b0c9ee411_c4 = some (salto_art_14b0283b0c9ee411_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_14b0283b0c9ee411_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 46, Char.ofNat 55, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 684, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_art_14b0283b0c9ee411_p5 : BrLaw.Evidencia.escanearParte salto_art_14b0283b0c9ee411_s4 salto_art_14b0283b0c9ee411_c5 = some (salto_art_14b0283b0c9ee411_s5, [(.cabecalho .paragrafo 1 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_14b0283b0c9ee411_fim : BrLaw.Evidencia.finalizarScan salto_art_14b0283b0c9ee411_s5 = some (.cabecalho .artigo 1700 false, false) := by decide +kernel
theorem salto_art_14b0283b0c9ee411 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_14b0283b0c9ee411_evidencia .artigo 1500 1700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_14b0283b0c9ee411_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_14b0283b0c9ee411_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_14b0283b0c9ee411_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_14b0283b0c9ee411_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_14b0283b0c9ee411_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_14b0283b0c9ee411_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_14b0283b0c9ee411_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_14b0283b0c9ee411_fim (by decide +kernel)

end BrLaw.Achados.Gua
