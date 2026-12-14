import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mis

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mis

-- RES 6/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 9: II seguido de IV
def salto_inc_04f1f46b33925778_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-09-28;6", sourceId := 866, snapshot := "txt/866.txt", sha256 := "19d9a709a12ec7e142ae6edc39c9173bfd456e00244c3f3ef0735961375e02a9", trechoExato := "II - elaborar o Plano Anual;\nHI - definir metodologia;\nIV - acompanhar a execução;", inicio := 2968, fim := 3050, linhaInicio := 89, linhaFim := 91, ponteiroJson := "" }
theorem salto_inc_04f1f46b33925778 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_04f1f46b33925778_evidencia .inciso 200 400 := by decide +kernel

-- RES 14/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 10: V seguido de VII
def salto_inc_2d8e2ac13c106934_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;14", sourceId := 889, snapshot := "txt/889.txt", sha256 := "f3a31580371be687247775bd3b92dd4c1eef1d311e277bdd59ba73fc4abb4aa1", trechoExato := "V — determinar ou propor diligências;\n\nVI —- solicitar informações aos órgãos e entidades municipais;\n\nVII — analisar as manifestações apresentadas na consulta pública;", inicio := 11167, fim := 11335, linhaInicio := 277, linhaFim := 281, ponteiroJson := "" }
theorem salto_inc_2d8e2ac13c106934 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2d8e2ac13c106934_evidencia .inciso 500 700 := by decide +kernel

