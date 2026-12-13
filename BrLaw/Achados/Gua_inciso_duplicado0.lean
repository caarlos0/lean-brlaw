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

-- LO 1687/2010 | verificada_no_kernel | Inciso duplicado em Art. 2: I
private def inc_dup_0a7c429c5ff8895a_c0 : String := "I – implementar políticas de inclusão social;\nII – promover o desenvolvimento econômico sustentável;\nIII – criar espaços para a participação popular;\n"
private def inc_dup_0a7c429c5ff8895a_c1 : String := "IV – desenvolver modelo de gestão pública eficiente e democrática.\nI - DAS METAS FISCAIS"
def inc_dup_0a7c429c5ff8895a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2010-07-06;1687", sourceId := 2613, snapshot := "txt/2613.txt", sha256 := "ee07f0ffce5c92297ae0118e218cf45ef01d3f1b8f3cd1264e1d9dcb772e0bfa", trechoExato := "", inicio := 1138, fim := 1376, linhaInicio := 17, linhaFim := 21, ponteiroJson := "", trechoPartes := [inc_dup_0a7c429c5ff8895a_c0, inc_dup_0a7c429c5ff8895a_c1] }
private def inc_dup_0a7c429c5ff8895a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 150, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_0a7c429c5ff8895a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_0a7c429c5ff8895a_c0 = some (inc_dup_0a7c429c5ff8895a_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_0a7c429c5ff8895a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 83, Char.ofNat 73, Char.ofNat 65, Char.ofNat 67, Char.ofNat 83, Char.ofNat 73, Char.ofNat 70, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 84, Char.ofNat 69, Char.ofNat 77, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]], charCount := 238, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_0a7c429c5ff8895a_p1 : BrLaw.Evidencia.escanearParte inc_dup_0a7c429c5ff8895a_s0 inc_dup_0a7c429c5ff8895a_c1 = some (inc_dup_0a7c429c5ff8895a_s1, [(.cabecalho .inciso 400 false, false)]) := by decide +kernel
private theorem inc_dup_0a7c429c5ff8895a_fim : BrLaw.Evidencia.finalizarScan inc_dup_0a7c429c5ff8895a_s1 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_0a7c429c5ff8895a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_0a7c429c5ff8895a_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_0a7c429c5ff8895a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_0a7c429c5ff8895a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_0a7c429c5ff8895a_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_0a7c429c5ff8895a_fim (by decide +kernel)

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

end BrLaw.Achados.Gua
