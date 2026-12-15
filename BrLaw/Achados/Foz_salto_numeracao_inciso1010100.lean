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

-- LO 4057/2012 | verificada_no_kernel | Salto na numeração de incisos em Art. 21: II seguido de IV
private def salto_inc_393bd692c9349426_c0 : String := "II - em 360 dias (trezentos e sessenta) dias, a lista de classificação das espécies\ndocumentais e a tabela básica de temporalidade;\n\n"
private def salto_inc_393bd692c9349426_c1 : String := "IV - em 720 (setecentos e vinte) dias, a transformação do Arquivo Geral em Centro de"
def salto_inc_393bd692c9349426_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2012-12-19;4057", sourceId := 3107, snapshot := "txt/3107.txt", sha256 := "7b88906f42185ff99702140730fbfa7923f565f1545615b7dede0c9c1cdb7ad2", trechoExato := "", inicio := 11323, fim := 11540, linhaInicio := 281, linhaFim := 284, ponteiroJson := "", trechoPartes := [salto_inc_393bd692c9349426_c0, salto_inc_393bd692c9349426_c1] }
private def salto_inc_393bd692c9349426_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 133, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_393bd692c9349426_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_393bd692c9349426_c0 = some (salto_inc_393bd692c9349426_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_393bd692c9349426_f1 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 67, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 71, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 115, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 116, Char.ofNat 101, Char.ofNat 115, Char.ofNat 40, Char.ofNat 32, Char.ofNat 48, Char.ofNat 50, Char.ofNat 55, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_393bd692c9349426_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_393bd692c9349426_f1 :: salto_inc_393bd692c9349426_s0.curFragsRev, charCount := 217, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_393bd692c9349426_p1 : BrLaw.Evidencia.escanearParte salto_inc_393bd692c9349426_s0 salto_inc_393bd692c9349426_c1 = some (salto_inc_393bd692c9349426_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_393bd692c9349426_s0) (p := salto_inc_393bd692c9349426_c1) (frag := salto_inc_393bd692c9349426_f1) (n := 84) (by decide +kernel) rfl (by decide)
private theorem salto_inc_393bd692c9349426_fim : BrLaw.Evidencia.finalizarScan salto_inc_393bd692c9349426_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_393bd692c9349426 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_393bd692c9349426_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_393bd692c9349426_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_393bd692c9349426_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_393bd692c9349426_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_393bd692c9349426_fim (by decide +kernel)

-- RES 164/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: II seguido de IV
private def salto_inc_8c000f6580b5f6e4_c0 : String := "II - que tenha recebido, na legislatura, penalidade disciplinar de suspensão de prerrogativas\nregimentais ou de suspensão do exercício do mandato;\n\n"
private def salto_inc_8c000f6580b5f6e4_c1 : String := "IH - que esteja no exercício do mandato na condição de suplente convocado em substituição ao\ntitular;\n\n"
private def salto_inc_8c000f6580b5f6e4_c2 : String := "IV - condenado por improbidade administrativa, por decisão de órgão jurisdicional colegiado,"
def salto_inc_8c000f6580b5f6e4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2020-12-15;164", sourceId := 784, snapshot := "txt/784.txt", sha256 := "23bd8c18951fc21d3f168c2bad11d8f73cd4a4766dc1d698a7b0436c9eb12bba", trechoExato := "", inicio := 2044, fim := 2387, linhaInicio := 71, linhaFim := 77, ponteiroJson := "", trechoPartes := [salto_inc_8c000f6580b5f6e4_c0, salto_inc_8c000f6580b5f6e4_c1, salto_inc_8c000f6580b5f6e4_c2] }
private def salto_inc_8c000f6580b5f6e4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 148, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8c000f6580b5f6e4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_8c000f6580b5f6e4_c0 = some (salto_inc_8c000f6580b5f6e4_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8c000f6580b5f6e4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 251, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8c000f6580b5f6e4_p1 : BrLaw.Evidencia.escanearParte salto_inc_8c000f6580b5f6e4_s0 salto_inc_8c000f6580b5f6e4_c1 = some (salto_inc_8c000f6580b5f6e4_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8c000f6580b5f6e4_f2 : List Char := [Char.ofNat 44, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 115, Char.ofNat 105, Char.ofNat 114, Char.ofNat 117, Char.ofNat 106, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 103, Char.ofNat 114, Char.ofNat 243, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 98, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_8c000f6580b5f6e4_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_8c000f6580b5f6e4_f2 :: salto_inc_8c000f6580b5f6e4_s1.curFragsRev, charCount := 343, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8c000f6580b5f6e4_p2 : BrLaw.Evidencia.escanearParte salto_inc_8c000f6580b5f6e4_s1 salto_inc_8c000f6580b5f6e4_c2 = some (salto_inc_8c000f6580b5f6e4_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_8c000f6580b5f6e4_s1) (p := salto_inc_8c000f6580b5f6e4_c2) (frag := salto_inc_8c000f6580b5f6e4_f2) (n := 92) (by decide +kernel) rfl (by decide)
private theorem salto_inc_8c000f6580b5f6e4_fim : BrLaw.Evidencia.finalizarScan salto_inc_8c000f6580b5f6e4_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_8c000f6580b5f6e4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8c000f6580b5f6e4_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8c000f6580b5f6e4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8c000f6580b5f6e4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8c000f6580b5f6e4_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_8c000f6580b5f6e4_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_8c000f6580b5f6e4_fim (by decide +kernel)

-- LO 4245/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 32: II seguido de IV
def salto_inc_a63b7e3eff8cf786_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2014-06-10;4245", sourceId := 859, snapshot := "txt/859.txt", sha256 := "26ce9875f66d595f8aed464a708e4e35da5ab61269a7caf361f86447e78f9364", trechoExato := "II - Coordenador Pedagógico de Escola;\n\nHI - Coordenador Pedagógico Municipal;\n\nIV - Diretor do CMEI; e", inicio := 26590, fim := 26693, linhaInicio := 617, linhaFim := 621, ponteiroJson := "" }
theorem salto_inc_a63b7e3eff8cf786 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_a63b7e3eff8cf786_evidencia .inciso 200 400 := by decide +kernel

-- LO 4084/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 9: VII seguido de IX
private def salto_inc_c48aad2806eb7cc9_c0 : String := "VII - 1 (um) Secretário Municipal de Saúde dos Municípios da 9º Regional de Saúde,\nindicado pelo Conselho Regional de Secretários Municipais de Saúde - CRMS;\n\n"
private def salto_inc_c48aad2806eb7cc9_c1 : String := "IX - 1 (um) membro indicado pela Secretaria de Estado da Saúde;"
def salto_inc_c48aad2806eb7cc9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2013-05-05;4084", sourceId := 1037, snapshot := "txt/1037.txt", sha256 := "412e5789f329087aff055a763e976da451dfa452f7e3938cfaa7d41719b95d52", trechoExato := "", inicio := 6474, fim := 6696, linhaInicio := 176, linhaFim := 179, ponteiroJson := "", trechoPartes := [salto_inc_c48aad2806eb7cc9_c0, salto_inc_c48aad2806eb7cc9_c1] }
private def salto_inc_c48aad2806eb7cc9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c48aad2806eb7cc9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_c48aad2806eb7cc9_c0 = some (salto_inc_c48aad2806eb7cc9_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c48aad2806eb7cc9_f1 : List Char := [Char.ofNat 59, Char.ofNat 101, Char.ofNat 100, Char.ofNat 250, Char.ofNat 97, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 98, Char.ofNat 109, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 41, Char.ofNat 109, Char.ofNat 117, Char.ofNat 40, Char.ofNat 32, Char.ofNat 49, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73]
private def salto_inc_c48aad2806eb7cc9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_c48aad2806eb7cc9_f1 :: salto_inc_c48aad2806eb7cc9_s0.curFragsRev, charCount := 222, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c48aad2806eb7cc9_p1 : BrLaw.Evidencia.escanearParte salto_inc_c48aad2806eb7cc9_s0 salto_inc_c48aad2806eb7cc9_c1 = some (salto_inc_c48aad2806eb7cc9_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_c48aad2806eb7cc9_s0) (p := salto_inc_c48aad2806eb7cc9_c1) (frag := salto_inc_c48aad2806eb7cc9_f1) (n := 63) (by decide +kernel) rfl (by decide)
private theorem salto_inc_c48aad2806eb7cc9_fim : BrLaw.Evidencia.finalizarScan salto_inc_c48aad2806eb7cc9_s1 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem salto_inc_c48aad2806eb7cc9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_c48aad2806eb7cc9_evidencia .inciso 700 900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c48aad2806eb7cc9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c48aad2806eb7cc9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_c48aad2806eb7cc9_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_c48aad2806eb7cc9_fim (by decide +kernel)

-- LO 2590/2002 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IX
def salto_inc_e0e478983084c46b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2002-05-22;2590", sourceId := 5154, snapshot := "txt/5154.txt", sha256 := "e85b89bfc8f91d85d4cb4b2a063dc8c079714c82877de7f0df49f095c506945c", trechoExato := "I- deixar de cumprir a exigência do art. 2º desta Lei;\n\nIX - substituir os fins estatutários ou negar-se a prestar serviços nestes compreendidos ou", inicio := 1218, fim := 1365, linhaInicio := 34, linhaFim := 36, ponteiroJson := "" }
theorem salto_inc_e0e478983084c46b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e0e478983084c46b_evidencia .inciso 100 900 := by decide +kernel

end BrLaw.Achados.Foz
