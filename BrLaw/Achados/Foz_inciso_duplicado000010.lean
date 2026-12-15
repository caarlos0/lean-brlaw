import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 4112/2013 | verificada_no_kernel | Inciso duplicado em Art. 16: II
def inc_dup_015e9a13ded86ce5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2013-07-12;4112", sourceId := 1014, snapshot := "txt/1014.txt", sha256 := "e46d069bea9ce97d8083e1a6ae39306e9fd1c7921cbf3126868cf6ca6de0b445", trechoExato := "II - Plenário como órgão de deliberação máxima;\n\nII - Secretaria Executiva, composta por servidor estatutário com formação de 3º grau,", inicio := 17066, fim := 17200, linhaInicio := 409, linhaFim := 411, ponteiroJson := "" }
theorem inc_dup_015e9a13ded86ce5 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_015e9a13ded86ce5_evidencia .inciso [200] := by decide +kernel

-- LC 244/2015 | verificada_no_kernel | Inciso duplicado em Art. 11: II
def inc_dup_3b8d5e39809d8bf7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2015-11-10;244", sourceId := 653, snapshot := "txt/653.txt", sha256 := "76b5d2514ba96af34fdff55685bebd291f696c6c9f4079d2b73c65dc240c9c30", trechoExato := "II - alvará de localização e funcionamento de atividades em Foz do Iguaçu;\nII - ser proprietário(a) de veículo(s) em seu nome;", inicio := 7950, fim := 8076, linhaInicio := 180, linhaFim := 181, ponteiroJson := "" }
theorem inc_dup_3b8d5e39809d8bf7 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_3b8d5e39809d8bf7_evidencia .inciso [200] := by decide +kernel

-- RES 102/2013 | verificada_no_kernel | Inciso duplicado em Art. 1: II
private def inc_dup_818dfdfc5e3a8399_c0 : String := "II — comprovar a legalidade e avaliar os resultados quanto à eficácia e eficiência da gestão\norçamentária, financeira e patrimonial da Câmara Municipal de Foz do Iguaçu;\n\n"
private def inc_dup_818dfdfc5e3a8399_c1 : String := "II — exercer o controle das operações contábeis e haveres da Câmara Municipal de Foz"
def inc_dup_818dfdfc5e3a8399_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2013-12-23;102", sourceId := 3497, snapshot := "txt/3497.txt", sha256 := "5fb9a0bed4a431568cb5bf69d01589adb0f219908cca712c0691613d8391ad69", trechoExato := "", inicio := 936, fim := 1191, linhaInicio := 28, linhaFim := 31, ponteiroJson := "", trechoPartes := [inc_dup_818dfdfc5e3a8399_c0, inc_dup_818dfdfc5e3a8399_c1] }
private def inc_dup_818dfdfc5e3a8399_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 171, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_818dfdfc5e3a8399_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_818dfdfc5e3a8399_c0 = some (inc_dup_818dfdfc5e3a8399_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_818dfdfc5e3a8399_f1 : List Char := [Char.ofNat 122, Char.ofNat 111, Char.ofNat 70, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 109, Char.ofNat 226, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 101, Char.ofNat 98, Char.ofNat 225, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_818dfdfc5e3a8399_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_818dfdfc5e3a8399_f1 :: inc_dup_818dfdfc5e3a8399_s0.curFragsRev, charCount := 255, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_818dfdfc5e3a8399_p1 : BrLaw.Evidencia.escanearParte inc_dup_818dfdfc5e3a8399_s0 inc_dup_818dfdfc5e3a8399_c1 = some (inc_dup_818dfdfc5e3a8399_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_818dfdfc5e3a8399_s0) (p := inc_dup_818dfdfc5e3a8399_c1) (frag := inc_dup_818dfdfc5e3a8399_f1) (n := 84) (by decide +kernel) rfl (by decide)
private theorem inc_dup_818dfdfc5e3a8399_fim : BrLaw.Evidencia.finalizarScan inc_dup_818dfdfc5e3a8399_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_818dfdfc5e3a8399 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_818dfdfc5e3a8399_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_818dfdfc5e3a8399_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_818dfdfc5e3a8399_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_818dfdfc5e3a8399_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_818dfdfc5e3a8399_fim (by decide +kernel)

-- LO 3111/2005 | verificada_no_kernel | Inciso duplicado em Art. 1: I
private def inc_dup_8d06404d29fb8a13_c0 : String := "I - Título de Cidadão Honorário;\nII - Título de Cidadão Benemérito.\n\n$ 1º O Título de Cidadão Honorário será concedido às pessoas não naturais do Município, que\n"
private def inc_dup_8d06404d29fb8a13_c1 : String := "tenham prestado relevantes serviços à cidade, ou que pela sua atuação nos variados campos do\n"
private def inc_dup_8d06404d29fb8a13_c2 : String := "conhecimento humano venham a merecê-lo, de modo a constituir motivo de honra para a população.\n\nI - O título de que trata este parágrafo poderá ser conferido a personalidade estrangeira,"
def inc_dup_8d06404d29fb8a13_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-10-10;3111", sourceId := 2349, snapshot := "txt/2349.txt", sha256 := "de90e9b522d49fa7a964383be67f5d0f4e69e2a284d3075ae3667fa02cb2c3d1", trechoExato := "", inicio := 715, fim := 1155, linhaInicio := 27, linhaFim := 34, ponteiroJson := "", trechoPartes := [inc_dup_8d06404d29fb8a13_c0, inc_dup_8d06404d29fb8a13_c1, inc_dup_8d06404d29fb8a13_c2] }
private def inc_dup_8d06404d29fb8a13_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 161, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8d06404d29fb8a13_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_8d06404d29fb8a13_c0 = some (inc_dup_8d06404d29fb8a13_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8d06404d29fb8a13_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 254, lineCount := 5, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_8d06404d29fb8a13_p1 : BrLaw.Evidencia.escanearParte inc_dup_8d06404d29fb8a13_s0 inc_dup_8d06404d29fb8a13_c1 = some (inc_dup_8d06404d29fb8a13_s1, [(.texto, false)]) := by decide +kernel
private def inc_dup_8d06404d29fb8a13_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 97, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 103, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 102, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 225, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 117, Char.ofNat 116, Char.ofNat 237, Char.ofNat 116, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]], charCount := 440, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8d06404d29fb8a13_p2 : BrLaw.Evidencia.escanearParte inc_dup_8d06404d29fb8a13_s1 inc_dup_8d06404d29fb8a13_c2 = some (inc_dup_8d06404d29fb8a13_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_8d06404d29fb8a13_fim : BrLaw.Evidencia.finalizarScan inc_dup_8d06404d29fb8a13_s2 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_8d06404d29fb8a13 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8d06404d29fb8a13_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8d06404d29fb8a13_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8d06404d29fb8a13_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8d06404d29fb8a13_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_8d06404d29fb8a13_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_8d06404d29fb8a13_fim (by decide +kernel)

end BrLaw.Achados.Foz
