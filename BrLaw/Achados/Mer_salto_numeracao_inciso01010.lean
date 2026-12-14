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

-- LO 1498/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 29: II seguido de IV
def salto_inc_685f6a4ad7128a15_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2018-05-08;1498", sourceId := 207879947734, snapshot := "txt/207879947734.txt", sha256 := "3b02bb0047b870d6e3011847a52fb962d4bf451441e9f3ff7ec682f342b6553a", trechoExato := "II — Departamento Técnico em Saúde;\n\nIV — Departamento de Atenção e Gestão em Saúde.", inicio := 38076, fim := 38160, linhaInicio := 883, linhaFim := 885, ponteiroJson := "" }
theorem salto_inc_685f6a4ad7128a15 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_685f6a4ad7128a15_evidencia .inciso 200 400 := by decide +kernel

-- LO 1537/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 21: II seguido de IV
private def salto_inc_d3647500671f7836_c0 : String := "II - renúncia;\n\nHI - ausência injustificada a 05 (cinco) reuniões consecutivas ou a 8 (oito)\nalternadas, no período de 12 (doze) meses, a contar da primeira ausência;\n\n"
private def salto_inc_d3647500671f7836_c1 : String := "IV - doença que exija licença médica por mais de 06 (seis) meses;"
def salto_inc_d3647500671f7836_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-03-19;1537", sourceId := 246532394704, snapshot := "txt/246532394704.txt", sha256 := "d3ccad436eb259dd9f8b076f62ea4d0c055af8dbd3697a2a6877774e446e8706", trechoExato := "", inicio := 23668, fim := 23901, linhaInicio := 536, linhaFim := 541, ponteiroJson := "", trechoPartes := [salto_inc_d3647500671f7836_c0, salto_inc_d3647500671f7836_c1] }
private def salto_inc_d3647500671f7836_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 168, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d3647500671f7836_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_d3647500671f7836_c0 = some (salto_inc_d3647500671f7836_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d3647500671f7836_f1 : List Char := [Char.ofNat 59, Char.ofNat 115, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 41, Char.ofNat 115, Char.ofNat 105, Char.ofNat 101, Char.ofNat 115, Char.ofNat 40, Char.ofNat 32, Char.ofNat 54, Char.ofNat 48, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 233, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 32, Char.ofNat 97, Char.ofNat 106, Char.ofNat 105, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_d3647500671f7836_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_d3647500671f7836_f1 :: salto_inc_d3647500671f7836_s0.curFragsRev, charCount := 233, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d3647500671f7836_p1 : BrLaw.Evidencia.escanearParte salto_inc_d3647500671f7836_s0 salto_inc_d3647500671f7836_c1 = some (salto_inc_d3647500671f7836_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_d3647500671f7836_s0) (p := salto_inc_d3647500671f7836_c1) (frag := salto_inc_d3647500671f7836_f1) (n := 65) (by decide +kernel) rfl (by decide)
private theorem salto_inc_d3647500671f7836_fim : BrLaw.Evidencia.finalizarScan salto_inc_d3647500671f7836_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_d3647500671f7836 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_d3647500671f7836_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d3647500671f7836_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d3647500671f7836_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_d3647500671f7836_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_d3647500671f7836_fim (by decide +kernel)

-- LO 1003/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 17: I seguido de III
def salto_inc_eb0509cf91dcb853_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-07-02;1003", sourceId := 1001499185226, snapshot := "txt/1001499185226.txt", sha256 := "7006f255d56c01e8f5b7d9146afe77edd7d4f0edb69256595c7e06d37e6258a2", trechoExato := "I - ao conteudo das provas;\n\n        11 - a avalia<;ao e aos criterios de aprova<;:ao;\n\n\n        III - ao horario e ao local de aplica<;ao das provas; e", inicio := 11752, fim := 11904, linhaInicio := 275, linhaFim := 280, ponteiroJson := "" }
theorem salto_inc_eb0509cf91dcb853 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_eb0509cf91dcb853_evidencia .inciso 100 300 := by decide +kernel

end BrLaw.Achados.Mer
