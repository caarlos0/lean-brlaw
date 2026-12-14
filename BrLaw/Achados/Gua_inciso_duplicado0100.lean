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

-- LO 1615/2008 | verificada_no_kernel | Inciso duplicado em Art. 4: I
private def inc_dup_2563892c060c4ac1_c0 : String := "I- A abrir no curso da execução orçamentária de 2009, créditos\nadicionais até o limite de 25% da despesa total fixada por esta Lei;\n\n"
private def inc_dup_2563892c060c4ac1_c1 : String := "I - A utilizar os recursos vinculados à conta de reserva de"
def inc_dup_2563892c060c4ac1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-12-22;1615", sourceId := 2536, snapshot := "txt/2536.txt", sha256 := "fa3e87dadbcd174e78e54807cc02f0038ac26ed142cb6f56e22800982ac9061c", trechoExato := "", inicio := 15317, fim := 15509, linhaInicio := 469, linhaFim := 472, ponteiroJson := "", trechoPartes := [inc_dup_2563892c060c4ac1_c0, inc_dup_2563892c060c4ac1_c1] }
private def inc_dup_2563892c060c4ac1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 133, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2563892c060c4ac1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_2563892c060c4ac1_c0 = some (inc_dup_2563892c060c4ac1_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2563892c060c4ac1_f1 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_2563892c060c4ac1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_2563892c060c4ac1_f1 :: inc_dup_2563892c060c4ac1_s0.curFragsRev, charCount := 192, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2563892c060c4ac1_p1 : BrLaw.Evidencia.escanearParte inc_dup_2563892c060c4ac1_s0 inc_dup_2563892c060c4ac1_c1 = some (inc_dup_2563892c060c4ac1_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_2563892c060c4ac1_s0) (p := inc_dup_2563892c060c4ac1_c1) (frag := inc_dup_2563892c060c4ac1_f1) (n := 59) (by decide +kernel) rfl (by decide)
private theorem inc_dup_2563892c060c4ac1_fim : BrLaw.Evidencia.finalizarScan inc_dup_2563892c060c4ac1_s1 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_2563892c060c4ac1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2563892c060c4ac1_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2563892c060c4ac1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2563892c060c4ac1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_2563892c060c4ac1_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_2563892c060c4ac1_fim (by decide +kernel)

-- LO 1814/2013 | verificada_no_kernel | Inciso duplicado em Art. 1: VII
def inc_dup_8b4f026799deea3b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-04-02;1814", sourceId := 46, snapshot := "txt/46.txt", sha256 := "55e0397bd1aed7ef79e202be1dfbfa043d7069663ba38ec52acf915acc6429ab", trechoExato := "VII - FONTE 31850 REPASSE RECURSOS FIA GOV PR;\n\nVII - FONTE 31851CONVENIO770326/2012 MESPORTE - Aquisição de", inicio := 1939, fim := 2047, linhaInicio := 55, linhaFim := 57, ponteiroJson := "" }
theorem inc_dup_8b4f026799deea3b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8b4f026799deea3b_evidencia .inciso [700] := by decide +kernel

-- LO 1838/2013 | verificada_no_kernel | Inciso duplicado em Art. 24: VII
private def inc_dup_ae92a38f0ebd2309_c0 : String := "VII - evolução da despesa do Orçamento Fiscal, segundo as categorias\neconômicas e os grupos de natureza de despesa;\n\n"
private def inc_dup_ae92a38f0ebd2309_c1 : String := "VII — despesa do Orçamento Fiscal, segundo a função, a subfunção, O"
def inc_dup_ae92a38f0ebd2309_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-07-01;1838", sourceId := 70, snapshot := "txt/70.txt", sha256 := "87c51cce435fca00e91a9ec762facebac69a4bfcf142589deddd1f87bd4e1b40", trechoExato := "", inicio := 18506, fim := 18690, linhaInicio := 515, linhaFim := 518, ponteiroJson := "", trechoPartes := [inc_dup_ae92a38f0ebd2309_c0, inc_dup_ae92a38f0ebd2309_c1] }
private def inc_dup_ae92a38f0ebd2309_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 117, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ae92a38f0ebd2309_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_ae92a38f0ebd2309_c0 = some (inc_dup_ae92a38f0ebd2309_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ae92a38f0ebd2309_f1 : List Char := [Char.ofNat 79, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 98, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 79, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_ae92a38f0ebd2309_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_ae92a38f0ebd2309_f1 :: inc_dup_ae92a38f0ebd2309_s0.curFragsRev, charCount := 184, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ae92a38f0ebd2309_p1 : BrLaw.Evidencia.escanearParte inc_dup_ae92a38f0ebd2309_s0 inc_dup_ae92a38f0ebd2309_c1 = some (inc_dup_ae92a38f0ebd2309_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_ae92a38f0ebd2309_s0) (p := inc_dup_ae92a38f0ebd2309_c1) (frag := inc_dup_ae92a38f0ebd2309_f1) (n := 67) (by decide +kernel) rfl (by decide)
private theorem inc_dup_ae92a38f0ebd2309_fim : BrLaw.Evidencia.finalizarScan inc_dup_ae92a38f0ebd2309_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_ae92a38f0ebd2309 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_ae92a38f0ebd2309_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ae92a38f0ebd2309_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ae92a38f0ebd2309_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_ae92a38f0ebd2309_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_ae92a38f0ebd2309_fim (by decide +kernel)

-- LO 1912/2014 | verificada_no_kernel | Inciso duplicado em Art. 8: I
def inc_dup_d4b6844ec01f677e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-11-03;1912", sourceId := 146, snapshot := "txt/146.txt", sha256 := "58c5364475f39e7b2c38a9a83a69b765e26a12d15015381370a1dbf99270ca7a", trechoExato := "I- a pedido;\nII — pela aposentadoria do servidor;\nIN\n\nI — na hipótese de reincidência quanto à inobservância das disposições de", inicio := 2603, fim := 2730, linhaInicio := 95, linhaFim := 99, ponteiroJson := "" }
theorem inc_dup_d4b6844ec01f677e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_d4b6844ec01f677e_evidencia .inciso [100] := by decide +kernel

-- LO 2015/2017 | verificada_no_kernel | Inciso duplicado em Art. 24: IV, V
private def inc_dup_f27f83112dcfc96d_c0 : String := "IV — Anexo do Orçamento de Investimento a que se refere o inciso II\ndo $ 5.º do artigo165 da Constituição Federal, na forma definida nesta\nLei;\n\n"
private def inc_dup_f27f83112dcfc96d_c1 : String := "V — Discriminação da legislação da receita e da despesa, referente ao\nOrçamento Fiscal.\n\n8 1º Os quadros orçamentários a que se refere o inciso II deste artigo,\n"
private def inc_dup_f27f83112dcfc96d_c2 : String := "incluindo osquadros a que se referem o inciso IIIdo artigo22 da Lei\nFederal n. 4.320, de 17 de março de 1964, são os seguintes:\n\nI Resumo das receitas do Orçamento Fiscal, por categoria\n"
private def inc_dup_f27f83112dcfc96d_c3 : String := "econômica;\n\nIH — Resumo das despesas do Orçamento Fiscal, por categoria\neconômica;\n\nHI — receita e despesa do Orçamento Fiscal, segundo as categorias\n"
private def inc_dup_f27f83112dcfc96d_c4 : String := "econômicas, conforme Anexo I da Lei Federal n. 4.320, de 17 de\nmarço de 1964;\n\nhttp://www .diariomunicipal.com.br/amp/materia/E8A78E40 07/07/2017\n\n"
private def inc_dup_f27f83112dcfc96d_c5 : String := "Prefeitura Municipal de Guaira Page 7 of 14\n\nIV — Evolução da receita do Orçamento Fiscal, segundo as categorias\neconômicas e seu desdobramento em fontes;\n\n"
private def inc_dup_f27f83112dcfc96d_c6 : String := "V — Receita do Orçamento Fiscal, de acordo com a classificação"
def inc_dup_f27f83112dcfc96d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-07-06;2015", sourceId := 266, snapshot := "txt/266.txt", sha256 := "f2d1e5313735980bf228972b04248dd1b9206e52c878c7d3aa80765af0f5f0e2", trechoExato := "", inicio := 16274, fim := 17281, linhaInicio := 412, linhaFim := 440, ponteiroJson := "", trechoPartes := [inc_dup_f27f83112dcfc96d_c0, inc_dup_f27f83112dcfc96d_c1, inc_dup_f27f83112dcfc96d_c2, inc_dup_f27f83112dcfc96d_c3, inc_dup_f27f83112dcfc96d_c4, inc_dup_f27f83112dcfc96d_c5, inc_dup_f27f83112dcfc96d_c6] }
private def inc_dup_f27f83112dcfc96d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 145, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f27f83112dcfc96d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f27f83112dcfc96d_c0 = some (inc_dup_f27f83112dcfc96d_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f27f83112dcfc96d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_f27f83112dcfc96d_p1 : BrLaw.Evidencia.escanearParte inc_dup_f27f83112dcfc96d_s0 inc_dup_f27f83112dcfc96d_c1 = some (inc_dup_f27f83112dcfc96d_s1, [(.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f27f83112dcfc96d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 492, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f27f83112dcfc96d_p2 : BrLaw.Evidencia.escanearParte inc_dup_f27f83112dcfc96d_s1 inc_dup_f27f83112dcfc96d_c2 = some (inc_dup_f27f83112dcfc96d_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f27f83112dcfc96d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 642, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f27f83112dcfc96d_p3 : BrLaw.Evidencia.escanearParte inc_dup_f27f83112dcfc96d_s2 inc_dup_f27f83112dcfc96d_c3 = some (inc_dup_f27f83112dcfc96d_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f27f83112dcfc96d_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 789, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f27f83112dcfc96d_p4 : BrLaw.Evidencia.escanearParte inc_dup_f27f83112dcfc96d_s3 inc_dup_f27f83112dcfc96d_c4 = some (inc_dup_f27f83112dcfc96d_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f27f83112dcfc96d_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 945, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f27f83112dcfc96d_p5 : BrLaw.Evidencia.escanearParte inc_dup_f27f83112dcfc96d_s4 inc_dup_f27f83112dcfc96d_c5 = some (inc_dup_f27f83112dcfc96d_s5, [(.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f27f83112dcfc96d_f6 : List Char := [Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 79, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86]
private def inc_dup_f27f83112dcfc96d_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_f27f83112dcfc96d_f6 :: inc_dup_f27f83112dcfc96d_s5.curFragsRev, charCount := 1007, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f27f83112dcfc96d_p6 : BrLaw.Evidencia.escanearParte inc_dup_f27f83112dcfc96d_s5 inc_dup_f27f83112dcfc96d_c6 = some (inc_dup_f27f83112dcfc96d_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_f27f83112dcfc96d_s5) (p := inc_dup_f27f83112dcfc96d_c6) (frag := inc_dup_f27f83112dcfc96d_f6) (n := 62) (by decide +kernel) rfl (by decide)
private theorem inc_dup_f27f83112dcfc96d_fim : BrLaw.Evidencia.finalizarScan inc_dup_f27f83112dcfc96d_s6 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem inc_dup_f27f83112dcfc96d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f27f83112dcfc96d_evidencia .inciso [400, 500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f27f83112dcfc96d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f27f83112dcfc96d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f27f83112dcfc96d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f27f83112dcfc96d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f27f83112dcfc96d_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f27f83112dcfc96d_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f27f83112dcfc96d_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f27f83112dcfc96d_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f27f83112dcfc96d_fim (by decide +kernel)

end BrLaw.Achados.Gua
