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

-- LO 1847/2013 | verificada_no_kernel | Inciso duplicado em Art. 2: II
def inc_dup_d3ea3535728dae56_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-09-25;1847", sourceId := 79, snapshot := "txt/79.txt", sha256 := "5e8b71597cb232374684580468053a72d785548eb4983a6fb6ae2c7a956df8d8", trechoExato := "II - adotar as providências necessárias para a realização das ações\nprevistas no termo de compromisso firmado;\n\nII - inserir os médicos em equipes de atenção básica nas", inicio := 1423, fim := 1591, linhaInicio := 34, linhaFim := 37, ponteiroJson := "" }
theorem inc_dup_d3ea3535728dae56 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_d3ea3535728dae56_evidencia .inciso [200] := by decide +kernel

-- LC 5/2023 | verificada_no_kernel | Inciso duplicado em Art. 2: I, II, III, IV
private def inc_dup_f7fdfddcb3f34b41_c0 : String := "I - para o pagamento à vista (parcela única), desconto de 100% (cem por cento) do valor\n"
private def inc_dup_f7fdfddcb3f34b41_c1 : String := "relativo à multa e juros incidentes até a data do pagamento, desde que o desconto não incida sobre o valor principal;\n\n"
private def inc_dup_f7fdfddcb3f34b41_c2 : String := "II - para o pagamento em até 06 (seis) parcelas mensais, desconto de 70% (setenta por cento)\n"
private def inc_dup_f7fdfddcb3f34b41_c3 : String := "do valor relativo à multa e juros incidentes até a data do parcelamento, desde que o desconto não incida sobre o valor\nprincipal;\n\n"
private def inc_dup_f7fdfddcb3f34b41_c4 : String := "III - para o pagamento em até 12 (doze) parcelas mensais, desconto de 50% (cinquenta por\n"
private def inc_dup_f7fdfddcb3f34b41_c5 : String := "cento) do valor relativo à multa e juros incidentes até a data do parcelamento, desde que o desconto não incida sobre o valor\nprincipal;\n\n"
private def inc_dup_f7fdfddcb3f34b41_c6 : String := "IV - para o pagamento em até 24 (vinte e quatro) parcelas mensais, desconto de 30% (trinta por\n"
private def inc_dup_f7fdfddcb3f34b41_c7 : String := "cento) do valor relativo à multa e juros incidentes até a data do parcelamento, desde que o desconto não incida sobre o valor\nprincipal;\n\n"
private def inc_dup_f7fdfddcb3f34b41_c8 : String := "V - para o pagamento em até 60 (sessenta) parcelas mensais, desconto de 30% (trinta por\n"
private def inc_dup_f7fdfddcb3f34b41_c9 : String := "cento) do valor relativo à multa e juros incidentes até a data do parcelamento, desde que o desconto não incida sobre o valor\nprincipal;\n\n"
private def inc_dup_f7fdfddcb3f34b41_c10 : String := "81º Não incluem nos benefícios concedidos pela presente Lei, os créditos relativos a execuções\nfiscais, originários de dívidas advindas de:\n\n"
private def inc_dup_f7fdfddcb3f34b41_c11 : String := "I - multa contratual aplicada pelo Município;\n\nII - multa aplicada pelo Tribunal de Contas do Estado;\n\nIII - multa aplicada pelo Tribunal de Contas da União;\n\n"
private def inc_dup_f7fdfddcb3f34b41_c12 : String := "IV - outras situações em que haja ordem ou acordo impeditivo para concessão dos benefícios."
def inc_dup_f7fdfddcb3f34b41_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2023-09-15;5", sourceId := 583, snapshot := "txt/583.txt", sha256 := "fe1bebe5a149975be52d25a8e5fa268b2bffd035824ecc1cf7d4e5ff82196b6c", trechoExato := "", inicio := 1100, fim := 2608, linhaInicio := 25, linhaFim := 53, ponteiroJson := "", trechoPartes := [inc_dup_f7fdfddcb3f34b41_c0, inc_dup_f7fdfddcb3f34b41_c1, inc_dup_f7fdfddcb3f34b41_c2, inc_dup_f7fdfddcb3f34b41_c3, inc_dup_f7fdfddcb3f34b41_c4, inc_dup_f7fdfddcb3f34b41_c5, inc_dup_f7fdfddcb3f34b41_c6, inc_dup_f7fdfddcb3f34b41_c7, inc_dup_f7fdfddcb3f34b41_c8, inc_dup_f7fdfddcb3f34b41_c9, inc_dup_f7fdfddcb3f34b41_c10, inc_dup_f7fdfddcb3f34b41_c11, inc_dup_f7fdfddcb3f34b41_c12] }
private def inc_dup_f7fdfddcb3f34b41_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 88, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f7fdfddcb3f34b41_c0 = some (inc_dup_f7fdfddcb3f34b41_s0, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 207, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p1 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s0 inc_dup_f7fdfddcb3f34b41_c1 = some (inc_dup_f7fdfddcb3f34b41_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 300, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p2 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s1 inc_dup_f7fdfddcb3f34b41_c2 = some (inc_dup_f7fdfddcb3f34b41_s2, [(.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 431, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p3 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s2 inc_dup_f7fdfddcb3f34b41_c3 = some (inc_dup_f7fdfddcb3f34b41_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 520, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p4 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s3 inc_dup_f7fdfddcb3f34b41_c4 = some (inc_dup_f7fdfddcb3f34b41_s4, [(.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 658, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p5 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s4 inc_dup_f7fdfddcb3f34b41_c5 = some (inc_dup_f7fdfddcb3f34b41_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 753, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p6 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s5 inc_dup_f7fdfddcb3f34b41_c6 = some (inc_dup_f7fdfddcb3f34b41_s6, [(.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 891, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p7 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s6 inc_dup_f7fdfddcb3f34b41_c7 = some (inc_dup_f7fdfddcb3f34b41_s7, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 979, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p8 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s7 inc_dup_f7fdfddcb3f34b41_c8 = some (inc_dup_f7fdfddcb3f34b41_s8, [(.cabecalho .inciso 500 false, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1117, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p9 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s8 inc_dup_f7fdfddcb3f34b41_c9 = some (inc_dup_f7fdfddcb3f34b41_s9, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1258, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p10 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s9 inc_dup_f7fdfddcb3f34b41_c10 = some (inc_dup_f7fdfddcb3f34b41_s10, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1417, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p11 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s10 inc_dup_f7fdfddcb3f34b41_c11 = some (inc_dup_f7fdfddcb3f34b41_s11, [(.cabecalho .inciso 100 false, false), (.texto, false), (.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f7fdfddcb3f34b41_f12 : List Char := [Char.ofNat 46, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 237, Char.ofNat 102, Char.ofNat 101, Char.ofNat 110, Char.ofNat 101, Char.ofNat 98, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 106, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def inc_dup_f7fdfddcb3f34b41_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_f7fdfddcb3f34b41_f12 :: inc_dup_f7fdfddcb3f34b41_s11.curFragsRev, charCount := 1508, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f7fdfddcb3f34b41_p12 : BrLaw.Evidencia.escanearParte inc_dup_f7fdfddcb3f34b41_s11 inc_dup_f7fdfddcb3f34b41_c12 = some (inc_dup_f7fdfddcb3f34b41_s12, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_f7fdfddcb3f34b41_s11) (p := inc_dup_f7fdfddcb3f34b41_c12) (frag := inc_dup_f7fdfddcb3f34b41_f12) (n := 91) (by decide +kernel) rfl (by decide)
private theorem inc_dup_f7fdfddcb3f34b41_fim : BrLaw.Evidencia.finalizarScan inc_dup_f7fdfddcb3f34b41_s12 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_f7fdfddcb3f34b41 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f7fdfddcb3f34b41_evidencia .inciso [100, 200, 300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f7fdfddcb3f34b41_p12 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f7fdfddcb3f34b41_s12))))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f7fdfddcb3f34b41_fim (by decide +kernel)

end BrLaw.Achados.Gua
