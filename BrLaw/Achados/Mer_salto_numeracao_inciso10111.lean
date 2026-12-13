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

-- LO 930/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: X seguido de XII
private def salto_inc_be36b11134572db6_c0 : String := "X - fornecer os dados requeridos pela SME, bem como dados referentes ao Censo Escolar,\n observando os prazos estabelecidos;\n"
private def salto_inc_be36b11134572db6_c1 : String := " XJ   - estlmular 0 envolvimento dos pais, da comunidade, de voluntarios e parceiros que\n contnbuam para a melhona do amblente escolar, do atendlmento aos alunos e da quahdade\n"
private def salto_inc_be36b11134572db6_c2 : String := " de enSlno, bem como 0 desenvolvimento de miciativas que envolvam os alunos dentro e fora\n do estabelecimento escolar;\n"
private def salto_inc_be36b11134572db6_c3 : String := " XII - implementar e assegurar condic;ces de funcionamento para 0 Conselho Escolar;"
def salto_inc_be36b11134572db6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-12-03;930", sourceId := 1030749040131, snapshot := "txt/1030749040131.txt", sha256 := "626b931644b02073d7abcce4442be13ff4acd7fdd6663bf03aff47d33236ba88", trechoExato := "", inicio := 4314, fim := 4816, linhaInicio := 81, linhaFim := 87, ponteiroJson := "", trechoPartes := [salto_inc_be36b11134572db6_c0, salto_inc_be36b11134572db6_c1, salto_inc_be36b11134572db6_c2, salto_inc_be36b11134572db6_c3] }
private def salto_inc_be36b11134572db6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 124, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_be36b11134572db6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_be36b11134572db6_c0 = some (salto_inc_be36b11134572db6_s0, [(.cabecalho .inciso 1000 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_be36b11134572db6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 300, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_be36b11134572db6_p1 : BrLaw.Evidencia.escanearParte salto_inc_be36b11134572db6_s0 salto_inc_be36b11134572db6_c1 = some (salto_inc_be36b11134572db6_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_be36b11134572db6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 419, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_be36b11134572db6_p2 : BrLaw.Evidencia.escanearParte salto_inc_be36b11134572db6_s1 salto_inc_be36b11134572db6_c2 = some (salto_inc_be36b11134572db6_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_be36b11134572db6_f3 : List Char := [Char.ofNat 59, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 111, Char.ofNat 104, Char.ofNat 108, Char.ofNat 101, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 48, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 59, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 88, Char.ofNat 32]
private def salto_inc_be36b11134572db6_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_be36b11134572db6_f3 :: salto_inc_be36b11134572db6_s2.curFragsRev, charCount := 502, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_be36b11134572db6_p3 : BrLaw.Evidencia.escanearParte salto_inc_be36b11134572db6_s2 salto_inc_be36b11134572db6_c3 = some (salto_inc_be36b11134572db6_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_be36b11134572db6_s2) (p := salto_inc_be36b11134572db6_c3) (frag := salto_inc_be36b11134572db6_f3) (n := 83) (by decide +kernel) rfl (by decide)
private theorem salto_inc_be36b11134572db6_fim : BrLaw.Evidencia.finalizarScan salto_inc_be36b11134572db6_s3 = some (.cabecalho .inciso 1200 false, false) := by decide +kernel
theorem salto_inc_be36b11134572db6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_be36b11134572db6_evidencia .inciso 1000 1200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_be36b11134572db6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_be36b11134572db6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_be36b11134572db6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_be36b11134572db6_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_be36b11134572db6_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_be36b11134572db6_fim (by decide +kernel)

-- LO 955/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: I seguido de IV
private def salto_inc_db5573609a4a122c_c0 : String := "I - aten90es necessarias a gestante e ao nascituro;\n                  11 - aten90es necessarias 80S cuidados do recem nascido;\n"
private def salto_inc_db5573609a4a122c_c1 : String := "                  1II - apoio a mae no casa de morte do recem-nascido;\n                  IV - apoio a familia no casa da morte da mae."
def salto_inc_db5573609a4a122c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;955", sourceId := 456178155221, snapshot := "txt/456178155221.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "", inicio := 4230, fim := 4491, linhaInicio := 77, linhaFim := 80, ponteiroJson := "", trechoPartes := [salto_inc_db5573609a4a122c_c0, salto_inc_db5573609a4a122c_c1] }
private def salto_inc_db5573609a4a122c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 127, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_db5573609a4a122c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_db5573609a4a122c_c0 = some (salto_inc_db5573609a4a122c_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_db5573609a4a122c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 101, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 109, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 111, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 261, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_db5573609a4a122c_p1 : BrLaw.Evidencia.escanearParte salto_inc_db5573609a4a122c_s0 salto_inc_db5573609a4a122c_c1 = some (salto_inc_db5573609a4a122c_s1, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_db5573609a4a122c_fim : BrLaw.Evidencia.finalizarScan salto_inc_db5573609a4a122c_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_db5573609a4a122c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_db5573609a4a122c_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_db5573609a4a122c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_db5573609a4a122c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_db5573609a4a122c_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_db5573609a4a122c_fim (by decide +kernel)

-- LO 490/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
def salto_inc_eb990faa3256eba2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2005-12-15;490", sourceId := 50062725648, snapshot := "txt/50062725648.txt", sha256 := "8881af34bcf09774a984b618d5dde403c8d7ac4a9d3a6e8792db8d5771ec0134", trechoExato := "I - Elaboração do Plano Diretor;\n     11- Construção de Barracão Industrial;\n     111- Pavimentação de Vias PUblicas Urbanas;\n     IV - Construção de Ciclovia.", inicio := 2618, fim := 2777, linhaInicio := 53, linhaFim := 56, ponteiroJson := "" }
theorem salto_inc_eb990faa3256eba2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_eb990faa3256eba2_evidencia .inciso 100 400 := by decide +kernel

end BrLaw.Achados.Mer
