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

-- LO 2659/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 16: II seguido de IV
def salto_inc_28a877f4f80bb84a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-09-27;2659", sourceId := 2533, snapshot := "txt/2533.txt", sha256 := "ca68175878b109e1fb37240c71b5a9b0908a70310918dd86969a54ff3592c3d8", trechoExato := "II - por publicação no Orgão Oficial Eletrônico do Município;\n\nIV - por publicação em órgão da imprensa local; ou", inicio := 16869, fim := 16982, linhaInicio := 375, linhaFim := 377, ponteiroJson := "" }
theorem salto_inc_28a877f4f80bb84a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_28a877f4f80bb84a_evidencia .inciso 200 400 := by decide +kernel

-- LO 2318/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 2, parágrafo único: II seguido de IV
def salto_inc_7c37e1d6e00ec37c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-04-24;2318", sourceId := 1555, snapshot := "txt/1555.txt", sha256 := "b66371ffc30fe7fa7aac4df51a4c9fed6b0c43ad32a76ce78dae2ddffb28b965", trechoExato := "II — de mais 10 (dez) de Farmacêutico-B ioquímico (I, II e III);\n\nIV — de mais 10 (dez) de Técnico em Enfermagem (1, II e TIN).", inicio := 1068, fim := 1195, linhaInicio := 28, linhaFim := 30, ponteiroJson := "" }
theorem salto_inc_7c37e1d6e00ec37c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7c37e1d6e00ec37c_evidencia .inciso 200 400 := by decide +kernel

