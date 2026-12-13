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

-- LO 2025/2017 | verificada_no_kernel | Art. 22 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_0d10c4ddf3c097d7_c0 : String := "Art. 22  O candidato matriculado no curso de formação/capacitação \nserá nomeado na condição de ASPIRANTE, sem usar uniforme da GM, com vencimentos \n"
private def par_conf_0d10c4ddf3c097d7_c1 : String := "correspondentes a 80% (oitenta por cento) do valor inicial da Tabela de Vencimentos. \n§1º Sendo o candidato matriculado em curso de formação já servidor público deste  \n"
private def par_conf_0d10c4ddf3c097d7_c2 : String := "Município, ocupante de cargo em provimento efetivo diverso, fica garantido o afastamento \ndo seu cargo ou função, ressalvado o direito de optar pela percepção do vencimento e das \n"
private def par_conf_0d10c4ddf3c097d7_c3 : String := "vantagens do cargo efetivo. \n §2º No caso de não aprovação no Curso de formação/capacitação, o servidor afastado \n"
private def par_conf_0d10c4ddf3c097d7_c4 : String := "poderá retornar ao seu cargo de origem e, em não sendo este servidor, serão tomados os \n"
private def par_conf_0d10c4ddf3c097d7_c5 : String := "procedimentos legais cabíveis para a sua demissão do serviço público através do devido processo \nlegal. \n"
private def par_conf_0d10c4ddf3c097d7_c6 : String := "§3º O candidato matriculado no Curso de Formação da Guarda Municipal e dele desistente, \n"
private def par_conf_0d10c4ddf3c097d7_c7 : String := "terá que reembolsar aos cofres públicos municipais, o auxílio financeiro percebido, dentro do prazo \n"
private def par_conf_0d10c4ddf3c097d7_c8 : String := "de 30 dias, contados a partir da data de sua desistência, exceto nas hipóteses de caso fortuito ou \nmotivo de força maior. \n"
private def par_conf_0d10c4ddf3c097d7_c9 : String := "§4º O auxílio financeiro será igualmente devolvido aos cofres públicos, na forma do \nparágrafo anterior, no caso do aluno ser desclassificado no caso do inc. I do art. 23 bem como não \n"
private def par_conf_0d10c4ddf3c097d7_c10 : String := "atinja aproveitamento superior a 50% na disciplina.  \n§5º. A devolução do auxílio financeiro percebido também será obrigatória, no caso de \n"
private def par_conf_0d10c4ddf3c097d7_c11 : String := "aprovado o candidato no curso de formação e nomeado, não se apresentar para tomar posse e \n"
private def par_conf_0d10c4ddf3c097d7_c12 : String := "exercício do cargo, excetuando-se igualmente, situações decorrentes de caso fortuito ou motivo de \nforça maior. \n"
private def par_conf_0d10c4ddf3c097d7_c13 : String := "Parágrafo Único. Os casos fortuitos ou motivos de força maior serão analisados e deliberados \n"
private def par_conf_0d10c4ddf3c097d7_c14 : String := "pela autoridade competente pertencente à Secretaria Municipal de Segurança Pública e/ou Chefe \ndo Poder Executivo Municipal."
def par_conf_0d10c4ddf3c097d7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "txt/275.txt", sha256 := "0c396936ca6f4583412016d4258d5dfc58b52bd40368291ccec3aa3e3bc24408", trechoExato := "", inicio := 14738, fim := 16603, linhaInicio := 259, linhaFim := 283, ponteiroJson := "", trechoPartes := [par_conf_0d10c4ddf3c097d7_c0, par_conf_0d10c4ddf3c097d7_c1, par_conf_0d10c4ddf3c097d7_c2, par_conf_0d10c4ddf3c097d7_c3, par_conf_0d10c4ddf3c097d7_c4, par_conf_0d10c4ddf3c097d7_c5, par_conf_0d10c4ddf3c097d7_c6, par_conf_0d10c4ddf3c097d7_c7, par_conf_0d10c4ddf3c097d7_c8, par_conf_0d10c4ddf3c097d7_c9, par_conf_0d10c4ddf3c097d7_c10, par_conf_0d10c4ddf3c097d7_c11, par_conf_0d10c4ddf3c097d7_c12, par_conf_0d10c4ddf3c097d7_c13, par_conf_0d10c4ddf3c097d7_c14] }
private def par_conf_0d10c4ddf3c097d7_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 148, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_0d10c4ddf3c097d7_c0 = some (par_conf_0d10c4ddf3c097d7_s0, [(.cabecalho .artigo 2200 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 317, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p1 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s0 par_conf_0d10c4ddf3c097d7_c1 = some (par_conf_0d10c4ddf3c097d7_s1, [(.texto, false), (.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 497, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p2 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s1 par_conf_0d10c4ddf3c097d7_c2 = some (par_conf_0d10c4ddf3c097d7_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 611, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p3 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s2 par_conf_0d10c4ddf3c097d7_c3 = some (par_conf_0d10c4ddf3c097d7_s3, [(.texto, false), (.cabecalho .paragrafo 200 false, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 699, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p4 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s3 par_conf_0d10c4ddf3c097d7_c4 = some (par_conf_0d10c4ddf3c097d7_s4, [(.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 804, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p5 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s4 par_conf_0d10c4ddf3c097d7_c5 = some (par_conf_0d10c4ddf3c097d7_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 893, lineCount := 12, prevRefArt := true, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p6 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s5 par_conf_0d10c4ddf3c097d7_c6 = some (par_conf_0d10c4ddf3c097d7_s6, [(.cabecalho .paragrafo 300 false, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 994, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p7 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s6 par_conf_0d10c4ddf3c097d7_c7 = some (par_conf_0d10c4ddf3c097d7_s7, [(.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1118, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p8 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s7 par_conf_0d10c4ddf3c097d7_c8 = some (par_conf_0d10c4ddf3c097d7_s8, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1303, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p9 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s8 par_conf_0d10c4ddf3c097d7_c9 = some (par_conf_0d10c4ddf3c097d7_s9, [(.cabecalho .paragrafo 400 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1443, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p10 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s9 par_conf_0d10c4ddf3c097d7_c10 = some (par_conf_0d10c4ddf3c097d7_s10, [(.texto, false), (.cabecalho .paragrafo 500 false, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1534, lineCount := 20, prevRefArt := true, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p11 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s10 par_conf_0d10c4ddf3c097d7_c11 = some (par_conf_0d10c4ddf3c097d7_s11, [(.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1647, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p12 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s11 par_conf_0d10c4ddf3c097d7_c12 = some (par_conf_0d10c4ddf3c097d7_s12, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s13 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1741, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p13 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s12 par_conf_0d10c4ddf3c097d7_c13 = some (par_conf_0d10c4ddf3c097d7_s13, [(.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def par_conf_0d10c4ddf3c097d7_s14 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100]], charCount := 1865, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem par_conf_0d10c4ddf3c097d7_p14 : BrLaw.Evidencia.escanearParte par_conf_0d10c4ddf3c097d7_s13 par_conf_0d10c4ddf3c097d7_c14 = some (par_conf_0d10c4ddf3c097d7_s14, [(.texto, false)]) := by decide +kernel
private theorem par_conf_0d10c4ddf3c097d7_fim : BrLaw.Evidencia.finalizarScan par_conf_0d10c4ddf3c097d7_s14 = some (.texto, false) := by decide +kernel
theorem par_conf_0d10c4ddf3c097d7 : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_0d10c4ddf3c097d7_evidencia [1, 100, 200, 300, 400, 500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p12 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p13 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_0d10c4ddf3c097d7_p14 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_0d10c4ddf3c097d7_s14))))))))))))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_0d10c4ddf3c097d7_fim (by decide +kernel)

end BrLaw.Achados.Gua
