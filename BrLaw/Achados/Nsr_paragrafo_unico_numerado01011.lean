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

-- LO 703/2001 | nao_verificada | Art. 3 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
def par_isolado_405dae02b910e4d4_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_isolado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2001-05-10;703", sourceId := 19649644, snapshot := "txt/19649644.txt", sha256 := "6cb56854d659418f9317a8a3c6b2f424768347655efd8065538fa9c18de38b9c", trechoExato := "§1- Os valores da receita e despesa apresentadas no Projeto de Lei Orçamentária Anual", inicio := 2383, fim := 2468, linhaInicio := 60, linhaFim := 60, ponteiroJson := "" }]
theorem par_isolado_405dae02b910e4d4 : BrLaw.Evidencia.RegraSobreDadosExtraidos par_isolado_405dae02b910e4d4_evidencias (BrLaw.Regras.paragrafoNumeradoIsolado [100] [] = true) := by decide +kernel

-- LO 1432/2012 | verificada_no_kernel | Art. 2 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_4439a7ce9c5b56dc_c0 : String := "Art. 2º No caso de licenciamento por motivo de doença devidamente\ncomprovada por atestado médico, com prazo máximo de 15 (quinze) dias, o Prefeito, Vice-Prefeito e\n"
private def par_isolado_4439a7ce9c5b56dc_c1 : String := "secretários municipais perceberão seus vencimentos integrais e, após esse período, permanecendo a\n"
private def par_isolado_4439a7ce9c5b56dc_c2 : String := "causa do afastamento, será o mesmo encaminhado à perícia médica do Instituto Nacional de\n"
private def par_isolado_4439a7ce9c5b56dc_c3 : String := "Seguridade Social – INSS, para se habilitar ao recebimento do auxílio-doença, previsto no Regime\nGeral da Previdência Social.\n"
private def par_isolado_4439a7ce9c5b56dc_c4 : String := "                                    § 1º- Decorrido o período especificado no caput deste artigo, o\n"
private def par_isolado_4439a7ce9c5b56dc_c5 : String := "preenchimento do cargo a Prefeito Municipal caberá ao seu substituto legal, até o restabelecimento do\ntitular.\n"
private def par_isolado_4439a7ce9c5b56dc_c6 : String := "                      Art. 3º O subsídio mensal do Prefeito, Vice-Prefeito e secretários municipais"
def par_isolado_4439a7ce9c5b56dc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2012-03-28;1432", sourceId := 1234518695, snapshot := "txt/1234518695.txt", sha256 := "552f173ca78b0a71136dcd2800cd00d879968883dc270a8644678a4037311b54", trechoExato := "", inicio := 1155, fim := 1942, linhaInicio := 27, linhaFim := 36, ponteiroJson := "", trechoPartes := [par_isolado_4439a7ce9c5b56dc_c0, par_isolado_4439a7ce9c5b56dc_c1, par_isolado_4439a7ce9c5b56dc_c2, par_isolado_4439a7ce9c5b56dc_c3, par_isolado_4439a7ce9c5b56dc_c4, par_isolado_4439a7ce9c5b56dc_c5, par_isolado_4439a7ce9c5b56dc_c6] }
private def par_isolado_4439a7ce9c5b56dc_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 164, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem par_isolado_4439a7ce9c5b56dc_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_4439a7ce9c5b56dc_c0 = some (par_isolado_4439a7ce9c5b56dc_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4439a7ce9c5b56dc_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 262, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem par_isolado_4439a7ce9c5b56dc_p1 : BrLaw.Evidencia.escanearParte par_isolado_4439a7ce9c5b56dc_s0 par_isolado_4439a7ce9c5b56dc_c1 = some (par_isolado_4439a7ce9c5b56dc_s1, [(.texto, false)]) := by decide +kernel
private def par_isolado_4439a7ce9c5b56dc_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 351, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4439a7ce9c5b56dc_p2 : BrLaw.Evidencia.escanearParte par_isolado_4439a7ce9c5b56dc_s1 par_isolado_4439a7ce9c5b56dc_c2 = some (par_isolado_4439a7ce9c5b56dc_s2, [(.texto, false)]) := by decide +kernel
private def par_isolado_4439a7ce9c5b56dc_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 477, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4439a7ce9c5b56dc_p3 : BrLaw.Evidencia.escanearParte par_isolado_4439a7ce9c5b56dc_s2 par_isolado_4439a7ce9c5b56dc_c3 = some (par_isolado_4439a7ce9c5b56dc_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4439a7ce9c5b56dc_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 577, lineCount := 7, prevRefArt := true, prevRefSub := false }
private theorem par_isolado_4439a7ce9c5b56dc_p4 : BrLaw.Evidencia.escanearParte par_isolado_4439a7ce9c5b56dc_s3 par_isolado_4439a7ce9c5b56dc_c4 = some (par_isolado_4439a7ce9c5b56dc_s4, [(.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_isolado_4439a7ce9c5b56dc_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 688, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4439a7ce9c5b56dc_p5 : BrLaw.Evidencia.escanearParte par_isolado_4439a7ce9c5b56dc_s4 par_isolado_4439a7ce9c5b56dc_c5 = some (par_isolado_4439a7ce9c5b56dc_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4439a7ce9c5b56dc_f6 : List Char := [Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 80, Char.ofNat 45, Char.ofNat 101, Char.ofNat 99, Char.ofNat 105, Char.ofNat 86, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 100, Char.ofNat 237, Char.ofNat 115, Char.ofNat 98, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def par_isolado_4439a7ce9c5b56dc_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_4439a7ce9c5b56dc_f6 :: par_isolado_4439a7ce9c5b56dc_s5.curFragsRev, charCount := 787, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4439a7ce9c5b56dc_p6 : BrLaw.Evidencia.escanearParte par_isolado_4439a7ce9c5b56dc_s5 par_isolado_4439a7ce9c5b56dc_c6 = some (par_isolado_4439a7ce9c5b56dc_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_4439a7ce9c5b56dc_s5) (p := par_isolado_4439a7ce9c5b56dc_c6) (frag := par_isolado_4439a7ce9c5b56dc_f6) (n := 99) (by decide +kernel) rfl (by decide)
private theorem par_isolado_4439a7ce9c5b56dc_fim : BrLaw.Evidencia.finalizarScan par_isolado_4439a7ce9c5b56dc_s6 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem par_isolado_4439a7ce9c5b56dc : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_4439a7ce9c5b56dc_evidencia 200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4439a7ce9c5b56dc_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4439a7ce9c5b56dc_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4439a7ce9c5b56dc_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4439a7ce9c5b56dc_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4439a7ce9c5b56dc_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4439a7ce9c5b56dc_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4439a7ce9c5b56dc_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_4439a7ce9c5b56dc_s6))))))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_4439a7ce9c5b56dc_fim (by decide +kernel)

end BrLaw.Achados.Nsr
