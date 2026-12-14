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

-- LO 60/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 26: VI seguido de VIII
private def salto_inc_2cc12a63fb6dd340_c0 : String := "VI — Demonstrativo VI — Avaliação da Situação Financeira e Atuarial do\nRegime Próprio de Previdência dos Servidores Públicos;\n\nMAES MUNICIPIO DE TOLEDO\nca) ;\nQua Estado do Paraná\n\n"
private def salto_inc_2cc12a63fb6dd340_c1 : String := "VII —- Demonstrativo VII — Estimativa e Compensação da Renúncia de\nReceita;\n\nVIII - Demonstrativo VIII - Margem de Expansão das Despesas"
def salto_inc_2cc12a63fb6dd340_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-09-10;60", sourceId := 1612, snapshot := "txt/1612.txt", sha256 := "33261a7b0ed134fe02caf76d22caee1e71e476effa65d77352f6097d5a7b9597", trechoExato := "", inicio := 24471, fim := 24787, linhaInicio := 547, linhaFim := 557, ponteiroJson := "", trechoPartes := [salto_inc_2cc12a63fb6dd340_c0, salto_inc_2cc12a63fb6dd340_c1] }
private def salto_inc_2cc12a63fb6dd340_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 180, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2cc12a63fb6dd340_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_2cc12a63fb6dd340_c0 = some (salto_inc_2cc12a63fb6dd340_s0, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2cc12a63fb6dd340_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 110, Char.ofNat 97, Char.ofNat 112, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 103, Char.ofNat 114, Char.ofNat 97, Char.ofNat 77, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 316, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2cc12a63fb6dd340_p1 : BrLaw.Evidencia.escanearParte salto_inc_2cc12a63fb6dd340_s0 salto_inc_2cc12a63fb6dd340_c1 = some (salto_inc_2cc12a63fb6dd340_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_2cc12a63fb6dd340_fim : BrLaw.Evidencia.finalizarScan salto_inc_2cc12a63fb6dd340_s1 = some (.cabecalho .inciso 800 false, false) := by decide +kernel
theorem salto_inc_2cc12a63fb6dd340 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2cc12a63fb6dd340_evidencia .inciso 600 800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2cc12a63fb6dd340_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2cc12a63fb6dd340_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_2cc12a63fb6dd340_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_2cc12a63fb6dd340_fim (by decide +kernel)

-- LO 28/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
def salto_inc_2d6e94a696c98068_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-05-08;28", sourceId := 1258, snapshot := "txt/1258.txt", sha256 := "d0d9063a8da765cf076783d7ad82ed2f1c201e982af314d4349bae040868b9ec", trechoExato := "II — orçamento total ou parcial do custo das obras, em conformidade\ncom o Anexo Único desta Lei;\n\nIV — determinação da parcela do custo das obras a ser ressarcida pela", inicio := 3397, fim := 3564, linhaInicio := 77, linhaFim := 80, ponteiroJson := "" }
theorem salto_inc_2d6e94a696c98068 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2d6e94a696c98068_evidencia .inciso 200 400 := by decide +kernel

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 19: VII seguido de IX
private def salto_inc_549f64fec075ea32_c0 : String := "VII — otimização do aproveitamento econômico do potencial turístico\nnatural e cultural do Município, como fonte de empregos e geração de renda;\n\n"
private def salto_inc_549f64fec075ea32_c1 : String := "IX — estímulo ao Turismo Ecológico Rural em propriedades agrícolas"
def salto_inc_549f64fec075ea32_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 15416, fim := 15627, linhaInicio := 383, linhaFim := 386, ponteiroJson := "", trechoPartes := [salto_inc_549f64fec075ea32_c0, salto_inc_549f64fec075ea32_c1] }
private def salto_inc_549f64fec075ea32_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 145, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_549f64fec075ea32_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_549f64fec075ea32_c0 = some (salto_inc_549f64fec075ea32_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_549f64fec075ea32_f1 : List Char := [Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 237, Char.ofNat 114, Char.ofNat 103, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 101, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 82, Char.ofNat 32, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 103, Char.ofNat 243, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 69, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 115, Char.ofNat 105, Char.ofNat 114, Char.ofNat 117, Char.ofNat 84, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 117, Char.ofNat 109, Char.ofNat 237, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73]
private def salto_inc_549f64fec075ea32_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_549f64fec075ea32_f1 :: salto_inc_549f64fec075ea32_s0.curFragsRev, charCount := 211, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_549f64fec075ea32_p1 : BrLaw.Evidencia.escanearParte salto_inc_549f64fec075ea32_s0 salto_inc_549f64fec075ea32_c1 = some (salto_inc_549f64fec075ea32_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_549f64fec075ea32_s0) (p := salto_inc_549f64fec075ea32_c1) (frag := salto_inc_549f64fec075ea32_f1) (n := 66) (by decide +kernel) rfl (by decide)
private theorem salto_inc_549f64fec075ea32_fim : BrLaw.Evidencia.finalizarScan salto_inc_549f64fec075ea32_s1 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem salto_inc_549f64fec075ea32 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_549f64fec075ea32_evidencia .inciso 700 900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_549f64fec075ea32_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_549f64fec075ea32_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_549f64fec075ea32_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_549f64fec075ea32_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 78: II seguido de IV
def salto_inc_c533483c4ee9586e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "II — uso e ocupação do solo;\n\nGuy MUNICÍPIO DE TOLEDO\nNus Estado do Paraná\n\nIV — valorização imobiliária;", inicio := 62843, fim := 62948, linhaInicio := 1612, linhaFim := 1617, ponteiroJson := "" }
theorem salto_inc_c533483c4ee9586e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_c533483c4ee9586e_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Tol
