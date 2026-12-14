import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LO 4351/2011 | verificada_no_kernel | Salto na numeração de incisos em Art. 22, § 4º: I seguido de III
private def salto_inc_220e8b664c55738d_c0 : String := "I - 01 representante do Chefe do Poder Executivo, a quem caberá a presidência;\n\x0c                II - 01 representante da Procuradoria Geral;\n"
private def salto_inc_220e8b664c55738d_c1 : String := "                III - 01 representante da unidade administrativa responsável pelos Recursos"
def salto_inc_220e8b664c55738d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2011-08-20;4351", sourceId := 1300, snapshot := "txt/1300.txt", sha256 := "151d047656480ed0728ff04007ebc0dc554f5ef3b7701cee0651fce981b6ddba", trechoExato := "", inicio := 12992, fim := 13224, linhaInicio := 322, linhaFim := 324, ponteiroJson := "", trechoPartes := [salto_inc_220e8b664c55738d_c0, salto_inc_220e8b664c55738d_c1] }
private def salto_inc_220e8b664c55738d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 141, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_220e8b664c55738d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_220e8b664c55738d_c0 = some (salto_inc_220e8b664c55738d_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_220e8b664c55738d_f1 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 225, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 49, Char.ofNat 48, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_220e8b664c55738d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_220e8b664c55738d_f1 :: salto_inc_220e8b664c55738d_s0.curFragsRev, charCount := 232, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_220e8b664c55738d_p1 : BrLaw.Evidencia.escanearParte salto_inc_220e8b664c55738d_s0 salto_inc_220e8b664c55738d_c1 = some (salto_inc_220e8b664c55738d_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_220e8b664c55738d_s0) (p := salto_inc_220e8b664c55738d_c1) (frag := salto_inc_220e8b664c55738d_f1) (n := 91) (by decide +kernel) rfl (by decide)
private theorem salto_inc_220e8b664c55738d_fim : BrLaw.Evidencia.finalizarScan salto_inc_220e8b664c55738d_s1 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem salto_inc_220e8b664c55738d : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_220e8b664c55738d_evidencia .inciso 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_220e8b664c55738d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_220e8b664c55738d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_220e8b664c55738d_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_220e8b664c55738d_fim (by decide +kernel)

-- LO 5711/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
private def salto_inc_8cc3d6241a553422_c0 : String := "II - Contratação de pequenos serviços de terceiros (pessoa física ou jurídica);\n|| - Despesas com transporte, pedágio, estacionamento e similares,\n"
private def salto_inc_8cc3d6241a553422_c1 : String := "vinculadas ao cumprimento de agendas institucionais;\nIV - Despesas de alimentação e hospedagem realizadas fora da sede do"
def salto_inc_8cc3d6241a553422_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-09-22;5711", sourceId := 14403, snapshot := "txt/14403.txt", sha256 := "5a7b3c856edeb31832eda4fdea105c2ea6464256947c69823e031133b413d7bd", trechoExato := "", inicio := 4741, fim := 5009, linhaInicio := 87, linhaFim := 90, ponteiroJson := "", trechoPartes := [salto_inc_8cc3d6241a553422_c0, salto_inc_8cc3d6241a553422_c1] }
private def salto_inc_8cc3d6241a553422_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 147, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_8cc3d6241a553422_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_8cc3d6241a553422_c0 = some (salto_inc_8cc3d6241a553422_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8cc3d6241a553422_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 103, Char.ofNat 97, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 111, Char.ofNat 104, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 268, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8cc3d6241a553422_p1 : BrLaw.Evidencia.escanearParte salto_inc_8cc3d6241a553422_s0 salto_inc_8cc3d6241a553422_c1 = some (salto_inc_8cc3d6241a553422_s1, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_8cc3d6241a553422_fim : BrLaw.Evidencia.finalizarScan salto_inc_8cc3d6241a553422_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_8cc3d6241a553422 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8cc3d6241a553422_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8cc3d6241a553422_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8cc3d6241a553422_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_8cc3d6241a553422_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_8cc3d6241a553422_fim (by decide +kernel)

-- LO 5023/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 18: III seguido de V
def salto_inc_b0d2d2f89969ae1c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2018-03-16;5023", sourceId := 9326, snapshot := "txt/9326.txt", sha256 := "1e3e54eb001b90c1edae13da5a30a0c1fcbb67cff661b07400591f627acf8870", trechoExato := "III - Plenária;\nV - Secretaria Executiva.", inicio := 21185, fim := 21226, linhaInicio := 341, linhaFim := 342, ponteiroJson := "" }
theorem salto_inc_b0d2d2f89969ae1c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_b0d2d2f89969ae1c_evidencia .inciso 300 500 := by decide +kernel

-- LO 4462/2012 | verificada_no_kernel | Salto na numeração de incisos em Art. 11: X seguido de XII
private def salto_inc_eaa9612193cf8560_c0 : String := "X - descrição sucinta da competência de cada unidade administrativa e\nrespectiva legislação pertinente;\n"
private def salto_inc_eaa9612193cf8560_c1 : String := "                                                                           (Segue/Fls.05)\n                                       (Projeto de Lei nº 038/2012, de 12/04/2012-Fls.05)\n"
private def salto_inc_eaa9612193cf8560_c2 : String := "\x0c               XI - Demonstrativo das Despesas Obrigatórias de Caráter Continuado que\nserão geradas, com indicação das medidas de compensação (art. 5° II da LRF);\n"
private def salto_inc_eaa9612193cf8560_c3 : String := "               XII - Demonstrativo dos Riscos Fiscais (art. 5°, III);"
def salto_inc_eaa9612193cf8560_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2012-06-26;4462", sourceId := 1473, snapshot := "txt/1473.txt", sha256 := "86c9b9dbce0374ca54206989436cf6a12cceb6bd4910d912fa1e6b22f50e3021", trechoExato := "", inicio := 9809, fim := 10326, linhaInicio := 218, linhaFim := 224, ponteiroJson := "", trechoPartes := [salto_inc_eaa9612193cf8560_c0, salto_inc_eaa9612193cf8560_c1, salto_inc_eaa9612193cf8560_c2, salto_inc_eaa9612193cf8560_c3] }
private def salto_inc_eaa9612193cf8560_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 104, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_eaa9612193cf8560_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_eaa9612193cf8560_c0 = some (salto_inc_eaa9612193cf8560_s0, [(.cabecalho .inciso 1000 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_eaa9612193cf8560_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 284, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_eaa9612193cf8560_p1 : BrLaw.Evidencia.escanearParte salto_inc_eaa9612193cf8560_s0 salto_inc_eaa9612193cf8560_c1 = some (salto_inc_eaa9612193cf8560_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_eaa9612193cf8560_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 448, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_eaa9612193cf8560_p2 : BrLaw.Evidencia.escanearParte salto_inc_eaa9612193cf8560_s1 salto_inc_eaa9612193cf8560_c2 = some (salto_inc_eaa9612193cf8560_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_eaa9612193cf8560_f3 : List Char := [Char.ofNat 59, Char.ofNat 41, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 44, Char.ofNat 176, Char.ofNat 53, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 40, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 82, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_eaa9612193cf8560_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_eaa9612193cf8560_f3 :: salto_inc_eaa9612193cf8560_s2.curFragsRev, charCount := 517, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_eaa9612193cf8560_p3 : BrLaw.Evidencia.escanearParte salto_inc_eaa9612193cf8560_s2 salto_inc_eaa9612193cf8560_c3 = some (salto_inc_eaa9612193cf8560_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_eaa9612193cf8560_s2) (p := salto_inc_eaa9612193cf8560_c3) (frag := salto_inc_eaa9612193cf8560_f3) (n := 69) (by decide +kernel) rfl (by decide)
private theorem salto_inc_eaa9612193cf8560_fim : BrLaw.Evidencia.finalizarScan salto_inc_eaa9612193cf8560_s3 = some (.cabecalho .inciso 1200 false, false) := by decide +kernel
theorem salto_inc_eaa9612193cf8560 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_eaa9612193cf8560_evidencia .inciso 1000 1200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_eaa9612193cf8560_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_eaa9612193cf8560_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_eaa9612193cf8560_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_eaa9612193cf8560_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_eaa9612193cf8560_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_eaa9612193cf8560_fim (by decide +kernel)

end BrLaw.Achados.Mcr
