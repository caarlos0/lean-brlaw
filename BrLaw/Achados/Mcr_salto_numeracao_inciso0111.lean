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

-- LC 138/2021 | verificada_no_kernel | Salto na numeração de incisos em Art. 114: II seguido de IV
private def salto_inc_23ee0545adb8102c_c0 : String := "II - Dimensionamentos: os sistemas de infiltração ou percolação de água \npluvial devem ser dimensionados por profissional habilitado; \n"
private def salto_inc_23ee0545adb8102c_c1 : String := "111- Os sistemas de infiltração ou percolação da água pluvial na fonte devem \nser dimensionados a partir de máxima intensidade pluviométrica (It), num período de 5 \n"
private def salto_inc_23ee0545adb8102c_c2 : String := "minutos (t), em tempo de um ano de recorrência (T), considerando um valor de 178 \nmrn/horo. estimado para a região oeste do Paraná; \n"
private def salto_inc_23ee0545adb8102c_c3 : String := "IV - Os poços ou valas de infiltração podem ser preenchidos com pedras "
def salto_inc_23ee0545adb8102c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2021-12-09;138", sourceId := 10492, snapshot := "txt/10492.txt", sha256 := "2fdf90c68ff83cd1c42fc7b5d2dc70f349a8b3fc21ec74de11bf12e9f897c057", trechoExato := "", inicio := 100325, fim := 100829, linhaInicio := 1672, linhaFim := 1678, ponteiroJson := "", trechoPartes := [salto_inc_23ee0545adb8102c_c0, salto_inc_23ee0545adb8102c_c1, salto_inc_23ee0545adb8102c_c2, salto_inc_23ee0545adb8102c_c3] }
private def salto_inc_23ee0545adb8102c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 135, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_23ee0545adb8102c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_23ee0545adb8102c_c0 = some (salto_inc_23ee0545adb8102c_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_23ee0545adb8102c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 300, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_23ee0545adb8102c_p1 : BrLaw.Evidencia.escanearParte salto_inc_23ee0545adb8102c_s0 salto_inc_23ee0545adb8102c_c1 = some (salto_inc_23ee0545adb8102c_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_23ee0545adb8102c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 433, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_23ee0545adb8102c_p2 : BrLaw.Evidencia.escanearParte salto_inc_23ee0545adb8102c_s1 salto_inc_23ee0545adb8102c_c2 = some (salto_inc_23ee0545adb8102c_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_23ee0545adb8102c_f3 : List Char := [Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 104, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 108, Char.ofNat 105, Char.ofNat 102, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 231, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_23ee0545adb8102c_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_23ee0545adb8102c_f3 :: salto_inc_23ee0545adb8102c_s2.curFragsRev, charCount := 504, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_23ee0545adb8102c_p3 : BrLaw.Evidencia.escanearParte salto_inc_23ee0545adb8102c_s2 salto_inc_23ee0545adb8102c_c3 = some (salto_inc_23ee0545adb8102c_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_23ee0545adb8102c_s2) (p := salto_inc_23ee0545adb8102c_c3) (frag := salto_inc_23ee0545adb8102c_f3) (n := 71) (by decide +kernel) rfl (by decide)
private theorem salto_inc_23ee0545adb8102c_fim : BrLaw.Evidencia.finalizarScan salto_inc_23ee0545adb8102c_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_23ee0545adb8102c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_23ee0545adb8102c_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_23ee0545adb8102c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_23ee0545adb8102c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_23ee0545adb8102c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_23ee0545adb8102c_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_23ee0545adb8102c_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_23ee0545adb8102c_fim (by decide +kernel)

-- LO 4739/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 10: VIII seguido de X
private def salto_inc_b3f34f35c0c2d80a_c0 : String := "VIII - Exercer as tarefas e atos administrativos que forem delegados pela\nPresidência do Poder Legislativo dentro da área de sua atribuição.\n"
private def salto_inc_b3f34f35c0c2d80a_c1 : String := "Rua Sergipe, 617 - Fane (15) 3251-3096 - CED 85960-000 Marechal Candida Rondan - PR\n\nCâmara Hunicipal de Marechal Cândido Rondon\nEstado do Paraná\n"
private def salto_inc_b3f34f35c0c2d80a_c2 : String := "X - Respeitar as normas e estrutura organizacional do Poder Legislativo,"
def salto_inc_b3f34f35c0c2d80a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2015-03-16;4739", sourceId := 1834, snapshot := "txt/1834.txt", sha256 := "f351d041da8c969a67ba21f8609af7ce01e6f0df3427641a56f919c4544f0f5a", trechoExato := "", inicio := 6952, fim := 7311, linhaInicio := 123, linhaFim := 129, ponteiroJson := "", trechoPartes := [salto_inc_b3f34f35c0c2d80a_c0, salto_inc_b3f34f35c0c2d80a_c1, salto_inc_b3f34f35c0c2d80a_c2] }
private def salto_inc_b3f34f35c0c2d80a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 141, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b3f34f35c0c2d80a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_b3f34f35c0c2d80a_c0 = some (salto_inc_b3f34f35c0c2d80a_s0, [(.cabecalho .inciso 800 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_b3f34f35c0c2d80a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 287, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b3f34f35c0c2d80a_p1 : BrLaw.Evidencia.escanearParte salto_inc_b3f34f35c0c2d80a_s0 salto_inc_b3f34f35c0c2d80a_c1 = some (salto_inc_b3f34f35c0c2d80a_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_b3f34f35c0c2d80a_f2 : List Char := [Char.ofNat 44, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 115, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 103, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88]
private def salto_inc_b3f34f35c0c2d80a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_b3f34f35c0c2d80a_f2 :: salto_inc_b3f34f35c0c2d80a_s1.curFragsRev, charCount := 359, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b3f34f35c0c2d80a_p2 : BrLaw.Evidencia.escanearParte salto_inc_b3f34f35c0c2d80a_s1 salto_inc_b3f34f35c0c2d80a_c2 = some (salto_inc_b3f34f35c0c2d80a_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_b3f34f35c0c2d80a_s1) (p := salto_inc_b3f34f35c0c2d80a_c2) (frag := salto_inc_b3f34f35c0c2d80a_f2) (n := 72) (by decide +kernel) rfl (by decide)
private theorem salto_inc_b3f34f35c0c2d80a_fim : BrLaw.Evidencia.finalizarScan salto_inc_b3f34f35c0c2d80a_s2 = some (.cabecalho .inciso 1000 false, false) := by decide +kernel
theorem salto_inc_b3f34f35c0c2d80a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_b3f34f35c0c2d80a_evidencia .inciso 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b3f34f35c0c2d80a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b3f34f35c0c2d80a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b3f34f35c0c2d80a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_b3f34f35c0c2d80a_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_b3f34f35c0c2d80a_fim (by decide +kernel)

-- LO 5724/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 11: III seguido de V
def salto_inc_f07e2752d49463e1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-12-03;5724", sourceId := 15980, snapshot := "txt/15980.txt", sha256 := "006bfcad9b7cafb2101cfe0a782d1b0b73d470e61dbcdbb31b8ce220387e6ab6", trechoExato := "III - terminais, estações e demais conexões;\nV - pontos para embarque e desembarque de passageiros e cargas;", inicio := 7006, fim := 7114, linhaInicio := 140, linhaFim := 141, ponteiroJson := "" }
theorem salto_inc_f07e2752d49463e1 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_f07e2752d49463e1_evidencia .inciso 300 500 := by decide +kernel

end BrLaw.Achados.Mcr
