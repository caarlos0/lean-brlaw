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

-- LO 1781/2015 | nao_verificada | Salto na numeração de artigos: Art. 4 seguido de Art. 6
def salto_art_29638dd8585aa90e_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2015-10-28;1781", sourceId := 1403122041, snapshot := "txt/1403122041.txt", sha256 := "2d1a3ff8997057a78b4a93b57a5987f772d8158ce4349f142d25db5b40dfbee3", trechoExato := "Art. 4º A doação realizada de acordo com a autorização contida nesta ", inicio := 3226, fim := 3295, linhaInicio := 61, linhaFim := 61, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2015-10-28;1781", sourceId := 1403122041, snapshot := "txt/1403122041.txt", sha256 := "2d1a3ff8997057a78b4a93b57a5987f772d8158ce4349f142d25db5b40dfbee3", trechoExato := "Art. 6º A doadora autoriza a Companhia de Habitação do Paraná – ", inicio := 4185, fim := 4249, linhaInicio := 82, linhaFim := 82, ponteiroJson := "" }]
theorem salto_art_29638dd8585aa90e : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_29638dd8585aa90e_evidencias ((BrLaw.saltos [100, 200, 300, 400, 600, 700, 800, 900, 1000, 1100, 1200]).contains (400, 600) = true) := by decide +kernel

-- LO 1414/2011 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 4
private def salto_art_435e561368c93421_c0 : String := "Art. 2º A presente autorização visa atender dispostos estabelecidos pelo\nDecreto Municipal Nº 2.234/2007 de 21/03/2007, que trata das Transferências Voluntárias,\n"
private def salto_art_435e561368c93421_c1 : String := "o qual está em conformidade com as exigências estabelecidas pela Resolução Nº 28/2011 do\nTribunal de Contas do Estado do Paraná e as normas voltadas para a responsabilidade fiscal\n"
private def salto_art_435e561368c93421_c2 : String := "estabelecidas pela Lei Complementar Nº 101 de 04/05/2000. \nArt. 4º A presente Lei autoriza a celebração dos convênios para o"
def salto_art_435e561368c93421_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2011-12-14;1414", sourceId := 1207264777, snapshot := "txt/1207264777.txt", sha256 := "c03910fe2312839b4f886f512b7016102830445afa1a47bc660150e1ee4e92ff", trechoExato := "", inicio := 1763, fim := 2229, linhaInicio := 29, linhaFim := 34, ponteiroJson := "", trechoPartes := [salto_art_435e561368c93421_c0, salto_art_435e561368c93421_c1, salto_art_435e561368c93421_c2] }
private def salto_art_435e561368c93421_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_435e561368c93421_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_435e561368c93421_c0 = some (salto_art_435e561368c93421_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_435e561368c93421_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 342, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_435e561368c93421_p1 : BrLaw.Evidencia.escanearParte salto_art_435e561368c93421_s0 salto_art_435e561368c93421_c1 = some (salto_art_435e561368c93421_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_435e561368c93421_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 110, Char.ofNat 234, Char.ofNat 118, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 186, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 466, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_435e561368c93421_p2 : BrLaw.Evidencia.escanearParte salto_art_435e561368c93421_s1 salto_art_435e561368c93421_c2 = some (salto_art_435e561368c93421_s2, [(.texto, false)]) := by decide +kernel
private theorem salto_art_435e561368c93421_fim : BrLaw.Evidencia.finalizarScan salto_art_435e561368c93421_s2 = some (.cabecalho .artigo 400 false, false) := by decide +kernel
theorem salto_art_435e561368c93421 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_435e561368c93421_evidencia .artigo 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_435e561368c93421_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_435e561368c93421_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_435e561368c93421_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_435e561368c93421_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_435e561368c93421_fim (by decide +kernel)

-- LO 1117/2008 | nao_verificada | Salto na numeração de artigos: Art. 2 seguido de Art. 4
def salto_art_a3c7c090a94bc499_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2008-01-07;1117", sourceId := 542126639, snapshot := "txt/542126639.txt", sha256 := "d668389bebe4b0bb4424b5721c32b24c9e5bf2c14b393afa7146086aee7619c1", trechoExato := "Art. 2º - Os prazos de amortização e carência, os encargos", inicio := 1204, fim := 1262, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2008-01-07;1117", sourceId := 542126639, snapshot := "txt/542126639.txt", sha256 := "d668389bebe4b0bb4424b5721c32b24c9e5bf2c14b393afa7146086aee7619c1", trechoExato := "Art. 4º - Em garantia das operações de crédito, fica o Chefe do", inicio := 1807, fim := 1870, linhaInicio := 31, linhaFim := 31, ponteiroJson := "" }]
theorem salto_art_a3c7c090a94bc499 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_a3c7c090a94bc499_evidencias ((BrLaw.saltos [100, 200, 400, 500, 600, 700, 800]).contains (200, 400) = true) := by decide +kernel

end BrLaw.Achados.Nsr