-- RES 14/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 25: I seguido de IV
private def salto_inc_4b2ac521c31910bf_c0 : String := "I — abertura da sessão e verificação do quórum;\n\nH — leitura da identificação do processo e do exercício financeiro;\n\n"
private def salto_inc_4b2ac521c31910bf_c1 : String := "HI — apresentação do relatório e das conclusões do parecer prévio e do parecer\nconclusivo da comissão instrutória;\n\n"
private def salto_inc_4b2ac521c31910bf_c2 : String := "IV — exposição dos pontos relevantes da defesa, das alegações finais e das"
def salto_inc_4b2ac521c31910bf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;14", sourceId := 889, snapshot := "txt/889.txt", sha256 := "f3a31580371be687247775bd3b92dd4c1eef1d311e277bdd59ba73fc4abb4aa1", trechoExato := "", inicio := 28938, fim := 29246, linhaInicio := 695, linhaFim := 702, ponteiroJson := "", trechoPartes := [salto_inc_4b2ac521c31910bf_c0, salto_inc_4b2ac521c31910bf_c1, salto_inc_4b2ac521c31910bf_c2] }
private def salto_inc_4b2ac521c31910bf_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 118, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4b2ac521c31910bf_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_4b2ac521c31910bf_c0 = some (salto_inc_4b2ac521c31910bf_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4b2ac521c31910bf_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 234, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4b2ac521c31910bf_p1 : BrLaw.Evidencia.escanearParte salto_inc_4b2ac521c31910bf_s0 salto_inc_4b2ac521c31910bf_c1 = some (salto_inc_4b2ac521c31910bf_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4b2ac521c31910bf_f2 : List Char := [Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 118, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_4b2ac521c31910bf_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_4b2ac521c31910bf_f2 :: salto_inc_4b2ac521c31910bf_s1.curFragsRev, charCount := 308, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4b2ac521c31910bf_p2 : BrLaw.Evidencia.escanearParte salto_inc_4b2ac521c31910bf_s1 salto_inc_4b2ac521c31910bf_c2 = some (salto_inc_4b2ac521c31910bf_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_4b2ac521c31910bf_s1) (p := salto_inc_4b2ac521c31910bf_c2) (frag := salto_inc_4b2ac521c31910bf_f2) (n := 74) (by decide +kernel) rfl (by decide)
private theorem salto_inc_4b2ac521c31910bf_fim : BrLaw.Evidencia.finalizarScan salto_inc_4b2ac521c31910bf_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_4b2ac521c31910bf : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_4b2ac521c31910bf_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4b2ac521c31910bf_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4b2ac521c31910bf_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4b2ac521c31910bf_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_4b2ac521c31910bf_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_4b2ac521c31910bf_fim (by decide +kernel)

-- RES 6/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 21: II seguido de IV
def salto_inc_79217f8a061764ef_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-09-28;6", sourceId := 866, snapshot := "txt/866.txt", sha256 := "19d9a709a12ec7e142ae6edc39c9173bfd456e00244c3f3ef0735961375e02a9", trechoExato := "II - risco;\nHI - materialidade;\nIV - denúncias;", inicio := 5341, fim := 5388, linhaInicio := 172, linhaFim := 174, ponteiroJson := "" }
theorem salto_inc_79217f8a061764ef : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_79217f8a061764ef_evidencia .inciso 200 400 := by decide +kernel

-- RES 11/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
def salto_inc_97bfbe5fee97fdad_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;11", sourceId := 886, snapshot := "txt/886.txt", sha256 := "33fc48233652b4d9e0471ebfe2271239b9898bddb47a3a16673583b3cdbb52e5", trechoExato := "II — adoção de procedimentos objetivos, ágeis, transparentes e de fácil\ncompreensão;\nIV — observância dos prazos legais para atendimento das solicitações;", inicio := 1080, fim := 1234, linhaInicio := 36, linhaFim := 38, ponteiroJson := "" }
theorem salto_inc_97bfbe5fee97fdad : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_97bfbe5fee97fdad_evidencia .inciso 200 400 := by decide +kernel

-- RES 7/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
def salto_inc_ac6fdabcf7686d02_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-10-26;7", sourceId := 876, snapshot := "txt/876.txt", sha256 := "b1cfcffa0c42df1479953e76621ab3a8d12227416096eb52a43db5e4b5402d61", trechoExato := "I — a descrição das ações de capacitação previstas;\nH —o público-alvo;\nHI — a justificativa da necessidade institucional;\nIV — a estimativa de custos;", inicio := 1295, fim := 1445, linhaInicio := 26, linhaFim := 29, ponteiroJson := "" }
theorem salto_inc_ac6fdabcf7686d02 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ac6fdabcf7686d02_evidencia .inciso 100 400 := by decide +kernel

-- RES 11/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
private def salto_inc_c0bf6055853529b7_c0 : String := "II — legislação, atos normativos e demais atos oficiais da Câmara;\nHI — informações sobre receitas, despesas, execução orçamentária e financeira;\n"
private def salto_inc_c0bf6055853529b7_c1 : String := "IV — procedimentos licitatórios, contratos, atas, dispensas, inexigibilidades e"
def salto_inc_c0bf6055853529b7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;11", sourceId := 886, snapshot := "txt/886.txt", sha256 := "33fc48233652b4d9e0471ebfe2271239b9898bddb47a3a16673583b3cdbb52e5", trechoExato := "", inicio := 2592, fim := 2817, linhaInicio := 65, linhaFim := 67, ponteiroJson := "", trechoPartes := [salto_inc_c0bf6055853529b7_c0, salto_inc_c0bf6055853529b7_c1] }
private def salto_inc_c0bf6055853529b7_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 146, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c0bf6055853529b7_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_c0bf6055853529b7_c0 = some (salto_inc_c0bf6055853529b7_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c0bf6055853529b7_f1 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 105, Char.ofNat 103, Char.ofNat 105, Char.ofNat 120, Char.ofNat 101, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 243, Char.ofNat 116, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_c0bf6055853529b7_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_c0bf6055853529b7_f1 :: salto_inc_c0bf6055853529b7_s0.curFragsRev, charCount := 225, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c0bf6055853529b7_p1 : BrLaw.Evidencia.escanearParte salto_inc_c0bf6055853529b7_s0 salto_inc_c0bf6055853529b7_c1 = some (salto_inc_c0bf6055853529b7_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_c0bf6055853529b7_s0) (p := salto_inc_c0bf6055853529b7_c1) (frag := salto_inc_c0bf6055853529b7_f1) (n := 79) (by decide +kernel) rfl (by decide)
private theorem salto_inc_c0bf6055853529b7_fim : BrLaw.Evidencia.finalizarScan salto_inc_c0bf6055853529b7_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_c0bf6055853529b7 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_c0bf6055853529b7_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c0bf6055853529b7_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c0bf6055853529b7_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_c0bf6055853529b7_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_c0bf6055853529b7_fim (by decide +kernel)

end BrLaw.Achados.Mis
