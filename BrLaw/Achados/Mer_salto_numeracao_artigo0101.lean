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

-- LO 729/2008 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_58bf2864c8ee5557_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-02-28;729", sourceId := 329017538097, snapshot := "txt/329017538097.txt", sha256 := "0ac996f46e939fe8bb9822c34d57f75e17d2c5af5ce37c856cd2afedca1d0b4d", trechoExato := "Art. 1° Fica o Poder Executivo Municipal autorizado a abrir no corrente exercício", inicio := 371, fim := 452, linhaInicio := 16, linhaFim := 16, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-02-28;729", sourceId := 329017538097, snapshot := "txt/329017538097.txt", sha256 := "0ac996f46e939fe8bb9822c34d57f75e17d2c5af5ce37c856cd2afedca1d0b4d", trechoExato := "Art. 3° Para dar cobertura ao crédito a ser aberto, de conformidade com o artigo", inicio := 943, fim := 1023, linhaInicio := 26, linhaFim := 26, ponteiroJson := "" }]
theorem salto_art_58bf2864c8ee5557 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_58bf2864c8ee5557_evidencias ((BrLaw.saltos [100, 300, 400]).contains (100, 300) = true) := by decide +kernel

-- LO 713/2007 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_c06a52774ac5103b_c0 : String := "Artigo 1° - Fica o Poder Executivo Municipal autorizado a abrir no corrente\n>xerclcio financeiro, Crédito Adicional Suplementar no valor de R$ 5.100,00 (Cinco mil, e cem\n"
private def salto_art_c06a52774ac5103b_c1 : String := "reais), para reforço da seguinte dotação orçamentária:\nOS-SECRETARIA IIE SAÚIlE\n003 - DEPARTAMENTO DE VIGILÂNCIA SANITÁRIA\n"
private def salto_art_c06a52774ac5103b_c2 : String := "10.305.0005.2027 - MANUTENÇÂO DO PROGRAMA SAÚDE DA FAMÍLIA\n3190.11.00 - VENC. E VANTAGENS FIXAS -PESSOAL CIVIL\n31310 - Saúde/Agentes Comunitários - Ex. Corrente RS 5.100,00\n"
private def salto_art_c06a52774ac5103b_c3 : String := "TOTAL.. RS 5.100,00\n_ Artigo 2° • Para dar cobertura ao crédito a ser aberto, de conformidade com o\n"
private def salto_art_c06a52774ac5103b_c4 : String := "artigo anterior, fica indicado o Excesso de arrecadação da Fonte 31310, de acordo com o\nartigo 43, da Lei Federal 4.320, de 17 de março de 1964.\nEXCESSO DE ARRECAIIAÇÃO:\n"
private def salto_art_c06a52774ac5103b_c5 : String := "31310- Saúde/Agentes Comunitários - Ex. Corrente RS 5.100,00\nTOTAL.. RS 5.100,00\nArtigo 3° - O Crédito Adicional Suplementar de que trata o Artigo 1°, desta Lei,"
def salto_art_c06a52774ac5103b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-12-13;713", sourceId := 401139991217, snapshot := "txt/401139991217.txt", sha256 := "f33ab3c94164f476a75e2d7b0625fabfa19025772c4507101dff9119b3d606b3", trechoExato := "", inicio := 372, fim := 1269, linhaInicio := 17, linhaFim := 32, ponteiroJson := "", trechoPartes := [salto_art_c06a52774ac5103b_c0, salto_art_c06a52774ac5103b_c1, salto_art_c06a52774ac5103b_c2, salto_art_c06a52774ac5103b_c3, salto_art_c06a52774ac5103b_c4, salto_art_c06a52774ac5103b_c5] }
private def salto_art_c06a52774ac5103b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 170, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c06a52774ac5103b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_c06a52774ac5103b_c0 = some (salto_art_c06a52774ac5103b_s0, [(.cabecalho .artigo 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_c06a52774ac5103b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 293, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c06a52774ac5103b_p1 : BrLaw.Evidencia.escanearParte salto_art_c06a52774ac5103b_s0 salto_art_c06a52774ac5103b_c1 = some (salto_art_c06a52774ac5103b_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c06a52774ac5103b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 466, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c06a52774ac5103b_p2 : BrLaw.Evidencia.escanearParte salto_art_c06a52774ac5103b_s1 salto_art_c06a52774ac5103b_c2 = some (salto_art_c06a52774ac5103b_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c06a52774ac5103b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 566, lineCount := 10, prevRefArt := true, prevRefSub := false }
private theorem salto_art_c06a52774ac5103b_p3 : BrLaw.Evidencia.escanearParte salto_art_c06a52774ac5103b_s2 salto_art_c06a52774ac5103b_c3 = some (salto_art_c06a52774ac5103b_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c06a52774ac5103b_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 736, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c06a52774ac5103b_p4 : BrLaw.Evidencia.escanearParte salto_art_c06a52774ac5103b_s3 salto_art_c06a52774ac5103b_c4 = some (salto_art_c06a52774ac5103b_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c06a52774ac5103b_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 176, Char.ofNat 49, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 83, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 100, Char.ofNat 233, Char.ofNat 114, Char.ofNat 67, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 176, Char.ofNat 51, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 897, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c06a52774ac5103b_p5 : BrLaw.Evidencia.escanearParte salto_art_c06a52774ac5103b_s4 salto_art_c06a52774ac5103b_c5 = some (salto_art_c06a52774ac5103b_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_c06a52774ac5103b_fim : BrLaw.Evidencia.finalizarScan salto_art_c06a52774ac5103b_s5 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_c06a52774ac5103b : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_c06a52774ac5103b_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c06a52774ac5103b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c06a52774ac5103b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c06a52774ac5103b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c06a52774ac5103b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c06a52774ac5103b_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c06a52774ac5103b_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_c06a52774ac5103b_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_c06a52774ac5103b_fim (by decide +kernel)

end BrLaw.Achados.Mer
