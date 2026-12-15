import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 3866/2011 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: II seguido de IV
private def salto_inc_3c5fec939786de79_c0 : String := "II - Lote nº (06.4.50.01) 0429 — situado no Loteamento denominado Cidade Nova VR, no\nQuadro Urbano desta cidade, Município e Comarca de Foz do Iguaçu — Estado do Paraná — com\n"
private def salto_inc_3c5fec939786de79_c1 : String := "superfície de 184,37m? (cento e oitenta e quatro metros e trinta e sete decímetros quadrados);\n\nIV - Lote nº (06.4.50.01) 0438 — situado no Loteamento denominado Cidade Nova VR, no"
def salto_inc_3c5fec939786de79_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2011-08-10;3866", sourceId := 3443, snapshot := "txt/3443.txt", sha256 := "f97fcf7c4b9e738e27808e89af2b0c7d6026f20c43ce148eb3089e9348b9fc22", trechoExato := "", inicio := 1357, fim := 1712, linhaInicio := 33, linhaFim := 37, ponteiroJson := "", trechoPartes := [salto_inc_3c5fec939786de79_c0, salto_inc_3c5fec939786de79_c1] }
private def salto_inc_3c5fec939786de79_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 175, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3c5fec939786de79_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_3c5fec939786de79_c0 = some (salto_inc_3c5fec939786de79_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3c5fec939786de79_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 82, Char.ofNat 86, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 78, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 67, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 111, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 76, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 56, Char.ofNat 51, Char.ofNat 52, Char.ofNat 48, Char.ofNat 32, Char.ofNat 41, Char.ofNat 49, Char.ofNat 48, Char.ofNat 46, Char.ofNat 48, Char.ofNat 53, Char.ofNat 46, Char.ofNat 52, Char.ofNat 46, Char.ofNat 54, Char.ofNat 48, Char.ofNat 40, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 76, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 355, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3c5fec939786de79_p1 : BrLaw.Evidencia.escanearParte salto_inc_3c5fec939786de79_s0 salto_inc_3c5fec939786de79_c1 = some (salto_inc_3c5fec939786de79_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_3c5fec939786de79_fim : BrLaw.Evidencia.finalizarScan salto_inc_3c5fec939786de79_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_3c5fec939786de79 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3c5fec939786de79_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3c5fec939786de79_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3c5fec939786de79_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_3c5fec939786de79_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_3c5fec939786de79_fim (by decide +kernel)

-- LO 4770/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: II seguido de IV
def salto_inc_7d96941bf633d079_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-08-27;4770", sourceId := 448, snapshot := "txt/448.txt", sha256 := "848a85c77727033b7b7737a42783c7670f12ed5bf1cc30cbf771551734b7f88e", trechoExato := "II - sensibilizar que a esmola não garante a cidadania;\n\nIV - divulgar as formas de promoção e acesso aos serviços, programas. projetos e benefícios da", inicio := 1558, fim := 1709, linhaInicio := 41, linhaFim := 43, ponteiroJson := "" }
theorem salto_inc_7d96941bf633d079 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7d96941bf633d079_evidencia .inciso 200 400 := by decide +kernel

-- LO 4620/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 32: II seguido de IV
private def salto_inc_8a6c929ba3619522_c0 : String := "II - substituir os fins estatutários ou negar-se a prestar serviços nestes compreendidos ou\nquando solicitados pela municipalidade, salvo este último por justo motivo;\n\n"
private def salto_inc_8a6c929ba3619522_c1 : String := "HI - alterar sua denominação e, dentro de 30 (trinta) dias contados da averbação no Registro\nPúblico, deixar de enviar a mesma à Câmara Municipal para tornar-se objeto de nova lei:\n\n"
private def salto_inc_8a6c929ba3619522_c2 : String := "IV - eleger nova diretoria após esta declaração de utilidade pública e deixar de comprovar a"
def salto_inc_8a6c929ba3619522_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-05-29;4620", sourceId := 14, snapshot := "txt/14.txt", sha256 := "8beea6dbdec1fda27d1f5a38a6f927e97bd0da76284da82f33ee65bd2f35fea5", trechoExato := "", inicio := 1092, fim := 1535, linhaInicio := 30, linhaFim := 36, ponteiroJson := "", trechoPartes := [salto_inc_8a6c929ba3619522_c0, salto_inc_8a6c929ba3619522_c1, salto_inc_8a6c929ba3619522_c2] }
private def salto_inc_8a6c929ba3619522_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 169, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8a6c929ba3619522_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_8a6c929ba3619522_c0 = some (salto_inc_8a6c929ba3619522_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8a6c929ba3619522_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 351, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8a6c929ba3619522_p1 : BrLaw.Evidencia.escanearParte salto_inc_8a6c929ba3619522_s0 salto_inc_8a6c929ba3619522_c1 = some (salto_inc_8a6c929ba3619522_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8a6c929ba3619522_f2 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 120, Char.ofNat 105, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 243, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_8a6c929ba3619522_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_8a6c929ba3619522_f2 :: salto_inc_8a6c929ba3619522_s1.curFragsRev, charCount := 443, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8a6c929ba3619522_p2 : BrLaw.Evidencia.escanearParte salto_inc_8a6c929ba3619522_s1 salto_inc_8a6c929ba3619522_c2 = some (salto_inc_8a6c929ba3619522_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_8a6c929ba3619522_s1) (p := salto_inc_8a6c929ba3619522_c2) (frag := salto_inc_8a6c929ba3619522_f2) (n := 92) (by decide +kernel) rfl (by decide)
private theorem salto_inc_8a6c929ba3619522_fim : BrLaw.Evidencia.finalizarScan salto_inc_8a6c929ba3619522_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_8a6c929ba3619522 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8a6c929ba3619522_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8a6c929ba3619522_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8a6c929ba3619522_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8a6c929ba3619522_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_8a6c929ba3619522_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_8a6c929ba3619522_fim (by decide +kernel)

-- RES 14/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 15, parágrafo único: II seguido de IV
def salto_inc_9cb06121e5f816d8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2003-06-17;14", sourceId := 3658, snapshot := "txt/3658.txt", sha256 := "8bf69505816fd0c1da5d473c195a4b106591c568871c14e6647c7b636c962df2", trechoExato := "II - denominação do cargo provido;\nHI - forma de provimento;\n\nIV - nível de vencimento do cargo;", inicio := 9601, fim := 9697, linhaInicio := 236, linhaFim := 239, ponteiroJson := "" }
theorem salto_inc_9cb06121e5f816d8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9cb06121e5f816d8_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Foz
