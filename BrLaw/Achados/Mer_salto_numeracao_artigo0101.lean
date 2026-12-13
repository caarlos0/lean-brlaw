import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 956/2010 | verificada_no_kernel | Salto na numeração de artigos: Art. 11 seguido de Art. 13
private def salto_art_b192ffcad1431050_c0 : String := "Art. 11. 0 alcance da distribuiCao de cesta basica constitui-se em uma prestacao\ntemporaria, nao contributiva da assistencia social, na forma de bens e de consumo aser concedida\n"
private def salto_art_b192ffcad1431050_c1 : String := "para familias com renda per capita igual ou inferior a meio salario minimo nacional vigente,\n"
private def salto_art_b192ffcad1431050_c2 : String := "considerados para este calculo todos os membros da familia, inclusive idosos, criancas e incapazes de\nqualquer idade.\n"
private def salto_art_b192ffcad1431050_c3 : String := "                Paragrafo unico. 0 servico consistira em auxilio alimenticio mediante 0 fomecimento\n"
private def salto_art_b192ffcad1431050_c4 : String := "de uma cesta basica mensal, num periodo maximo de tres meses por familia, somente podendo ser\nprorrogado, desde que com parecer social favoravel e comprovacao da continuidade da circunstancia\n"
private def salto_art_b192ffcad1431050_c5 : String := "descrtta no -caput- do presente artigo.\n\n\n                  Art, 12, 0 Programa Auxilio Cobertor e Colchao visa fomecer as familias que\n"
private def salto_art_b192ffcad1431050_c6 : String := "estejam em situaCao de vulnerabilidade social ate um cobertor e ou colchao por familia/a no.\n\n                  Art. 13. 0 Programa de Auxilio Documentacao compreende 0 fomecimento de"
def salto_art_b192ffcad1431050_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "", inicio := 6796, fim := 7796, linhaInicio := 119, linhaFim := 133, ponteiroJson := "", trechoPartes := [salto_art_b192ffcad1431050_c0, salto_art_b192ffcad1431050_c1, salto_art_b192ffcad1431050_c2, salto_art_b192ffcad1431050_c3, salto_art_b192ffcad1431050_c4, salto_art_b192ffcad1431050_c5, salto_art_b192ffcad1431050_c6] }
private def salto_art_b192ffcad1431050_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 178, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b192ffcad1431050_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_b192ffcad1431050_c0 = some (salto_art_b192ffcad1431050_s0, [(.cabecalho .artigo 1100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_b192ffcad1431050_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 271, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem salto_art_b192ffcad1431050_p1 : BrLaw.Evidencia.escanearParte salto_art_b192ffcad1431050_s0 salto_art_b192ffcad1431050_c1 = some (salto_art_b192ffcad1431050_s1, [(.texto, false)]) := by decide +kernel
private def salto_art_b192ffcad1431050_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 389, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b192ffcad1431050_p2 : BrLaw.Evidencia.escanearParte salto_art_b192ffcad1431050_s1 salto_art_b192ffcad1431050_c2 = some (salto_art_b192ffcad1431050_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_b192ffcad1431050_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 489, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b192ffcad1431050_p3 : BrLaw.Evidencia.escanearParte salto_art_b192ffcad1431050_s2 salto_art_b192ffcad1431050_c3 = some (salto_art_b192ffcad1431050_s3, [(.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def salto_art_b192ffcad1431050_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 681, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b192ffcad1431050_p4 : BrLaw.Evidencia.escanearParte salto_art_b192ffcad1431050_s3 salto_art_b192ffcad1431050_c4 = some (salto_art_b192ffcad1431050_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_b192ffcad1431050_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 817, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b192ffcad1431050_p5 : BrLaw.Evidencia.escanearParte salto_art_b192ffcad1431050_s4 salto_art_b192ffcad1431050_c5 = some (salto_art_b192ffcad1431050_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_b192ffcad1431050_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 109, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 48, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 99, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 111, Char.ofNat 68, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 120, Char.ofNat 117, Char.ofNat 65, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 48, Char.ofNat 32, Char.ofNat 46, Char.ofNat 51, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 1000, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b192ffcad1431050_p6 : BrLaw.Evidencia.escanearParte salto_art_b192ffcad1431050_s5 salto_art_b192ffcad1431050_c6 = some (salto_art_b192ffcad1431050_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_b192ffcad1431050_fim : BrLaw.Evidencia.finalizarScan salto_art_b192ffcad1431050_s6 = some (.cabecalho .artigo 1300 false, false) := by decide +kernel
theorem salto_art_b192ffcad1431050 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_b192ffcad1431050_evidencia .artigo 1100 1300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b192ffcad1431050_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b192ffcad1431050_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b192ffcad1431050_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b192ffcad1431050_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b192ffcad1431050_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b192ffcad1431050_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b192ffcad1431050_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_b192ffcad1431050_s6))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_b192ffcad1431050_fim (by decide +kernel)

-- LO 532/2006 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_c57663788a7373c1_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2006-06-30;532", sourceId := 292359638008, snapshot := "txt/292359638008.txt", sha256 := "ad944d7e6bbbea05e0aea716ad63fc16dbbe9b75335cc5f92db37cff719bcae9", trechoExato := "Art.   1°. Fica instituído o Programa de Industrialização de Mercedes,", inicio := 1113, fim := 1183, linhaInicio := 28, linhaFim := 28, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2006-06-30;532", sourceId := 292359638008, snapshot := "txt/292359638008.txt", sha256 := "ad944d7e6bbbea05e0aea716ad63fc16dbbe9b75335cc5f92db37cff719bcae9", trechoExato := "Art. 3°. As empresas que se enquadrarem no programa .Mercedes", inicio := 3401, fim := 3462, linhaInicio := 76, linhaFim := 76, ponteiroJson := "" }]
theorem salto_art_c57663788a7373c1 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_c57663788a7373c1_evidencias ((BrLaw.saltos [100, 300, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Mer
