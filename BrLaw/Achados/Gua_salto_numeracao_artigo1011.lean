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

-- LO 1814/2013 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 4
def salto_art_34beceb07edd7b6b_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-04-02;1814", sourceId := 46, snapshot := "txt/46.txt", sha256 := "55e0397bd1aed7ef79e202be1dfbfa043d7069663ba38ec52acf915acc6429ab", trechoExato := "Art. 1º, Fica aberto no Orçamento Fiscal (Lei Municipal 1.803 de", inicio := 552, fim := 616, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-04-02;1814", sourceId := 46, snapshot := "txt/46.txt", sha256 := "55e0397bd1aed7ef79e202be1dfbfa043d7069663ba38ec52acf915acc6429ab", trechoExato := "Art. 4º, Esta Lei entrará em vigor na data de sua publicação.", inicio := 11679, fim := 11740, linhaInicio := 398, linhaFim := 398, ponteiroJson := "" }]
theorem salto_art_34beceb07edd7b6b : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_34beceb07edd7b6b_evidencias ((BrLaw.saltos [100, 400]).contains (100, 400) = true) := by decide +kernel

-- LO 1626/2009 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 6
private def salto_art_c445ef008d3a3874_c0 : String := "Art. 1º, Fica alterado o anexo 2 - LDO 2009 — METAS FISICAS,\nreferenciado no art. 2º da Lei 1.586 de 01/07/2008, Capítulo I — Projetos e\n"
private def salto_art_c445ef008d3a3874_c1 : String := "Atividades, alterando na planilha do Órgão 02, Unidade 04, Função 06, Sub-função\n181, Programa 0009 e Projeto/Atividade 2.009, PRINCIPAIS METAS, a quantidade de\n"
private def salto_art_c445ef008d3a3874_c2 : String := "fardamento de 10 para 100, cuja especificação é adquirir fardamento completo para\nos servidores da Guarda Municipal.\n\nParágrafo Único: A redação da nova planilha com a alteração\n"
private def salto_art_c445ef008d3a3874_c3 : String := "prevista neste artigo corresponde ao ANEXO 2 — LDO 2009, em apenso.\n\nArt. 6º. Esta Lei entrará em vigor na data de sua publicação."
def salto_art_c445ef008d3a3874_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2009-04-30;1626", sourceId := 2546, snapshot := "txt/2546.txt", sha256 := "56d66cf781e833f737290d1780f8e85dbd8ea916cdba9a21207b0f5b7d428eb9", trechoExato := "", inicio := 337, fim := 943, linhaInicio := 13, linhaFim := 23, ponteiroJson := "", trechoPartes := [salto_art_c445ef008d3a3874_c0, salto_art_c445ef008d3a3874_c1, salto_art_c445ef008d3a3874_c2, salto_art_c445ef008d3a3874_c3] }
private def salto_art_c445ef008d3a3874_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 137, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_c445ef008d3a3874_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_c445ef008d3a3874_c0 = some (salto_art_c445ef008d3a3874_s0, [(.cabecalho .artigo 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_c445ef008d3a3874_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 298, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c445ef008d3a3874_p1 : BrLaw.Evidencia.escanearParte salto_art_c445ef008d3a3874_s0 salto_art_c445ef008d3a3874_c1 = some (salto_art_c445ef008d3a3874_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c445ef008d3a3874_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 476, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c445ef008d3a3874_p2 : BrLaw.Evidencia.escanearParte salto_art_c445ef008d3a3874_s1 salto_art_c445ef008d3a3874_c2 = some (salto_art_c445ef008d3a3874_s2, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def salto_art_c445ef008d3a3874_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 46, Char.ofNat 186, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 606, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c445ef008d3a3874_p3 : BrLaw.Evidencia.escanearParte salto_art_c445ef008d3a3874_s2 salto_art_c445ef008d3a3874_c3 = some (salto_art_c445ef008d3a3874_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_c445ef008d3a3874_fim : BrLaw.Evidencia.finalizarScan salto_art_c445ef008d3a3874_s3 = some (.cabecalho .artigo 600 false, false) := by decide +kernel
theorem salto_art_c445ef008d3a3874 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_c445ef008d3a3874_evidencia .artigo 100 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c445ef008d3a3874_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c445ef008d3a3874_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c445ef008d3a3874_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c445ef008d3a3874_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_c445ef008d3a3874_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_c445ef008d3a3874_fim (by decide +kernel)

end BrLaw.Achados.Gua