-- LO 8/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: IV seguido de VI
private def salto_inc_c21beba6872cf497_c0 : String := "IV — da quadra nº 218:\n\na) lotes urbanos nºs 11 e 22, com área de 214,93 m? (duzentos e\nquatorze metros e noventa e três decímetros quadrados) cada;\n\n"
private def salto_inc_c21beba6872cf497_c1 : String := "b) lote urbano nº 53, com área de 219,07 m? (duzentos e\ndezenove metros e sete decímetros quadrados);\n\nc) lotes urbanos nºs 62, 71, 80, 89 e 98, com área de 291,24 m?\n"
private def salto_inc_c21beba6872cf497_c2 : String := "(duzentos e noventa e um metros e vinte e quatro decímetros quadrados) cada;\n\nd) lote urbano nº 107, com área de 277,60 m? (duzentos e setenta\n"
private def salto_inc_c21beba6872cf497_c3 : String := "e sete metros e sessenta decímetros quadrados); 7\n\nmae (2d Estado do Paraná\n\ne) lote urbano nº 116, com área de 208,82 m? (duzentos e oito\nmetros e oitenta e dois decímetros quadrados).\n\n"
private def salto_inc_c21beba6872cf497_c4 : String := "V-— da quadra nº 219:\n\na) lotes urbanos nºs 13 e 46, com área de 253,46 m? (duzentos e\ncinquenta e três metros e quarenta e seis decímetros quadrados) cada;\n\n"
private def salto_inc_c21beba6872cf497_c5 : String := "b) lotes urbanos nºs 55, 64, 73, 82, 91, 100, 109, 118 e 128, com\nárea de 227,50 m? (duzentos e vinte e sete metros e cinquenta decímetros quadrados)\ncada;\n\n"
private def salto_inc_c21beba6872cf497_c6 : String := "c) lote urbano nº 158, com área de 275,13 m2 (duzentos e setenta\ne cinco metros e treze decímetros quadrados);\n\nd) lote urbano nº 170, com área de 301,22 m2 (trezentos e um\n"
private def salto_inc_c21beba6872cf497_c7 : String := "metros e vinte e dois decímetros quadrados).\n\nVI — da quadra nº 220:"
def salto_inc_c21beba6872cf497_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-02-26;8", sourceId := 25, snapshot := "txt/25.txt", sha256 := "71318b265da6f72bc9eaf8c1564f97531ef80b5323363a8b532470bf4f50757b", trechoExato := "", inicio := 1628, fim := 2831, linhaInicio := 51, linhaFim := 85, ponteiroJson := "", trechoPartes := [salto_inc_c21beba6872cf497_c0, salto_inc_c21beba6872cf497_c1, salto_inc_c21beba6872cf497_c2, salto_inc_c21beba6872cf497_c3, salto_inc_c21beba6872cf497_c4, salto_inc_c21beba6872cf497_c5, salto_inc_c21beba6872cf497_c6, salto_inc_c21beba6872cf497_c7] }
private def salto_inc_c21beba6872cf497_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 150, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_c21beba6872cf497_c0 = some (salto_inc_c21beba6872cf497_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c21beba6872cf497_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 317, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p1 : BrLaw.Evidencia.escanearParte salto_inc_c21beba6872cf497_s0 salto_inc_c21beba6872cf497_c1 = some (salto_inc_c21beba6872cf497_s1, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 300 false, false)]) := by decide +kernel
private def salto_inc_c21beba6872cf497_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 460, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p2 : BrLaw.Evidencia.escanearParte salto_inc_c21beba6872cf497_s1 salto_inc_c21beba6872cf497_c2 = some (salto_inc_c21beba6872cf497_s2, [(.texto, false), (.texto, false), (.cabecalho .alinea 400 false, false)]) := by decide +kernel
private def salto_inc_c21beba6872cf497_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 647, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p3 : BrLaw.Evidencia.escanearParte salto_inc_c21beba6872cf497_s2 salto_inc_c21beba6872cf497_c3 = some (salto_inc_c21beba6872cf497_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c21beba6872cf497_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 805, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p4 : BrLaw.Evidencia.escanearParte salto_inc_c21beba6872cf497_s3 salto_inc_c21beba6872cf497_c4 = some (salto_inc_c21beba6872cf497_s4, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c21beba6872cf497_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 962, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p5 : BrLaw.Evidencia.escanearParte salto_inc_c21beba6872cf497_s4 salto_inc_c21beba6872cf497_c5 = some (salto_inc_c21beba6872cf497_s5, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c21beba6872cf497_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1135, lineCount := 32, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p6 : BrLaw.Evidencia.escanearParte salto_inc_c21beba6872cf497_s5 salto_inc_c21beba6872cf497_c6 = some (salto_inc_c21beba6872cf497_s6, [(.cabecalho .alinea 300 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 400 false, false)]) := by decide +kernel
private def salto_inc_c21beba6872cf497_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 48, Char.ofNat 50, Char.ofNat 50, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]], charCount := 1203, lineCount := 34, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c21beba6872cf497_p7 : BrLaw.Evidencia.escanearParte salto_inc_c21beba6872cf497_s6 salto_inc_c21beba6872cf497_c7 = some (salto_inc_c21beba6872cf497_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_c21beba6872cf497_fim : BrLaw.Evidencia.finalizarScan salto_inc_c21beba6872cf497_s7 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_c21beba6872cf497 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_c21beba6872cf497_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c21beba6872cf497_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_c21beba6872cf497_s7)))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_c21beba6872cf497_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 97: I seguido de IV
private def salto_inc_c541bed907a1ed80_c0 : String := "I — mobilizar e catalisar a ação cooperativa e integrada dos diversos setores\ne agentes sociais e econômicos;\n\n"
private def salto_inc_c541bed907a1ed80_c1 : String := "IH — coordenar e articular ações com os órgãos públicos estaduais e federais;\n\nNI — incentivar a organização da sociedade civil na perspectiva de ampliar\n"
private def salto_inc_c541bed907a1ed80_c2 : String := "os canais de comunicação e participação popular;\n\nIV — coordenar o processo de formulação de planos e projetos para o"
def salto_inc_c541bed907a1ed80_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 73641, fim := 74023, linhaInicio := 1879, linhaFim := 1887, ponteiroJson := "", trechoPartes := [salto_inc_c541bed907a1ed80_c0, salto_inc_c541bed907a1ed80_c1, salto_inc_c541bed907a1ed80_c2] }
private def salto_inc_c541bed907a1ed80_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 111, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c541bed907a1ed80_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_c541bed907a1ed80_c0 = some (salto_inc_c541bed907a1ed80_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c541bed907a1ed80_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 265, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c541bed907a1ed80_p1 : BrLaw.Evidencia.escanearParte salto_inc_c541bed907a1ed80_s0 salto_inc_c541bed907a1ed80_c1 = some (salto_inc_c541bed907a1ed80_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c541bed907a1ed80_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 382, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c541bed907a1ed80_p2 : BrLaw.Evidencia.escanearParte salto_inc_c541bed907a1ed80_s1 salto_inc_c541bed907a1ed80_c2 = some (salto_inc_c541bed907a1ed80_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_c541bed907a1ed80_fim : BrLaw.Evidencia.finalizarScan salto_inc_c541bed907a1ed80_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_c541bed907a1ed80 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_c541bed907a1ed80_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c541bed907a1ed80_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c541bed907a1ed80_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c541bed907a1ed80_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_c541bed907a1ed80_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_c541bed907a1ed80_fim (by decide +kernel)

-- LO 127/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 9, parágrafo único: II seguido de IV
def salto_inc_d945ce4c27e3155a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-12-12;127", sourceId := 1120, snapshot := "txt/1120.txt", sha256 := "a48dce594afae192aa6072ed8e917f1c1f134032ebe2bf7e612ca8285516f3ca", trechoExato := "II - ao cálculo dos índices atribuídos;\n\nHI - ao valor da contribuição;\n\nIV - ao número de prestações.", inicio := 6392, fim := 6494, linhaInicio := 134, linhaFim := 138, ponteiroJson := "" }
theorem salto_inc_d945ce4c27e3155a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_d945ce4c27e3155a_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Tol
