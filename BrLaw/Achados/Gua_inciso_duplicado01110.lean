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

-- LC 12/2025 | verificada_no_kernel | Inciso duplicado em Art. 7: I
private def inc_dup_6e6399119d10dd69_c0 : String := "I – edificações residenciais com área computável superior a 10.000m² (dez mil metros quadrados), ou compostas de 70 (setenta) ou mais unidades autônomas;\n"
private def inc_dup_6e6399119d10dd69_c1 : String := "I - edificações destinadas a outro uso, com área da projeção da edificação superior a 5.000m² (cinco mil metros quadrados);"
def inc_dup_6e6399119d10dd69_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-12-18;12", sourceId := 2119, snapshot := "txt/2119.txt", sha256 := "00ce3688d10c9ea0d8a744b96c56f3c94b6ed502110523b099e2f7262cd18d02", trechoExato := "", inicio := 7165, fim := 7442, linhaInicio := 35, linhaFim := 36, ponteiroJson := "", trechoPartes := [inc_dup_6e6399119d10dd69_c0, inc_dup_6e6399119d10dd69_c1] }
private def inc_dup_6e6399119d10dd69_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6e6399119d10dd69_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_6e6399119d10dd69_c0 = some (inc_dup_6e6399119d10dd69_s0, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_6e6399119d10dd69_f1 : List Char := [Char.ofNat 59, Char.ofNat 41, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 108, Char.ofNat 105, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 99, Char.ofNat 40, Char.ofNat 32, Char.ofNat 178, Char.ofNat 109, Char.ofNat 48, Char.ofNat 48, Char.ofNat 48, Char.ofNat 46, Char.ofNat 53, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 115, Char.ofNat 117, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_6e6399119d10dd69_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_6e6399119d10dd69_f1 :: inc_dup_6e6399119d10dd69_s0.curFragsRev, charCount := 277, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6e6399119d10dd69_p1 : BrLaw.Evidencia.escanearParte inc_dup_6e6399119d10dd69_s0 inc_dup_6e6399119d10dd69_c1 = some (inc_dup_6e6399119d10dd69_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_6e6399119d10dd69_s0) (p := inc_dup_6e6399119d10dd69_c1) (frag := inc_dup_6e6399119d10dd69_f1) (n := 123) (by decide +kernel) rfl (by decide)
private theorem inc_dup_6e6399119d10dd69_fim : BrLaw.Evidencia.finalizarScan inc_dup_6e6399119d10dd69_s1 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_6e6399119d10dd69 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_6e6399119d10dd69_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6e6399119d10dd69_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6e6399119d10dd69_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_6e6399119d10dd69_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_6e6399119d10dd69_fim (by decide +kernel)

-- LO 1917/2014 | verificada_no_kernel | Inciso duplicado em Art. 6: II
private def inc_dup_b9d11001e290cff1_c0 : String := "II - Suplementar as respectivas dotações, com recursos do\n\nexcesso de arrecadação verificado na respectiva fonte de recurso de cada unidade\n"
private def inc_dup_b9d11001e290cff1_c1 : String := "orçamentária, sobre o valor original aprovado nesta lei e nos termos previstos no inciso II,\n\ndo 8 1º, do artigo 43, da Lei Federal nº 4.320, de 1964;\n\n"
private def inc_dup_b9d11001e290cff1_c2 : String := "II — Suplementar as respectivas dotações, com recursos do"
def inc_dup_b9d11001e290cff1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-12-10;1917", sourceId := 151, snapshot := "txt/151.txt", sha256 := "fecdaa4e8b4ee6a7b93f409aea973c929d9d0b5537a065e7f98eebb9bdb9fac8", trechoExato := "", inicio := 7958, fim := 8307, linhaInicio := 254, linhaFim := 261, ponteiroJson := "", trechoPartes := [inc_dup_b9d11001e290cff1_c0, inc_dup_b9d11001e290cff1_c1, inc_dup_b9d11001e290cff1_c2] }
private def inc_dup_b9d11001e290cff1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 140, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b9d11001e290cff1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_b9d11001e290cff1_c0 = some (inc_dup_b9d11001e290cff1_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b9d11001e290cff1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 292, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b9d11001e290cff1_p1 : BrLaw.Evidencia.escanearParte inc_dup_b9d11001e290cff1_s0 inc_dup_b9d11001e290cff1_c1 = some (inc_dup_b9d11001e290cff1_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b9d11001e290cff1_f2 : List Char := [Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 83, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_b9d11001e290cff1_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_b9d11001e290cff1_f2 :: inc_dup_b9d11001e290cff1_s1.curFragsRev, charCount := 349, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b9d11001e290cff1_p2 : BrLaw.Evidencia.escanearParte inc_dup_b9d11001e290cff1_s1 inc_dup_b9d11001e290cff1_c2 = some (inc_dup_b9d11001e290cff1_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_b9d11001e290cff1_s1) (p := inc_dup_b9d11001e290cff1_c2) (frag := inc_dup_b9d11001e290cff1_f2) (n := 57) (by decide +kernel) rfl (by decide)
private theorem inc_dup_b9d11001e290cff1_fim : BrLaw.Evidencia.finalizarScan inc_dup_b9d11001e290cff1_s2 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_b9d11001e290cff1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b9d11001e290cff1_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b9d11001e290cff1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b9d11001e290cff1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b9d11001e290cff1_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_b9d11001e290cff1_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_b9d11001e290cff1_fim (by decide +kernel)

-- LO 2255/2022 | verificada_no_kernel | Inciso duplicado em Art. 4: II
def inc_dup_f44563be0aacbb30_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2022-10-24;2255", sourceId := 514, snapshot := "txt/514.txt", sha256 := "b344b7e679a875bdf8fd225a62c517eed7e6b61fefa1425432ad0b03eab829e4", trechoExato := "II — sindicância administrativa;\nII — denúncia ao órgão competente.", inicio := 3137, fim := 3204, linhaInicio := 67, linhaFim := 68, ponteiroJson := "" }
theorem inc_dup_f44563be0aacbb30 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f44563be0aacbb30_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Gua
