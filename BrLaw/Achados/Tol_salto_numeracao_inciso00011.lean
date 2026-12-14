import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 103/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 10: II seguido de IV
def salto_inc_1d30135c87f5dccf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-08-19;103", sourceId := 251, snapshot := "txt/251.txt", sha256 := "ccbe2a1fd59cf3ec63cec3fb1034b6f57c5b5cb2c1492d609818359aa65ac96c", trechoExato := "II - por publicação no órgão oficial do Município;\n\nIN - por publicação em órgão da imprensa local;\n\nIV - por remessa do aviso por via postal;", inicio := 5862, fim := 6004, linhaInicio := 133, linhaFim := 137, ponteiroJson := "" }
theorem salto_inc_1d30135c87f5dccf : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1d30135c87f5dccf_evidencia .inciso 200 400 := by decide +kernel

-- LO 2658/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 18: I seguido de IV
private def salto_inc_2859efc8f994f530_c0 : String := "I- o equilíbrio entre receitas e despesas;\n\n - as normas relativas ao controle de custos e a avaliação dos\nresultados dos programas financiados com recursos orçamentários;\n\n"
private def salto_inc_2859efc8f994f530_c1 : String := "NI - as condições e exigências para transferências de recursos a\ninstituições públicas e privadas;\n\nIV - a forma de utilização e montante da reserva de contingência;"
def salto_inc_2859efc8f994f530_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-09-27;2658", sourceId := 2532, snapshot := "txt/2532.txt", sha256 := "3ad91cc386dcdb4c7b5b0f66185ab634f73b9b745feafd715d71017cfe5f87d0", trechoExato := "", inicio := 14680, fim := 15018, linhaInicio := 351, linhaFim := 359, ponteiroJson := "", trechoPartes := [salto_inc_2859efc8f994f530_c0, salto_inc_2859efc8f994f530_c1] }
private def salto_inc_2859efc8f994f530_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 173, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2859efc8f994f530_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_2859efc8f994f530_c0 = some (salto_inc_2859efc8f994f530_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2859efc8f994f530_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 103, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 338, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2859efc8f994f530_p1 : BrLaw.Evidencia.escanearParte salto_inc_2859efc8f994f530_s0 salto_inc_2859efc8f994f530_c1 = some (salto_inc_2859efc8f994f530_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_2859efc8f994f530_fim : BrLaw.Evidencia.finalizarScan salto_inc_2859efc8f994f530_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_2859efc8f994f530 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2859efc8f994f530_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2859efc8f994f530_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2859efc8f994f530_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_2859efc8f994f530_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_2859efc8f994f530_fim (by decide +kernel)

-- LO 2658/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 26: I seguido de IV
private def salto_inc_598c302e49696faa_c0 : String := "I- Demonstrativo I- Metas Anuais;\n\n - Demonstrativo II — Avaliação do Cumprimento das Metas Fiscais do\nExercício Anterior;\n\n"
private def salto_inc_598c302e49696faa_c1 : String := "NI - Demonstrativo NI — Metas Fiscais Atuais Comparadas com as\nFixadas nos Três Exercícios Anteriores;\n\nIV - Demonstrativo IV — Evolução do Patrimônio Líquido;"
def salto_inc_598c302e49696faa_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-09-27;2658", sourceId := 2532, snapshot := "txt/2532.txt", sha256 := "3ad91cc386dcdb4c7b5b0f66185ab634f73b9b745feafd715d71017cfe5f87d0", trechoExato := "", inicio := 23373, fim := 23656, linhaInicio := 544, linhaFim := 552, ponteiroJson := "", trechoPartes := [salto_inc_598c302e49696faa_c0, salto_inc_598c302e49696faa_c1] }
private def salto_inc_598c302e49696faa_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 124, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_598c302e49696faa_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_598c302e49696faa_c0 = some (salto_inc_598c302e49696faa_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_598c302e49696faa_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 237, Char.ofNat 76, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 110, Char.ofNat 244, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 108, Char.ofNat 111, Char.ofNat 118, Char.ofNat 69, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 283, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_598c302e49696faa_p1 : BrLaw.Evidencia.escanearParte salto_inc_598c302e49696faa_s0 salto_inc_598c302e49696faa_c1 = some (salto_inc_598c302e49696faa_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_598c302e49696faa_fim : BrLaw.Evidencia.finalizarScan salto_inc_598c302e49696faa_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_598c302e49696faa : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_598c302e49696faa_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_598c302e49696faa_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_598c302e49696faa_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_598c302e49696faa_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_598c302e49696faa_fim (by decide +kernel)

-- LO 96/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 9, parágrafo único: I seguido de IV
private def salto_inc_5d9873fd29a43ee3_c0 : String := "I— ao erro na localização ou quaisquer outras características do imóvel;\n\nIH — ao cálculo dos índices atribuídos;\n\nHI — ao valor da contribuição;\n\n"
private def salto_inc_5d9873fd29a43ee3_c1 : String := "IV — ao número de prestações."
def salto_inc_5d9873fd29a43ee3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-10-16;96", sourceId := 1349, snapshot := "txt/1349.txt", sha256 := "a63f3d1e954464412b8c4d8b58a9cf0c673e70fd01d31890b2b4caad059b095e", trechoExato := "", inicio := 6192, fim := 6368, linhaInicio := 131, linhaFim := 137, ponteiroJson := "", trechoPartes := [salto_inc_5d9873fd29a43ee3_c0, salto_inc_5d9873fd29a43ee3_c1] }
private def salto_inc_5d9873fd29a43ee3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 147, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5d9873fd29a43ee3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5d9873fd29a43ee3_c0 = some (salto_inc_5d9873fd29a43ee3_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5d9873fd29a43ee3_f1 : List Char := [Char.ofNat 46, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 101, Char.ofNat 109, Char.ofNat 250, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_5d9873fd29a43ee3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_5d9873fd29a43ee3_f1 :: salto_inc_5d9873fd29a43ee3_s0.curFragsRev, charCount := 176, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5d9873fd29a43ee3_p1 : BrLaw.Evidencia.escanearParte salto_inc_5d9873fd29a43ee3_s0 salto_inc_5d9873fd29a43ee3_c1 = some (salto_inc_5d9873fd29a43ee3_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_5d9873fd29a43ee3_s0) (p := salto_inc_5d9873fd29a43ee3_c1) (frag := salto_inc_5d9873fd29a43ee3_f1) (n := 29) (by decide +kernel) rfl (by decide)
private theorem salto_inc_5d9873fd29a43ee3_fim : BrLaw.Evidencia.finalizarScan salto_inc_5d9873fd29a43ee3_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_5d9873fd29a43ee3 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5d9873fd29a43ee3_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5d9873fd29a43ee3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5d9873fd29a43ee3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5d9873fd29a43ee3_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5d9873fd29a43ee3_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 30: I seguido de IV
private def salto_inc_60bb1fb8acc369b8_c0 : String := "I— implantação e melhorias de equipamentos de lazer e esporte, edificações de\nginásios de esportes, quadras cobertas, quadras esportivas e outras estruturas para atender a\n"
private def salto_inc_60bb1fb8acc369b8_c1 : String := "demanda em todo o Município;\n\nIN — garantia de tratamento diferenciado para o desporto profissional e o não-\nprofissional;\n\n"
private def salto_inc_60bb1fb8acc369b8_c2 : String := "NI — manutenção e implementação de dados técnicos atualizados dos\nprogramas, das demandas e dos usuários, disponibilizando o acesso destes à população;\n\n"
private def salto_inc_60bb1fb8acc369b8_c3 : String := "IV — viabilidade de construção e manutenção de centros esportivos"
def salto_inc_60bb1fb8acc369b8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 26260, fim := 26774, linhaInicio := 685, linhaFim := 695, ponteiroJson := "", trechoPartes := [salto_inc_60bb1fb8acc369b8_c0, salto_inc_60bb1fb8acc369b8_c1, salto_inc_60bb1fb8acc369b8_c2, salto_inc_60bb1fb8acc369b8_c3] }
private def salto_inc_60bb1fb8acc369b8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 172, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_60bb1fb8acc369b8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_60bb1fb8acc369b8_c0 = some (salto_inc_60bb1fb8acc369b8_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_60bb1fb8acc369b8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 296, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_60bb1fb8acc369b8_p1 : BrLaw.Evidencia.escanearParte salto_inc_60bb1fb8acc369b8_s0 salto_inc_60bb1fb8acc369b8_c1 = some (salto_inc_60bb1fb8acc369b8_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_60bb1fb8acc369b8_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 449, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_60bb1fb8acc369b8_p2 : BrLaw.Evidencia.escanearParte salto_inc_60bb1fb8acc369b8_s1 salto_inc_60bb1fb8acc369b8_c2 = some (salto_inc_60bb1fb8acc369b8_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_60bb1fb8acc369b8_f3 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 117, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_60bb1fb8acc369b8_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_60bb1fb8acc369b8_f3 :: salto_inc_60bb1fb8acc369b8_s2.curFragsRev, charCount := 514, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_60bb1fb8acc369b8_p3 : BrLaw.Evidencia.escanearParte salto_inc_60bb1fb8acc369b8_s2 salto_inc_60bb1fb8acc369b8_c3 = some (salto_inc_60bb1fb8acc369b8_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_60bb1fb8acc369b8_s2) (p := salto_inc_60bb1fb8acc369b8_c3) (frag := salto_inc_60bb1fb8acc369b8_f3) (n := 65) (by decide +kernel) rfl (by decide)
private theorem salto_inc_60bb1fb8acc369b8_fim : BrLaw.Evidencia.finalizarScan salto_inc_60bb1fb8acc369b8_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_60bb1fb8acc369b8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_60bb1fb8acc369b8_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_60bb1fb8acc369b8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_60bb1fb8acc369b8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_60bb1fb8acc369b8_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_60bb1fb8acc369b8_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_60bb1fb8acc369b8_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_60bb1fb8acc369b8_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 71: II seguido de IV
def salto_inc_7bd390bed9a1e097_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "II — execução de programas e projetos habitacionais de interesse social;\n\nHI — constituição de reserva fundiária;\n\nIV — ordenamento e direcionamento da ocupação urbana;", inicio := 58051, fim := 58219, linhaInicio := 1497, linhaFim := 1501, ponteiroJson := "" }
theorem salto_inc_7bd390bed9a1e097 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7bd390bed9a1e097_evidencia .inciso 200 400 := by decide +kernel

-- LO 127/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
def salto_inc_7ea6686624549143_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-12-12;127", sourceId := 1120, snapshot := "txt/1120.txt", sha256 := "fa53d74484c2e9d94b38c3d80ec07effb4b1d2d836d74fc68cebeab4537a9765", trechoExato := "II - orçamento total ou parcial do custo das obras, em conformidade\ncom o Anexo Único desta Lei;\n\nIV - determinação da parcela do custo das obras a ser ressarcida pela", inicio := 3449, fim := 3616, linhaInicio := 78, linhaFim := 81, ponteiroJson := "" }
theorem salto_inc_7ea6686624549143 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7ea6686624549143_evidencia .inciso 200 400 := by decide +kernel

-- LO 60/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: VII seguido de IX
def salto_inc_e24ae63f71a37002_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-09-10;60", sourceId := 1612, snapshot := "txt/1612.txt", sha256 := "33261a7b0ed134fe02caf76d22caee1e71e476effa65d77352f6097d5a7b9597", trechoExato := "VII — o Anexo de Riscos Fiscais;\n\nIX — as disposições gerais.", inicio := 1416, fim := 1477, linhaInicio := 44, linhaFim := 46, ponteiroJson := "" }
theorem salto_inc_e24ae63f71a37002 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e24ae63f71a37002_evidencia .inciso 700 900 := by decide +kernel

end BrLaw.Achados.Tol
