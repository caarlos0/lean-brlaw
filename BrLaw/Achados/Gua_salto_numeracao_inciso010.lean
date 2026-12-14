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

-- LO 1873/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: II seguido de IV
private def salto_inc_01393b3bdd1b3929_c0 : String := "II — Zelar pela efetiva implantação da política municipal para\ninclusão e acessibilidade da pessoa com deficiência;\n\nTI — Acompanhar o planejamento e avaliar a execução das\n"
private def salto_inc_01393b3bdd1b3929_c1 : String := "políticas municipais de acessibilidade à educação, saúde, trabalho, assistência social,\ntransporte, cultura, turismo, desporto, lazer, urbanismo e outras relativas à pessoa com\n"
private def salto_inc_01393b3bdd1b3929_c2 : String := "deficiência;\n\nIV — Acompanhar a elaboração e fiscalizar a execução da"
def salto_inc_01393b3bdd1b3929_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-04-04;1873", sourceId := 107, snapshot := "txt/107.txt", sha256 := "f844919402a953472654acbc1d32cc1c6ea29c5628f73b69e0f76bd0f7c5dca9", trechoExato := "", inicio := 3588, fim := 4007, linhaInicio := 102, linhaFim := 110, ponteiroJson := "", trechoPartes := [salto_inc_01393b3bdd1b3929_c0, salto_inc_01393b3bdd1b3929_c1, salto_inc_01393b3bdd1b3929_c2] }
private def salto_inc_01393b3bdd1b3929_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 173, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_01393b3bdd1b3929_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_01393b3bdd1b3929_c0 = some (salto_inc_01393b3bdd1b3929_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_01393b3bdd1b3929_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 350, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_01393b3bdd1b3929_p1 : BrLaw.Evidencia.escanearParte salto_inc_01393b3bdd1b3929_s0 salto_inc_01393b3bdd1b3929_c1 = some (salto_inc_01393b3bdd1b3929_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_01393b3bdd1b3929_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 65, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 419, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_01393b3bdd1b3929_p2 : BrLaw.Evidencia.escanearParte salto_inc_01393b3bdd1b3929_s1 salto_inc_01393b3bdd1b3929_c2 = some (salto_inc_01393b3bdd1b3929_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_01393b3bdd1b3929_fim : BrLaw.Evidencia.finalizarScan salto_inc_01393b3bdd1b3929_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_01393b3bdd1b3929 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_01393b3bdd1b3929_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_01393b3bdd1b3929_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_01393b3bdd1b3929_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_01393b3bdd1b3929_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_01393b3bdd1b3929_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_01393b3bdd1b3929_fim (by decide +kernel)

-- LO 1246/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 37: I seguido de V
def salto_inc_188d51df7e46cb57_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2003-12-03;1246", sourceId := 1684, snapshot := "txt/1684.txt", sha256 := "601a92b910e59054c3b666a371b7d8bdaf1a858a708d0a7a0f2863627cc5c84a", trechoExato := "I – exoneração;\nV - aposentadoria;", inicio := 14793, fim := 14827, linhaInicio := 125, linhaFim := 126, ponteiroJson := "" }
theorem salto_inc_188d51df7e46cb57 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_188d51df7e46cb57_evidencia .inciso 100 500 := by decide +kernel

-- LO 1873/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: II seguido de IV
private def salto_inc_756da9d0bdeff303_c0 : String := "II - Dois representantes de entidades de classe da sociedade\ncivil organizada.\n\nHI- Um representante de cada um dos seguintes órgãos\nmunicipais:\n\na) Secretaria Municipal de Saúde;\n\n"
private def salto_inc_756da9d0bdeff303_c1 : String := "b) Secretaria Municipal de Educação;\n\nc) Secretaria Municipal de Assistência Social;\n\nd) Secretaria Municipal de Esportes e Lazer;\n\ne) Secretaria Municipal de Planejamento.\n\n"
private def salto_inc_756da9d0bdeff303_c2 : String := "IV — Um representante da Câmara Municipal."
def salto_inc_756da9d0bdeff303_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-04-04;1873", sourceId := 107, snapshot := "txt/107.txt", sha256 := "f844919402a953472654acbc1d32cc1c6ea29c5628f73b69e0f76bd0f7c5dca9", trechoExato := "", inicio := 6235, fim := 6632, linhaInicio := 177, linhaFim := 193, ponteiroJson := "", trechoPartes := [salto_inc_756da9d0bdeff303_c0, salto_inc_756da9d0bdeff303_c1, salto_inc_756da9d0bdeff303_c2] }
private def salto_inc_756da9d0bdeff303_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_756da9d0bdeff303_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_756da9d0bdeff303_c0 = some (salto_inc_756da9d0bdeff303_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_756da9d0bdeff303_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 355, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_756da9d0bdeff303_p1 : BrLaw.Evidencia.escanearParte salto_inc_756da9d0bdeff303_s0 salto_inc_756da9d0bdeff303_c1 = some (salto_inc_756da9d0bdeff303_s1, [(.cabecalho .alinea 200 false, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false), (.cabecalho .alinea 400 false, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_756da9d0bdeff303_f2 : List Char := [Char.ofNat 46, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 109, Char.ofNat 226, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 109, Char.ofNat 85, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_756da9d0bdeff303_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_756da9d0bdeff303_f2 :: salto_inc_756da9d0bdeff303_s1.curFragsRev, charCount := 397, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_756da9d0bdeff303_p2 : BrLaw.Evidencia.escanearParte salto_inc_756da9d0bdeff303_s1 salto_inc_756da9d0bdeff303_c2 = some (salto_inc_756da9d0bdeff303_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_756da9d0bdeff303_s1) (p := salto_inc_756da9d0bdeff303_c2) (frag := salto_inc_756da9d0bdeff303_f2) (n := 42) (by decide +kernel) rfl (by decide)
private theorem salto_inc_756da9d0bdeff303_fim : BrLaw.Evidencia.finalizarScan salto_inc_756da9d0bdeff303_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_756da9d0bdeff303 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_756da9d0bdeff303_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_756da9d0bdeff303_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_756da9d0bdeff303_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_756da9d0bdeff303_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_756da9d0bdeff303_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_756da9d0bdeff303_fim (by decide +kernel)

-- LO 1828/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_9fe64a8b75f4b762_c0 : String := "II — Disponibilizar transporte coletivo urbano ao Campus, com ponto\n\nde ônibus junto ao terreno;\n\n1/2\n\nEstado do Paraná |\nPREFEITURA MUNICIPAL DE GUAIRA\n\nGuaira\nq\n\n"
private def salto_inc_9fe64a8b75f4b762_c1 : String := "HI - Oferecer para o IFPR sondagem completa e levantamento\ntopográfico do terreno, e o Projeto completo do Campus, padrão IFPR, devidamente aprovado junto\n"
private def salto_inc_9fe64a8b75f4b762_c2 : String := "aos órgãos competentes, como: alvará de construção, alvará do corpo de bombeiros, licença\n\nambiental, aprovação junto a Copel, Sanepar, Saúde, etc.;\n"
private def salto_inc_9fe64a8b75f4b762_c3 : String := "IV — Disponibilizar a infraestrutura mínima do terreno, como luz,"
def salto_inc_9fe64a8b75f4b762_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-05-02;1828", sourceId := 60, snapshot := "txt/60.txt", sha256 := "0e915f52da71820de8dbb087aec635f8276e1bb68d1db2401c9e9b781d4efdc5", trechoExato := "", inicio := 2312, fim := 2845, linhaInicio := 48, linhaFim := 65, ponteiroJson := "", trechoPartes := [salto_inc_9fe64a8b75f4b762_c0, salto_inc_9fe64a8b75f4b762_c1, salto_inc_9fe64a8b75f4b762_c2, salto_inc_9fe64a8b75f4b762_c3] }
private def salto_inc_9fe64a8b75f4b762_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 164, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9fe64a8b75f4b762_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_9fe64a8b75f4b762_c0 = some (salto_inc_9fe64a8b75f4b762_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_9fe64a8b75f4b762_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 319, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9fe64a8b75f4b762_p1 : BrLaw.Evidencia.escanearParte salto_inc_9fe64a8b75f4b762_s0 salto_inc_9fe64a8b75f4b762_c1 = some (salto_inc_9fe64a8b75f4b762_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_9fe64a8b75f4b762_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 468, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9fe64a8b75f4b762_p2 : BrLaw.Evidencia.escanearParte salto_inc_9fe64a8b75f4b762_s1 salto_inc_9fe64a8b75f4b762_c2 = some (salto_inc_9fe64a8b75f4b762_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_9fe64a8b75f4b762_f3 : List Char := [Char.ofNat 44, Char.ofNat 122, Char.ofNat 117, Char.ofNat 108, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 105, Char.ofNat 110, Char.ofNat 237, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 97, Char.ofNat 114, Char.ofNat 102, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 105, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_9fe64a8b75f4b762_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_9fe64a8b75f4b762_f3 :: salto_inc_9fe64a8b75f4b762_s2.curFragsRev, charCount := 533, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9fe64a8b75f4b762_p3 : BrLaw.Evidencia.escanearParte salto_inc_9fe64a8b75f4b762_s2 salto_inc_9fe64a8b75f4b762_c3 = some (salto_inc_9fe64a8b75f4b762_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_9fe64a8b75f4b762_s2) (p := salto_inc_9fe64a8b75f4b762_c3) (frag := salto_inc_9fe64a8b75f4b762_f3) (n := 65) (by decide +kernel) rfl (by decide)
private theorem salto_inc_9fe64a8b75f4b762_fim : BrLaw.Evidencia.finalizarScan salto_inc_9fe64a8b75f4b762_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_9fe64a8b75f4b762 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9fe64a8b75f4b762_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9fe64a8b75f4b762_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9fe64a8b75f4b762_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9fe64a8b75f4b762_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9fe64a8b75f4b762_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_9fe64a8b75f4b762_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_9fe64a8b75f4b762_fim (by decide +kernel)

-- LO 1914/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
def salto_inc_aac16973f019874f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-11-27;1914", sourceId := 148, snapshot := "txt/148.txt", sha256 := "ec3bb36051d5aa8de65f38018370c2ed0dddf0e3f267a97e3071379a7045128c", trechoExato := "II — 1 (um) representante PACS - Programa Agentes\nComunitários de Saúde, indicado pelo Secretário Municipal de Saúde;\n\nIV - 1 (um) representante da Rede de Atenção Primária à Saúde,", inicio := 2927, fim := 3108, linhaInicio := 72, linhaFim := 75, ponteiroJson := "" }
theorem salto_inc_aac16973f019874f : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_aac16973f019874f_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Gua
