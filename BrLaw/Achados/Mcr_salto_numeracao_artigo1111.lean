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

-- LO 4823/2015 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 4
private def salto_art_12bdd04a2fbf937d_c0 : String := "Art. 2º Ficam corrigidos monetariamente os valores constantes da Tabela\nmencionada com base na variação do INPC - indice Nacional de Preços qo Consumidor e\n"
private def salto_art_12bdd04a2fbf937d_c1 : String := "apurado pelo IBGE — Instituto Brasileiro de Geografia e Estatística, acumulado dos últimos (12)\ndoze meses contados de outubro de 2014 à setembro de 2015 que foi de 9,9038%, passando\n"
private def salto_art_12bdd04a2fbf937d_c2 : String := "a vigora conforme valores constantes do Anexo ll.\nArt, 3.º Permanecem inalteradas us demais disposições da lei mencionada.\n"
private def salto_art_12bdd04a2fbf937d_c3 : String := "Art. 4º Esta Lei entra em vigor na data de sua publicação, produzindo seus"
def salto_art_12bdd04a2fbf937d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2015-12-23;4823", sourceId := 1919, snapshot := "txt/1919.txt", sha256 := "ad7198be225806da99010d67f88baf966aa080e04dd08c91dd4d83caff125920", trechoExato := "", inicio := 791, fim := 1327, linhaInicio := 17, linhaFim := 23, ponteiroJson := "", trechoPartes := [salto_art_12bdd04a2fbf937d_c0, salto_art_12bdd04a2fbf937d_c1, salto_art_12bdd04a2fbf937d_c2, salto_art_12bdd04a2fbf937d_c3] }
private def salto_art_12bdd04a2fbf937d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_12bdd04a2fbf937d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_12bdd04a2fbf937d_c0 = some (salto_art_12bdd04a2fbf937d_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_12bdd04a2fbf937d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 339, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_12bdd04a2fbf937d_p1 : BrLaw.Evidencia.escanearParte salto_art_12bdd04a2fbf937d_s0 salto_art_12bdd04a2fbf937d_c1 = some (salto_art_12bdd04a2fbf937d_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_12bdd04a2fbf937d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 462, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_12bdd04a2fbf937d_p2 : BrLaw.Evidencia.escanearParte salto_art_12bdd04a2fbf937d_s1 salto_art_12bdd04a2fbf937d_c2 = some (salto_art_12bdd04a2fbf937d_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_12bdd04a2fbf937d_f3 : List Char := [Char.ofNat 115, Char.ofNat 117, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 122, Char.ofNat 117, Char.ofNat 100, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 186, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_12bdd04a2fbf937d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_12bdd04a2fbf937d_f3 :: salto_art_12bdd04a2fbf937d_s2.curFragsRev, charCount := 536, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_12bdd04a2fbf937d_p3 : BrLaw.Evidencia.escanearParte salto_art_12bdd04a2fbf937d_s2 salto_art_12bdd04a2fbf937d_c3 = some (salto_art_12bdd04a2fbf937d_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_12bdd04a2fbf937d_s2) (p := salto_art_12bdd04a2fbf937d_c3) (frag := salto_art_12bdd04a2fbf937d_f3) (n := 74) (by decide +kernel) rfl (by decide)
private theorem salto_art_12bdd04a2fbf937d_fim : BrLaw.Evidencia.finalizarScan salto_art_12bdd04a2fbf937d_s3 = some (.cabecalho .artigo 400 false, false) := by decide +kernel
theorem salto_art_12bdd04a2fbf937d : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_12bdd04a2fbf937d_evidencia .artigo 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_12bdd04a2fbf937d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_12bdd04a2fbf937d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_12bdd04a2fbf937d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_12bdd04a2fbf937d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_12bdd04a2fbf937d_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_12bdd04a2fbf937d_fim (by decide +kernel)

-- LO 4624/2014 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_3ecf499acf2d8689_c0 : String := "Art. 1º — Ficam extintos da estrutura da Procuradoria Geral do Município 03\n(três) cargos de Subprocurador-Geral do Município, a partir de 31 de janeiro de 2014.\n"
private def salto_art_3ecf499acf2d8689_c1 : String := "Art, 2º — As demais alterações nas funções serão objeto de decreto.\nArt. 3º — Esta Lei entra em vigor na data da sua publicação, alterando-se as"
def salto_art_3ecf499acf2d8689_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2014-01-19;4624", sourceId := 1665, snapshot := "txt/1665.txt", sha256 := "b1c6061402cd3743322066f9efec1e19b33416ff07d524d9304fc31b490f505f", trechoExato := "", inicio := 306, fim := 612, linhaInicio := 9, linhaFim := 12, ponteiroJson := "", trechoPartes := [salto_art_3ecf499acf2d8689_c0, salto_art_3ecf499acf2d8689_c1] }
private def salto_art_3ecf499acf2d8689_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_3ecf499acf2d8689_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_3ecf499acf2d8689_c0 = some (salto_art_3ecf499acf2d8689_s0, [(.cabecalho .artigo 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_3ecf499acf2d8689_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 45, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 306, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_art_3ecf499acf2d8689_p1 : BrLaw.Evidencia.escanearParte salto_art_3ecf499acf2d8689_s0 salto_art_3ecf499acf2d8689_c1 = some (salto_art_3ecf499acf2d8689_s1, [(.texto, false)]) := by decide +kernel
private theorem salto_art_3ecf499acf2d8689_fim : BrLaw.Evidencia.finalizarScan salto_art_3ecf499acf2d8689_s1 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_3ecf499acf2d8689 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_3ecf499acf2d8689_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_3ecf499acf2d8689_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_3ecf499acf2d8689_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_3ecf499acf2d8689_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_3ecf499acf2d8689_fim (by decide +kernel)

-- LO 3850/2007 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_7eaf7da27e1aee2e_c0 : String := "Art. 1º - Fica autorizado o Poder Executivo, através das Secretarias\n\na Municipais de Viação e Serviços Públicos e Agricultura e Política Ambiental, a efetuar\n"
private def salto_art_7eaf7da27e1aee2e_c1 : String := "serviços de adequação e cascalhamenio nas estradas de acesso e pátios das\npropriedades rurais.\n\nAr. 2º - Fica também autorizado o Executivo Municipal a criar o\n"
private def salto_art_7eaf7da27e1aee2e_c2 : String := "programa: “Readequação e Cascalhamento de Acessos e Pátios de Propriedades\nRurais”.\n\nArt. 3º - Vetado."
def salto_art_7eaf7da27e1aee2e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2007-01-17;3850", sourceId := 15862, snapshot := "txt/15862.txt", sha256 := "688fed77dfe8be385c442703b7cc8443c4303fcca0ed08ba6a88898ffc95e28a", trechoExato := "", inicio := 371, fim := 792, linhaInicio := 12, linhaFim := 22, ponteiroJson := "", trechoPartes := [salto_art_7eaf7da27e1aee2e_c0, salto_art_7eaf7da27e1aee2e_c1, salto_art_7eaf7da27e1aee2e_c2] }
private def salto_art_7eaf7da27e1aee2e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_art_7eaf7da27e1aee2e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_7eaf7da27e1aee2e_c0 = some (salto_art_7eaf7da27e1aee2e_s0, [(.cabecalho .artigo 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_7eaf7da27e1aee2e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 319, lineCount := 7, prevRefArt := true, prevRefSub := false }
private theorem salto_art_7eaf7da27e1aee2e_p1 : BrLaw.Evidencia.escanearParte salto_art_7eaf7da27e1aee2e_s0 salto_art_7eaf7da27e1aee2e_c1 = some (salto_art_7eaf7da27e1aee2e_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_7eaf7da27e1aee2e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 86, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 421, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_7eaf7da27e1aee2e_p2 : BrLaw.Evidencia.escanearParte salto_art_7eaf7da27e1aee2e_s1 salto_art_7eaf7da27e1aee2e_c2 = some (salto_art_7eaf7da27e1aee2e_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_7eaf7da27e1aee2e_fim : BrLaw.Evidencia.finalizarScan salto_art_7eaf7da27e1aee2e_s2 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_7eaf7da27e1aee2e : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_7eaf7da27e1aee2e_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_7eaf7da27e1aee2e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_7eaf7da27e1aee2e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_7eaf7da27e1aee2e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_7eaf7da27e1aee2e_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_7eaf7da27e1aee2e_fim (by decide +kernel)

end BrLaw.Achados.Mcr
