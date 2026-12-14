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

-- LO 60/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 24, parágrafo único: I seguido de IV
private def salto_inc_664a6ab33d771852_c0 : String := "I— redução das horas-extras realizadas pelos servidores municipais;\n\nH — redução em, pelo menos, vinte por cento das despesas com cargos em\n"
private def salto_inc_664a6ab33d771852_c1 : String := "comissão e funções de confiança, seja pela extinção de cargos e funções ou pela redução de\nvalores a eles atribuídos;\n\nHI — exoneração dos servidores não-estáveis;\n\n"
private def salto_inc_664a6ab33d771852_c2 : String := "IV — exoneração de servidor estável, desde que ato normativo especifique a"
def salto_inc_664a6ab33d771852_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-09-10;60", sourceId := 1612, snapshot := "txt/1612.txt", sha256 := "33261a7b0ed134fe02caf76d22caee1e71e476effa65d77352f6097d5a7b9597", trechoExato := "", inicio := 22626, fim := 23005, linhaInicio := 504, linhaFim := 512, ponteiroJson := "", trechoPartes := [salto_inc_664a6ab33d771852_c0, salto_inc_664a6ab33d771852_c1, salto_inc_664a6ab33d771852_c2] }
private def salto_inc_664a6ab33d771852_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 140, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_664a6ab33d771852_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_664a6ab33d771852_c0 = some (salto_inc_664a6ab33d771852_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_664a6ab33d771852_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 305, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_664a6ab33d771852_p1 : BrLaw.Evidencia.escanearParte salto_inc_664a6ab33d771852_s0 salto_inc_664a6ab33d771852_c1 = some (salto_inc_664a6ab33d771852_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_664a6ab33d771852_f2 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 225, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 110, Char.ofNat 111, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_664a6ab33d771852_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_664a6ab33d771852_f2 :: salto_inc_664a6ab33d771852_s1.curFragsRev, charCount := 379, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_664a6ab33d771852_p2 : BrLaw.Evidencia.escanearParte salto_inc_664a6ab33d771852_s1 salto_inc_664a6ab33d771852_c2 = some (salto_inc_664a6ab33d771852_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_664a6ab33d771852_s1) (p := salto_inc_664a6ab33d771852_c2) (frag := salto_inc_664a6ab33d771852_f2) (n := 74) (by decide +kernel) rfl (by decide)
private theorem salto_inc_664a6ab33d771852_fim : BrLaw.Evidencia.finalizarScan salto_inc_664a6ab33d771852_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_664a6ab33d771852 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_664a6ab33d771852_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664a6ab33d771852_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664a6ab33d771852_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664a6ab33d771852_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_664a6ab33d771852_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_664a6ab33d771852_fim (by decide +kernel)

-- LO 103/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
private def salto_inc_68163bbd858c6742_c0 : String := "II - memorial descritivo do projeto;\n\nHI - orçamento total ou parcial do custo das obras, em\nconformidade com os Anexos I e II desta L ei;\n\n"
private def salto_inc_68163bbd858c6742_c1 : String := "IV - determinação da parcela do custo das obras a ser ressarcida"
def salto_inc_68163bbd858c6742_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-08-19;103", sourceId := 251, snapshot := "txt/251.txt", sha256 := "ccbe2a1fd59cf3ec63cec3fb1034b6f57c5b5cb2c1492d609818359aa65ac96c", trechoExato := "", inicio := 2922, fim := 3126, linhaInicio := 65, linhaFim := 70, ponteiroJson := "", trechoPartes := [salto_inc_68163bbd858c6742_c0, salto_inc_68163bbd858c6742_c1] }
private def salto_inc_68163bbd858c6742_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 140, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_68163bbd858c6742_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_68163bbd858c6742_c0 = some (salto_inc_68163bbd858c6742_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_68163bbd858c6742_f1 : List Char := [Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_68163bbd858c6742_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_68163bbd858c6742_f1 :: salto_inc_68163bbd858c6742_s0.curFragsRev, charCount := 204, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_68163bbd858c6742_p1 : BrLaw.Evidencia.escanearParte salto_inc_68163bbd858c6742_s0 salto_inc_68163bbd858c6742_c1 = some (salto_inc_68163bbd858c6742_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_68163bbd858c6742_s0) (p := salto_inc_68163bbd858c6742_c1) (frag := salto_inc_68163bbd858c6742_f1) (n := 64) (by decide +kernel) rfl (by decide)
private theorem salto_inc_68163bbd858c6742_fim : BrLaw.Evidencia.finalizarScan salto_inc_68163bbd858c6742_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_68163bbd858c6742 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_68163bbd858c6742_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_68163bbd858c6742_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_68163bbd858c6742_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_68163bbd858c6742_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_68163bbd858c6742_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 78: VII seguido de IX
private def salto_inc_87d2cdbdfc8cdeb5_c0 : String := "VII — definição das medidas mitigadoras, compensatórias dos impactos\nnegativos, bem como daquelas potencializadoras dos impactos positivos;\n\n"
private def salto_inc_87d2cdbdfc8cdeb5_c1 : String := "IX — a potencialidade de concentração de atividades similares na área;"
def salto_inc_87d2cdbdfc8cdeb5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 63095, fim := 63306, linhaInicio := 1625, linhaFim := 1628, ponteiroJson := "", trechoPartes := [salto_inc_87d2cdbdfc8cdeb5_c0, salto_inc_87d2cdbdfc8cdeb5_c1] }
private def salto_inc_87d2cdbdfc8cdeb5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 141, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_87d2cdbdfc8cdeb5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_87d2cdbdfc8cdeb5_c0 = some (salto_inc_87d2cdbdfc8cdeb5_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_87d2cdbdfc8cdeb5_f1 : List Char := [Char.ofNat 59, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 105, Char.ofNat 109, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73]
private def salto_inc_87d2cdbdfc8cdeb5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_87d2cdbdfc8cdeb5_f1 :: salto_inc_87d2cdbdfc8cdeb5_s0.curFragsRev, charCount := 211, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_87d2cdbdfc8cdeb5_p1 : BrLaw.Evidencia.escanearParte salto_inc_87d2cdbdfc8cdeb5_s0 salto_inc_87d2cdbdfc8cdeb5_c1 = some (salto_inc_87d2cdbdfc8cdeb5_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_87d2cdbdfc8cdeb5_s0) (p := salto_inc_87d2cdbdfc8cdeb5_c1) (frag := salto_inc_87d2cdbdfc8cdeb5_f1) (n := 70) (by decide +kernel) rfl (by decide)
private theorem salto_inc_87d2cdbdfc8cdeb5_fim : BrLaw.Evidencia.finalizarScan salto_inc_87d2cdbdfc8cdeb5_s1 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem salto_inc_87d2cdbdfc8cdeb5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_87d2cdbdfc8cdeb5_evidencia .inciso 700 900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_87d2cdbdfc8cdeb5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_87d2cdbdfc8cdeb5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_87d2cdbdfc8cdeb5_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_87d2cdbdfc8cdeb5_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 78: IX seguido de XI
private def salto_inc_9493b23e64e81a9d_c0 : String := "IX — a potencialidade de concentração de atividades similares na área;\n\nX-—o seu potencial indutor de desenvolvimento e o seu caráter estruturante\nno Município;\n\n"
private def salto_inc_9493b23e64e81a9d_c1 : String := "XI — a potencialidade de geração de impactos ambientais."
def salto_inc_9493b23e64e81a9d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 63236, fim := 63454, linhaInicio := 1628, linhaFim := 1633, ponteiroJson := "", trechoPartes := [salto_inc_9493b23e64e81a9d_c0, salto_inc_9493b23e64e81a9d_c1] }
private def salto_inc_9493b23e64e81a9d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9493b23e64e81a9d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_9493b23e64e81a9d_c0 = some (salto_inc_9493b23e64e81a9d_s0, [(.cabecalho .inciso 900 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_9493b23e64e81a9d_f1 : List Char := [Char.ofNat 46, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 98, Char.ofNat 109, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 99, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 88]
private def salto_inc_9493b23e64e81a9d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_9493b23e64e81a9d_f1 :: salto_inc_9493b23e64e81a9d_s0.curFragsRev, charCount := 218, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9493b23e64e81a9d_p1 : BrLaw.Evidencia.escanearParte salto_inc_9493b23e64e81a9d_s0 salto_inc_9493b23e64e81a9d_c1 = some (salto_inc_9493b23e64e81a9d_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_9493b23e64e81a9d_s0) (p := salto_inc_9493b23e64e81a9d_c1) (frag := salto_inc_9493b23e64e81a9d_f1) (n := 56) (by decide +kernel) rfl (by decide)
private theorem salto_inc_9493b23e64e81a9d_fim : BrLaw.Evidencia.finalizarScan salto_inc_9493b23e64e81a9d_s1 = some (.cabecalho .inciso 1100 false, false) := by decide +kernel
theorem salto_inc_9493b23e64e81a9d : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9493b23e64e81a9d_evidencia .inciso 900 1100 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9493b23e64e81a9d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9493b23e64e81a9d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_9493b23e64e81a9d_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_9493b23e64e81a9d_fim (by decide +kernel)

-- LO 76/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
def salto_inc_d058e368baed961d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-08-29;76", sourceId := 1248, snapshot := "txt/1248.txt", sha256 := "fcb181c2d762e1fb171f4443e51d6908d532afaeb0b2f70a3c10542847df6ac8", trechoExato := "II - a estrutura e organização dos orçamentos;\n\nHI - as diretrizes gerais para a elaboração dos orçamentos do Município;\n\nIV - as diretrizes gerais para a execução dos orçamentos;", inicio := 1002, fim := 1181, linhaInicio := 26, linhaFim := 30, ponteiroJson := "" }
theorem salto_inc_d058e368baed961d : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_d058e368baed961d_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Tol
