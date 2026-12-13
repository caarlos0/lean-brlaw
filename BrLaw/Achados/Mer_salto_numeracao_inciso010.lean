import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 994/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: I seguido de IV
private def salto_inc_032e31c7214b93b1_c0 : String := "I - eshmular a elaborac;:ao de projetos que tenham por objetlvo 0 desenvolvlmento\nrural do Municipio de Mercedes,\n"
private def salto_inc_032e31c7214b93b1_c1 : String := "11 - incentivar a formac;:ao e manutenc;;ao de um banco de dados para subsidiar a\ndemanda de informac;:Oes e produtores rurais;\n"
private def salto_inc_032e31c7214b93b1_c2 : String := "11I - estabelecer prioridades para a politlca de desenvolvimento rural,\nIV - buscar constantemente a formac;:ao de parcerlas entre entidades Iigadas ao"
def salto_inc_032e31c7214b93b1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-06-24;994", sourceId := 162596752160, snapshot := "txt/162596752160.txt", sha256 := "76c7944c9e5845ae784a48ab3a3cf0cb42ca69eabe78933bed13a1b60e710525", trechoExato := "", inicio := 3052, fim := 3445, linhaInicio := 58, linhaFim := 63, ponteiroJson := "", trechoPartes := [salto_inc_032e31c7214b93b1_c0, salto_inc_032e31c7214b93b1_c1, salto_inc_032e31c7214b93b1_c2] }
private def salto_inc_032e31c7214b93b1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 114, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_032e31c7214b93b1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_032e31c7214b93b1_c0 = some (salto_inc_032e31c7214b93b1_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_032e31c7214b93b1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 242, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_032e31c7214b93b1_p1 : BrLaw.Evidencia.escanearParte salto_inc_032e31c7214b93b1_s0 salto_inc_032e31c7214b93b1_c1 = some (salto_inc_032e31c7214b93b1_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_032e31c7214b93b1_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 105, Char.ofNat 73, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 114, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 58, Char.ofNat 59, Char.ofNat 99, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 117, Char.ofNat 98, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 393, lineCount := 5, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_032e31c7214b93b1_p2 : BrLaw.Evidencia.escanearParte salto_inc_032e31c7214b93b1_s1 salto_inc_032e31c7214b93b1_c2 = some (salto_inc_032e31c7214b93b1_s2, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_032e31c7214b93b1_fim : BrLaw.Evidencia.finalizarScan salto_inc_032e31c7214b93b1_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_032e31c7214b93b1 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_032e31c7214b93b1_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_032e31c7214b93b1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_032e31c7214b93b1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_032e31c7214b93b1_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_032e31c7214b93b1_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_032e31c7214b93b1_fim (by decide +kernel)

-- LO 437/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 24: II seguido de IV
private def salto_inc_76cceb6bcf6322e9_c0 : String := "II - declarar;:ào expressa do ordenador de despesa de cada poder, que a proje\x1fo\nda despesa ao longo das 12 (doze) meses nao ultrapassara percentual de que\ntrata o inciso anterior;\n"
private def salto_inc_76cceb6bcf6322e9_c1 : String := "111 - demonstrativo da estimativa do impa eto na previsào orc;amentaria nos\nexercicios de 2006. 2007 e 2008, e a origem das reeursos para o custeio da\ndespesa;\n"
private def salto_inc_76cceb6bcf6322e9_c2 : String := "IV - se houver prèvia dotacao suficiente para atender às proje9òes de despesa de"
def salto_inc_76cceb6bcf6322e9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2005-06-16;437", sourceId := 618159090477, snapshot := "txt/618159090477.txt", sha256 := "dd5e40e4cb0b3daf700547092be419cd5d3aab13ae0e72b750d007769ee31f16", trechoExato := "", inicio := 15208, fim := 15628, linhaInicio := 294, linhaFim := 300, ponteiroJson := "", trechoPartes := [salto_inc_76cceb6bcf6322e9_c0, salto_inc_76cceb6bcf6322e9_c1, salto_inc_76cceb6bcf6322e9_c2] }
private def salto_inc_76cceb6bcf6322e9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 180, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_76cceb6bcf6322e9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_76cceb6bcf6322e9_c0 = some (salto_inc_76cceb6bcf6322e9_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_76cceb6bcf6322e9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 340, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_76cceb6bcf6322e9_p1 : BrLaw.Evidencia.escanearParte salto_inc_76cceb6bcf6322e9_s0 salto_inc_76cceb6bcf6322e9_c1 = some (salto_inc_76cceb6bcf6322e9_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_76cceb6bcf6322e9_f2 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 242, Char.ofNat 57, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 224, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 99, Char.ofNat 97, Char.ofNat 116, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 232, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 117, Char.ofNat 111, Char.ofNat 104, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_76cceb6bcf6322e9_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_76cceb6bcf6322e9_f2 :: salto_inc_76cceb6bcf6322e9_s1.curFragsRev, charCount := 420, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_76cceb6bcf6322e9_p2 : BrLaw.Evidencia.escanearParte salto_inc_76cceb6bcf6322e9_s1 salto_inc_76cceb6bcf6322e9_c2 = some (salto_inc_76cceb6bcf6322e9_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_76cceb6bcf6322e9_s1) (p := salto_inc_76cceb6bcf6322e9_c2) (frag := salto_inc_76cceb6bcf6322e9_f2) (n := 80) (by decide +kernel) rfl (by decide)
private theorem salto_inc_76cceb6bcf6322e9_fim : BrLaw.Evidencia.finalizarScan salto_inc_76cceb6bcf6322e9_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_76cceb6bcf6322e9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_76cceb6bcf6322e9_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_76cceb6bcf6322e9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_76cceb6bcf6322e9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_76cceb6bcf6322e9_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_76cceb6bcf6322e9_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_76cceb6bcf6322e9_fim (by decide +kernel)

-- LO 956/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: I seguido de IV
private def salto_inc_dc9a5eb6c32eb545_c0 : String := "I - aten90es necessarias a gestante e ao nascituro;\n11 - aten90es necessarias 80S cuidados do recem nascido;\n1II - apoio a mae no casa de morte do recem-nascido;\n"
private def salto_inc_dc9a5eb6c32eb545_c1 : String := "IV - apoio a familia no casa da morte da mae."
def salto_inc_dc9a5eb6c32eb545_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "7e5a1729e95def2c7ea4686537bb8ba00b95c149418f7c07cd5c62da10912f4f", trechoExato := "", inicio := 3335, fim := 3542, linhaInicio := 54, linhaFim := 57, ponteiroJson := "", trechoPartes := [salto_inc_dc9a5eb6c32eb545_c0, salto_inc_dc9a5eb6c32eb545_c1] }
private def salto_inc_dc9a5eb6c32eb545_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_dc9a5eb6c32eb545_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_dc9a5eb6c32eb545_c0 = some (salto_inc_dc9a5eb6c32eb545_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_dc9a5eb6c32eb545_f1 : List Char := [Char.ofNat 46, Char.ofNat 101, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 109, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 111, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_dc9a5eb6c32eb545_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_dc9a5eb6c32eb545_f1 :: salto_inc_dc9a5eb6c32eb545_s0.curFragsRev, charCount := 207, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_dc9a5eb6c32eb545_p1 : BrLaw.Evidencia.escanearParte salto_inc_dc9a5eb6c32eb545_s0 salto_inc_dc9a5eb6c32eb545_c1 = some (salto_inc_dc9a5eb6c32eb545_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_dc9a5eb6c32eb545_s0) (p := salto_inc_dc9a5eb6c32eb545_c1) (frag := salto_inc_dc9a5eb6c32eb545_f1) (n := 45) (by decide +kernel) rfl (by decide)
private theorem salto_inc_dc9a5eb6c32eb545_fim : BrLaw.Evidencia.finalizarScan salto_inc_dc9a5eb6c32eb545_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_dc9a5eb6c32eb545 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_dc9a5eb6c32eb545_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_dc9a5eb6c32eb545_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_dc9a5eb6c32eb545_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_dc9a5eb6c32eb545_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_dc9a5eb6c32eb545_fim (by decide +kernel)

-- LO 1888/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
def salto_inc_f1ec3399dcd7d263_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-04-25;1888", sourceId := 969598302485, snapshot := "txt/969598302485.txt", sha256 := "87a5198d07d88bb30c2e7d5c210cb4b520832cd0c75ac7b787e39d10bbebdd1d", trechoExato := "II – debates, seminários e oficinas; \n \n – palestras e aulas educativas; \n \nIV – eventos esportivos e culturais; ", inicio := 1728, fim := 1841, linhaInicio := 39, linhaFim := 43, ponteiroJson := "" }
theorem salto_inc_f1ec3399dcd7d263 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_f1ec3399dcd7d263_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Mer
