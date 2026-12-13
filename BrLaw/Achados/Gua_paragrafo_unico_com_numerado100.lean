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

-- LO 1378/2006 | verificada_no_kernel | Art. 13 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_4ae1365d09ea8498_c0 : String := "Art. 13\n6/9\n \nLeisMunicipais.com.br - Lei Ordinária 1378/2006 (http://leismunicipa.is/nhulq) - Gerado em: 26/05/2025 09:57:34\n"
private def par_conf_4ae1365d09ea8498_c1 : String := "VII - cinco representantes das modalidades olímpicas com representação no município;\nVIII - cinco representantes das modalidades não-olímpicas com representação no\nmunicípio;\n"
private def par_conf_4ae1365d09ea8498_c2 : String := "IX - um representante das modalidades para-olímpicas;\nX - três representantes das modalidades dos chamados \"esportes radicais\".\n"
private def par_conf_4ae1365d09ea8498_c3 : String := "§ 1º As modalidades a serem representadas no conselho são todas aquelas que\ncomprovarem a existência de pelo menos três atletas ou ex-atletas, profissionais ou não.\n"
private def par_conf_4ae1365d09ea8498_c4 : String := "§ 2º A indicação de cada representante e seu respectivo suplente, será feita conforme as\nnormas existentes de cada instituição ou entidade através de comunicação oficial ao Prefeito\n"
private def par_conf_4ae1365d09ea8498_c5 : String := "contendo cópia de ata com a referida deliberação e lista de presentes.\n§ 3º Os segmentos desportivos que possuírem entidade representativa deverão organizar\n"
private def par_conf_4ae1365d09ea8498_c6 : String := "assembléias para deliberação da indicação de representante, com reconhecida atuação na\nrespectiva área, sendo formalizada sua decisão através de comunicação oficial ao Prefeito\n"
private def par_conf_4ae1365d09ea8498_c7 : String := "contendo cópia de ata com a referida deliberação e lista de presentes.\n§ 4º Os conselheiros e seus respectivos suplentes terão mandato de dois anos, sendo\n"
private def par_conf_4ae1365d09ea8498_c8 : String := "permitido sua recondução por igual período.\n§ 5º Será permitida a substituição de conselheiros a qualquer tempo pela instituição ou\n"
private def par_conf_4ae1365d09ea8498_c9 : String := "segmento que o indicou, com igual ou superior número de participantes nas instâncias que os\nescolherem anteriormente, conforme parágrafos 2º e 3º deste artigo.\n"
private def par_conf_4ae1365d09ea8498_c10 : String := "§ 6º O exercício da função de conselheiro é considerado relevante interesse público e\nnão será remunerado de nenhuma forma, conforme Lei 1.302/2005 de 17/06/2005 que dispõe\n"
private def par_conf_4ae1365d09ea8498_c11 : String := "sobre serviço voluntário no Município.\n O CMD terá um Núcleo Organizador, que será eleito pelos conselheiros, composto por\n"
private def par_conf_4ae1365d09ea8498_c12 : String := "Presidente, Vice- presidente, 1º Secretário e 2º Secretário, tendo por atribuição:\nI - tomar as providências necessárias para a convocação, a realização e o registro das\n"
private def par_conf_4ae1365d09ea8498_c13 : String := "reuniões do CMD;\nII - coordenar, divulgar, aplicar e encaminhar as resoluções do Conselho;\nIII - representar o Conselho Municipal de Desporto de Guaíra.\n"
private def par_conf_4ae1365d09ea8498_c14 : String := "Parágrafo único. Os membros do núcleo organizador serão escolhidos dentre os\nconselheiros e poderão ser substituídos a qualquer tempo, por decisão de maioria simples dos\nmesmos."
def par_conf_4ae1365d09ea8498_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-03-27;1378", sourceId := 1617, snapshot := "txt/1617.txt", sha256 := "e92147c978bcbb4dd294e47b8cb49d23473db34f62edad6c45bdbf9ba9387a9d", trechoExato := "", inicio := 11081, fim := 13434, linhaInicio := 203, linhaFim := 237, ponteiroJson := "", trechoPartes := [par_conf_4ae1365d09ea8498_c0, par_conf_4ae1365d09ea8498_c1, par_conf_4ae1365d09ea8498_c2, par_conf_4ae1365d09ea8498_c3, par_conf_4ae1365d09ea8498_c4, par_conf_4ae1365d09ea8498_c5, par_conf_4ae1365d09ea8498_c6, par_conf_4ae1365d09ea8498_c7, par_conf_4ae1365d09ea8498_c8, par_conf_4ae1365d09ea8498_c9, par_conf_4ae1365d09ea8498_c10, par_conf_4ae1365d09ea8498_c11, par_conf_4ae1365d09ea8498_c12, par_conf_4ae1365d09ea8498_c13, par_conf_4ae1365d09ea8498_c14] }
private def par_conf_4ae1365d09ea8498_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 126, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_4ae1365d09ea8498_c0 = some (par_conf_4ae1365d09ea8498_s0, [(.cabecalho .artigo 1300 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 301, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p1 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s0 par_conf_4ae1365d09ea8498_c1 = some (par_conf_4ae1365d09ea8498_s1, [(.cabecalho .inciso 700 false, false), (.cabecalho .inciso 800 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 429, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p2 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s1 par_conf_4ae1365d09ea8498_c2 = some (par_conf_4ae1365d09ea8498_s2, [(.cabecalho .inciso 900 false, false), (.cabecalho .inciso 1000 false, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 594, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p3 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s2 par_conf_4ae1365d09ea8498_c3 = some (par_conf_4ae1365d09ea8498_s3, [(.cabecalho .paragrafo 100 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 776, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p4 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s3 par_conf_4ae1365d09ea8498_c4 = some (par_conf_4ae1365d09ea8498_s4, [(.cabecalho .paragrafo 200 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 933, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p5 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s4 par_conf_4ae1365d09ea8498_c5 = some (par_conf_4ae1365d09ea8498_s5, [(.texto, false), (.cabecalho .paragrafo 300 false, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1110, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p6 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s5 par_conf_4ae1365d09ea8498_c6 = some (par_conf_4ae1365d09ea8498_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1265, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p7 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s6 par_conf_4ae1365d09ea8498_c7 = some (par_conf_4ae1365d09ea8498_s7, [(.texto, false), (.cabecalho .paragrafo 400 false, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1397, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p8 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s7 par_conf_4ae1365d09ea8498_c8 = some (par_conf_4ae1365d09ea8498_s8, [(.texto, false), (.cabecalho .paragrafo 500 false, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1557, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p9 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s8 par_conf_4ae1365d09ea8498_c9 = some (par_conf_4ae1365d09ea8498_s9, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1730, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p10 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s9 par_conf_4ae1365d09ea8498_c10 = some (par_conf_4ae1365d09ea8498_s10, [(.cabecalho .paragrafo 600 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1853, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p11 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s10 par_conf_4ae1365d09ea8498_c11 = some (par_conf_4ae1365d09ea8498_s11, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2023, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p12 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s11 par_conf_4ae1365d09ea8498_c12 = some (par_conf_4ae1365d09ea8498_s12, [(.texto, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s13 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2176, lineCount := 32, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p13 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s12 par_conf_4ae1365d09ea8498_c13 = some (par_conf_4ae1365d09ea8498_s13, [(.texto, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def par_conf_4ae1365d09ea8498_s14 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 111, Char.ofNat 109, Char.ofNat 115, Char.ofNat 101, Char.ofNat 109]], charCount := 2353, lineCount := 34, prevRefArt := false, prevRefSub := false }
private theorem par_conf_4ae1365d09ea8498_p14 : BrLaw.Evidencia.escanearParte par_conf_4ae1365d09ea8498_s13 par_conf_4ae1365d09ea8498_c14 = some (par_conf_4ae1365d09ea8498_s14, [(.cabecalho .paragrafo 1 false, false), (.texto, false)]) := by decide +kernel
private theorem par_conf_4ae1365d09ea8498_fim : BrLaw.Evidencia.finalizarScan par_conf_4ae1365d09ea8498_s14 = some (.texto, false) := by decide +kernel
theorem par_conf_4ae1365d09ea8498 : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_4ae1365d09ea8498_evidencia [1, 100, 200, 300, 400, 500, 600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p12 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p13 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_4ae1365d09ea8498_p14 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_4ae1365d09ea8498_s14))))))))))))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_4ae1365d09ea8498_fim (by decide +kernel)

end BrLaw.Achados.Gua
