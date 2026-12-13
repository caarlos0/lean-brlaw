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

-- LO 1246/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 37: I seguido de V
def salto_inc_188d51df7e46cb57_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2003-12-03;1246", sourceId := 1684, snapshot := "txt/1684.txt", sha256 := "601a92b910e59054c3b666a371b7d8bdaf1a858a708d0a7a0f2863627cc5c84a", trechoExato := "I – exoneração;\nV - aposentadoria;", inicio := 14793, fim := 14827, linhaInicio := 125, linhaFim := 126, ponteiroJson := "" }
theorem salto_inc_188d51df7e46cb57 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_188d51df7e46cb57_evidencia .inciso 100 500 := by decide +kernel

-- LO 1348/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 8: IV seguido de VI
private def salto_inc_6e2309a37d16fb43_c0 : String := "IV – contribuições e doações de pessoas físicas ou jurídicas, entidades e organismos de cooperação nacionais ou internacionais;\n"
private def salto_inc_6e2309a37d16fb43_c1 : String := "VI - receitas operacionais e patrimoniais de operações realizadas com recursos do FMHIS; e"
def salto_inc_6e2309a37d16fb43_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2005-10-19;1348", sourceId := 1926, snapshot := "txt/1926.txt", sha256 := "5e93b7047ba76f3e09201c9a45010bba7128bbc8c2c6ab5cee4e5fd1d3f1212d", trechoExato := "", inicio := 5131, fim := 5349, linhaInicio := 51, linhaFim := 52, ponteiroJson := "", trechoPartes := [salto_inc_6e2309a37d16fb43_c0, salto_inc_6e2309a37d16fb43_c1] }
private def salto_inc_6e2309a37d16fb43_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 128, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_6e2309a37d16fb43_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_6e2309a37d16fb43_c0 = some (salto_inc_6e2309a37d16fb43_s0, [(.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def salto_inc_6e2309a37d16fb43_f1 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 59, Char.ofNat 83, Char.ofNat 73, Char.ofNat 72, Char.ofNat 77, Char.ofNat 70, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]
private def salto_inc_6e2309a37d16fb43_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_6e2309a37d16fb43_f1 :: salto_inc_6e2309a37d16fb43_s0.curFragsRev, charCount := 218, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_6e2309a37d16fb43_p1 : BrLaw.Evidencia.escanearParte salto_inc_6e2309a37d16fb43_s0 salto_inc_6e2309a37d16fb43_c1 = some (salto_inc_6e2309a37d16fb43_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_6e2309a37d16fb43_s0) (p := salto_inc_6e2309a37d16fb43_c1) (frag := salto_inc_6e2309a37d16fb43_f1) (n := 90) (by decide +kernel) rfl (by decide)
private theorem salto_inc_6e2309a37d16fb43_fim : BrLaw.Evidencia.finalizarScan salto_inc_6e2309a37d16fb43_s1 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_6e2309a37d16fb43 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_6e2309a37d16fb43_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_6e2309a37d16fb43_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_6e2309a37d16fb43_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_6e2309a37d16fb43_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_6e2309a37d16fb43_fim (by decide +kernel)

-- LO 2081/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 7: V seguido de VII
def salto_inc_7376611accd6c6ac_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-03-13;2081", sourceId := 333, snapshot := "txt/333.txt", sha256 := "98515ab48d36882b7524cc6b01cb6033c642756277f6ccb3ddcb9d6bbbed4e8f", trechoExato := "V -  Grupo Ocupacional do Corpo da Guarda - GOG; \nVII - Grupo Ocupacional do Cargos em Extinção - GCEX. ", inicio := 1833, fim := 1937, linhaInicio := 40, linhaFim := 41, ponteiroJson := "" }
theorem salto_inc_7376611accd6c6ac : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7376611accd6c6ac_evidencia .inciso 500 700 := by decide +kernel

end BrLaw.Achados.Gua
