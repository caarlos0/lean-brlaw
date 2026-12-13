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

-- LO 940/2010 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_83caf443607e44bb_c0 : String := "Artigo 1° - Fica o Poder Executivo Municipal autorizado a abrir no corrente exercício financeiro,\n"
private def salto_art_83caf443607e44bb_c1 : String := "Crédito Adicional Suplementar no valor de R$ 300.00 (trezentos reais), para criaçao de fonte e\nreforço da seguinte dotaçao orçamentária:\n02 - PODER EXECUTIVO\n"
private def salto_art_83caf443607e44bb_c2 : String := "010 - SECRETARIA DE AGRICULruRA. PECUÁRIA E MEIO AMBIENTE\n20.606.0007.1006 - CONVÊNIO PATRULHA AGRÍCOLA\n4490.52.00 - EQUIPAMENTOS E MATERIAL PERMANENTE\n"
private def salto_art_83caf443607e44bb_c3 : String := "31745 - Convênio Patrulha Agrícola 1I/0S RS 300,00\nTOTAL. .RS3oo,00\nArtigo ZO - Para dar cobertura ao crédito a ser aberto, de conformidade com o artigo anterior, fica\n"
private def salto_art_83caf443607e44bb_c4 : String := "indicado o Excesso de arrecadaçao da Fonte 31745, de acordo com o artigo 43, da Lei Federal\n4.320. de 17 de março de 1964.\nEXCESSO DE ARRECADAÇÃO:\n"
private def salto_art_83caf443607e44bb_c5 : String := "31745 - Convênio Patrulha Agrícola 1II0S RS 300,00\nTOTAL.. RS 300,00\nArtigo 3° - O Crédito Adicional Suplementar de que trata o Artigo 1°, desta Lei. referente ao"
def salto_art_83caf443607e44bb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-05-06;940", sourceId := 451114478937, snapshot := "txt/451114478937.txt", sha256 := "efcb4d3b2b2fb289f43fbbb40145c3aba74cd929781bf89d044807a98281ffc8", trechoExato := "", inicio := 450, fim := 1335, linhaInicio := 14, linhaFim := 29, ponteiroJson := "", trechoPartes := [salto_art_83caf443607e44bb_c0, salto_art_83caf443607e44bb_c1, salto_art_83caf443607e44bb_c2, salto_art_83caf443607e44bb_c3, salto_art_83caf443607e44bb_c4, salto_art_83caf443607e44bb_c5] }
private def salto_art_83caf443607e44bb_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 98, lineCount := 1, prevRefArt := true, prevRefSub := false }
private theorem salto_art_83caf443607e44bb_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_83caf443607e44bb_c0 = some (salto_art_83caf443607e44bb_s0, [(.cabecalho .artigo 100 false, false)]) := by decide +kernel
private def salto_art_83caf443607e44bb_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 256, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_83caf443607e44bb_p1 : BrLaw.Evidencia.escanearParte salto_art_83caf443607e44bb_s0 salto_art_83caf443607e44bb_c1 = some (salto_art_83caf443607e44bb_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_83caf443607e44bb_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 408, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_art_83caf443607e44bb_p2 : BrLaw.Evidencia.escanearParte salto_art_83caf443607e44bb_s1 salto_art_83caf443607e44bb_c2 = some (salto_art_83caf443607e44bb_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_83caf443607e44bb_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 576, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_83caf443607e44bb_p3 : BrLaw.Evidencia.escanearParte salto_art_83caf443607e44bb_s2 salto_art_83caf443607e44bb_c3 = some (salto_art_83caf443607e44bb_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_83caf443607e44bb_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 723, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_83caf443607e44bb_p4 : BrLaw.Evidencia.escanearParte salto_art_83caf443607e44bb_s3 salto_art_83caf443607e44bb_c4 = some (salto_art_83caf443607e44bb_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_83caf443607e44bb_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 46, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 176, Char.ofNat 49, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 83, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 100, Char.ofNat 233, Char.ofNat 114, Char.ofNat 67, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 176, Char.ofNat 51, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 885, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_83caf443607e44bb_p5 : BrLaw.Evidencia.escanearParte salto_art_83caf443607e44bb_s4 salto_art_83caf443607e44bb_c5 = some (salto_art_83caf443607e44bb_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_83caf443607e44bb_fim : BrLaw.Evidencia.finalizarScan salto_art_83caf443607e44bb_s5 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_83caf443607e44bb : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_83caf443607e44bb_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_83caf443607e44bb_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_83caf443607e44bb_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_83caf443607e44bb_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_83caf443607e44bb_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_83caf443607e44bb_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_83caf443607e44bb_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_83caf443607e44bb_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_83caf443607e44bb_fim (by decide +kernel)

-- LO 792/2008 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 4
def salto_art_fde22a1d1250e9b4_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-11-13;792", sourceId := 317699338745, snapshot := "txt/317699338745.txt", sha256 := "af3f92db5a8c8dbb1e95a41196a3288949ee7d2d40d23240de1422dcd8221212", trechoExato := "Art. 1° O inciso IV, do art. 2° da Lei n° 419, de 25 de fevereiro de 2005 passa a vigorar", inicio := 294, fim := 383, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-11-13;792", sourceId := 317699338745, snapshot := "txt/317699338745.txt", sha256 := "af3f92db5a8c8dbb1e95a41196a3288949ee7d2d40d23240de1422dcd8221212", trechoExato := "Art. 4° A alteraçao da Estrutura Administrativa proposta por esta lei será implantada de", inicio := 1583, fim := 1671, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }]
theorem salto_art_fde22a1d1250e9b4 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_fde22a1d1250e9b4_evidencias ((BrLaw.saltos [100, 400, 500]).contains (100, 400) = true) := by decide +kernel

end BrLaw.Achados.Mer
