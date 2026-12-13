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

-- LO 4867/2016 | verificada_no_kernel | Art. 24 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_e81f3de198750bc3_c0 : String := "Art. 24. Os projetos e atividades priorizados na Lei Orçamentária com\ndotações vinculadas a fontes de recursos oriundos de transferências voluntárias,\n"
private def par_conf_e81f3de198750bc3_c1 : String := "operações de crédito, alienação de bens e outros extraordinários, só serão\nexecutados e utilizados a qualquer título, se ocorrer ou estiver garantido o seu ingresso\n"
private def par_conf_e81f3de198750bc3_c2 : String := "no fluxo de caixa respeltando ainda o montante ingressado ou garantido (Art. 8°.\nparágrafo único e Art. 50. inciso 1, da LRF).\n"
private def par_conf_e81f3de198750bc3_c3 : String := "§ 1º O excesso de arrecadação de que trata o Art. 43, § 3° da Lei\nFederal n° 4.320, de 17 de Março de 1964 será apurado em cada fonte de recursos\n"
private def par_conf_e81f3de198750bc3_c4 : String := "para fins de abertura de créditos adicionais suplementares e especiais, conforme\nexigência contida nos Art. 8°, parágrafo único e Art. 50, inciso I, da LRF.\n"
private def par_conf_e81f3de198750bc3_c5 : String := "§ 2° Na Lei Orçamentária Anual os Orçamentos da Receita e da\nDespesa identificarão com codificação adequada cada uma das fontes de recursos,\n"
private def par_conf_e81f3de198750bc3_c6 : String := "de forma que o contrale da execução observe o disposto no capuf deste artigo (Art.\n8°, parágrafo único e art. 50, inciso (, da LRF).\n(segue 11. D8)\n\n"
private def par_conf_e81f3de198750bc3_c7 : String := "MUNICÍPIO DE MARECHAL CÂNDIDO RONDON\nESTADO DO PARANA\n(Lein° 4.867. de 13/07/2016 - Fs.C8)"
def par_conf_e81f3de198750bc3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2016-07-13;4867", sourceId := 1965, snapshot := "txt/1965.txt", sha256 := "2cdb2c8cf0bd457591dfbf7307c5ea2d19ee148138484d59eb3a93a79d8f428e", trechoExato := "", inicio := 15115, fim := 16241, linhaInicio := 289, linhaFim := 307, ponteiroJson := "", trechoPartes := [par_conf_e81f3de198750bc3_c0, par_conf_e81f3de198750bc3_c1, par_conf_e81f3de198750bc3_c2, par_conf_e81f3de198750bc3_c3, par_conf_e81f3de198750bc3_c4, par_conf_e81f3de198750bc3_c5, par_conf_e81f3de198750bc3_c6, par_conf_e81f3de198750bc3_c7] }
private def par_conf_e81f3de198750bc3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_e81f3de198750bc3_c0 = some (par_conf_e81f3de198750bc3_s0, [(.cabecalho .artigo 2400 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_e81f3de198750bc3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 316, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p1 : BrLaw.Evidencia.escanearParte par_conf_e81f3de198750bc3_s0 par_conf_e81f3de198750bc3_c1 = some (par_conf_e81f3de198750bc3_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_e81f3de198750bc3_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 443, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p2 : BrLaw.Evidencia.escanearParte par_conf_e81f3de198750bc3_s1 par_conf_e81f3de198750bc3_c2 = some (par_conf_e81f3de198750bc3_s2, [(.texto, false), (.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def par_conf_e81f3de198750bc3_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 589, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p3 : BrLaw.Evidencia.escanearParte par_conf_e81f3de198750bc3_s2 par_conf_e81f3de198750bc3_c3 = some (par_conf_e81f3de198750bc3_s3, [(.cabecalho .paragrafo 100 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_e81f3de198750bc3_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 746, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p4 : BrLaw.Evidencia.escanearParte par_conf_e81f3de198750bc3_s3 par_conf_e81f3de198750bc3_c4 = some (par_conf_e81f3de198750bc3_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_e81f3de198750bc3_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 887, lineCount := 12, prevRefArt := true, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p5 : BrLaw.Evidencia.escanearParte par_conf_e81f3de198750bc3_s4 par_conf_e81f3de198750bc3_c5 = some (par_conf_e81f3de198750bc3_s5, [(.cabecalho .paragrafo 200 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_e81f3de198750bc3_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1036, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p6 : BrLaw.Evidencia.escanearParte par_conf_e81f3de198750bc3_s5 par_conf_e81f3de198750bc3_c6 = some (par_conf_e81f3de198750bc3_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_e81f3de198750bc3_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 41, Char.ofNat 56, Char.ofNat 67, Char.ofNat 46, Char.ofNat 115, Char.ofNat 70, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 54, Char.ofNat 49, Char.ofNat 48, Char.ofNat 50, Char.ofNat 47, Char.ofNat 55, Char.ofNat 48, Char.ofNat 47, Char.ofNat 51, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 46, Char.ofNat 55, Char.ofNat 54, Char.ofNat 56, Char.ofNat 46, Char.ofNat 52, Char.ofNat 32, Char.ofNat 176, Char.ofNat 110, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 40]], charCount := 1126, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem par_conf_e81f3de198750bc3_p7 : BrLaw.Evidencia.escanearParte par_conf_e81f3de198750bc3_s6 par_conf_e81f3de198750bc3_c7 = some (par_conf_e81f3de198750bc3_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem par_conf_e81f3de198750bc3_fim : BrLaw.Evidencia.finalizarScan par_conf_e81f3de198750bc3_s7 = some (.texto, false) := by decide +kernel
theorem par_conf_e81f3de198750bc3 : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_e81f3de198750bc3_evidencia [1, 100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_e81f3de198750bc3_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_e81f3de198750bc3_s7)))))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_e81f3de198750bc3_fim (by decide +kernel)

end BrLaw.Achados.Mcr
