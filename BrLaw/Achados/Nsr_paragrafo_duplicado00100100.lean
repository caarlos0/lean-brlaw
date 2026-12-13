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

-- LO 1580/2013 | verificada_no_kernel | Parágrafo duplicado em Art. 25: § 1º, § 2º
private def par_dup_b1c5c85b74c59f64_c0 : String := "§ 1º  A limitação dos empenhos de que trata o artigo anterior será feita \nde forma proporcional sobre todos os itens. \n"
private def par_dup_b1c5c85b74c59f64_c1 : String := "§ 2º  O executivo expedira ato determinando índice de redução de \nempenhos sobre os itens definidos no artigo anterior, alem de determinar dentre cada \n"
private def par_dup_b1c5c85b74c59f64_c2 : String := "um, os subitens que serão deduzidos; \n§ 3º  Não será objeto de limitação de empenhos: \n \na) as de pessoal e seus encargos patronais; \nb) ao pagamento dos serviços da dívida; \n"
private def par_dup_b1c5c85b74c59f64_c3 : String := "c) as despesas que constituem obrigações constitucionais e legais do \nMunicípio (Saúde, Educação, Assistência Social, precatórios e serviços de utilidade \npública); \n"
private def par_dup_b1c5c85b74c59f64_c4 : String := "d) as decorrentes de convênios, acordo e ajustes firmados com o Governo \nFederal e Estadual; \ne) das obras em andamento. \n \n II – vedação de empenhos que se destinem a: \n"
private def par_dup_b1c5c85b74c59f64_c5 : String := "a) inicio de obras e instalações, inclusive as destinadas à conservação e \nadaptação de bens imóveis; \nb) aquisição de bens imóveis por compra, desapropriação ou dação; \n"
private def par_dup_b1c5c85b74c59f64_c6 : String := "c) aquisição de equipamentos e material permanente, exceto destinado \nàs atividades que constituem obrigações constitucionais; \n"
private def par_dup_b1c5c85b74c59f64_c7 : String := "d) abertura de créditos especiais que envolvam recursos próprios; \ne) demais despesas que poderão ser evitadas que não venham causar \nimplicações de ordem legal. \n \n"
private def par_dup_b1c5c85b74c59f64_c8 : String := "§ 1º  As hipóteses indicadas nas alíneas “a” e “d” do inciso II deste artigo \nsão meramente indicativas, cabendo ao ordenador da despesa decidir sobre aquelas \n"
private def par_dup_b1c5c85b74c59f64_c9 : String := "cuja vedação cause menos impacto à população e ao funcionamento de atividades e \nprojetos em execução. \n§ 2º No caso de restabelecimento da receita prevista ou do cumprimento "
def par_dup_b1c5c85b74c59f64_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2013-10-23;1580", sourceId := 357590306, snapshot := "txt/357590306.txt", sha256 := "92140061e818c79f70ddff0ae2d42f210534e4ff5456d457712f2d25e6aff500", trechoExato := "", inicio := 19726, fim := 21306, linhaInicio := 407, linhaFim := 437, ponteiroJson := "", trechoPartes := [par_dup_b1c5c85b74c59f64_c0, par_dup_b1c5c85b74c59f64_c1, par_dup_b1c5c85b74c59f64_c2, par_dup_b1c5c85b74c59f64_c3, par_dup_b1c5c85b74c59f64_c4, par_dup_b1c5c85b74c59f64_c5, par_dup_b1c5c85b74c59f64_c6, par_dup_b1c5c85b74c59f64_c7, par_dup_b1c5c85b74c59f64_c8, par_dup_b1c5c85b74c59f64_c9] }
private def par_dup_b1c5c85b74c59f64_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 119, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_dup_b1c5c85b74c59f64_c0 = some (par_dup_b1c5c85b74c59f64_s0, [(.cabecalho .paragrafo 100 false, false), (.texto, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 271, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p1 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s0 par_dup_b1c5c85b74c59f64_c1 = some (par_dup_b1c5c85b74c59f64_s1, [(.cabecalho .paragrafo 200 false, false), (.texto, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 446, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p2 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s1 par_dup_b1c5c85b74c59f64_c2 = some (par_dup_b1c5c85b74c59f64_s2, [(.texto, false), (.cabecalho .paragrafo 300 false, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 612, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p3 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s2 par_dup_b1c5c85b74c59f64_c3 = some (par_dup_b1c5c85b74c59f64_s3, [(.cabecalho .alinea 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 782, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p4 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s3 par_dup_b1c5c85b74c59f64_c4 = some (par_dup_b1c5c85b74c59f64_s4, [(.cabecalho .alinea 400 false, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 952, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p5 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s4 par_dup_b1c5c85b74c59f64_c5 = some (par_dup_b1c5c85b74c59f64_s5, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1080, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p6 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s5 par_dup_b1c5c85b74c59f64_c6 = some (par_dup_b1c5c85b74c59f64_s6, [(.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1245, lineCount := 26, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p7 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s6 par_dup_b1c5c85b74c59f64_c7 = some (par_dup_b1c5c85b74c59f64_s7, [(.cabecalho .alinea 400 false, false), (.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1405, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p8 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s7 par_dup_b1c5c85b74c59f64_c8 = some (par_dup_b1c5c85b74c59f64_s8, [(.cabecalho .paragrafo 100 false, false), (.texto, false)]) := by decide +kernel
private def par_dup_b1c5c85b74c59f64_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 78, Char.ofNat 32, Char.ofNat 186, Char.ofNat 50, Char.ofNat 32, Char.ofNat 167]], charCount := 1580, lineCount := 30, prevRefArt := false, prevRefSub := false }
private theorem par_dup_b1c5c85b74c59f64_p9 : BrLaw.Evidencia.escanearParte par_dup_b1c5c85b74c59f64_s8 par_dup_b1c5c85b74c59f64_c9 = some (par_dup_b1c5c85b74c59f64_s9, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem par_dup_b1c5c85b74c59f64_fim : BrLaw.Evidencia.finalizarScan par_dup_b1c5c85b74c59f64_s9 = some (.cabecalho .paragrafo 200 false, false) := by decide +kernel
theorem par_dup_b1c5c85b74c59f64 : BrLaw.Evidencia.DuplicadoExtraidoConfere par_dup_b1c5c85b74c59f64_evidencia .paragrafo [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_b1c5c85b74c59f64_p9 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_dup_b1c5c85b74c59f64_s9)))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_dup_b1c5c85b74c59f64_fim (by decide +kernel)

end BrLaw.Achados.Nsr
