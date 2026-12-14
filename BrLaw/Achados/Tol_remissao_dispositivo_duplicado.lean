import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Remissoes

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2659/2023 | verificada_no_kernel | Remissão ambígua a Art. 4, inciso I em LO 2659/2023: duas ocorrências no mesmo escopo (linhas 80 e 96).
def rem_dup_6dcdf8ff7fc0d858_citacao : BrLaw.Evidencia.FonteTrecho := { papel := "remissao_origem", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-09-27;2659", sourceId := 2533, snapshot := "txt/2533.txt", sha256 := "ca68175878b109e1fb37240c71b5a9b0908a70310918dd86969a54ff3592c3d8", trechoExato := "inciso I do artigo 4º desta Lei", inicio := 13807, fim := 13838, linhaInicio := 301, linhaFim := 301, ponteiroJson := "" }
private def rem_dup_6dcdf8ff7fc0d858_c0 : String := "Art. 4º - Para fins de determinação da parcela do custo da obra a ser\nfinanciada pela contribuição de melhoria, fica determinado que a parcela do custo da\n"
private def rem_dup_6dcdf8ff7fc0d858_c1 : String := "obra a ser financiada ou ressarcida pelos contribuintes da contribuição de melhoria\nserá a despesa realizada de que decorra valorização imobiliária, que terá os seguintes\nlimites:\n\n"
private def rem_dup_6dcdf8ff7fc0d858_c2 : String := "I- limite total: a despesa realizada, que terá como fator delimitador o\ncusto orçado das obras, conforme previsto no Anexo II desta Lei, perfazendo o\n"
private def rem_dup_6dcdf8ff7fc0d858_c3 : String := "montante de R$ 2.439.326,57 (dois milhões quatrocentos e trinta e nove mil trezentos\ne vinte e seis reais e cinquenta e sete centavos), sendo excluídos, para fins de\n"
private def rem_dup_6dcdf8ff7fc0d858_c4 : String := "cobrança da contribuição de melhoria, os custos da rotatória com a Rua Carlos\nBarbosa, orçados em R$ 349.125,24 (trezentos e quarenta e nove mil cento e vinte e\n"
private def rem_dup_6dcdf8ff7fc0d858_c5 : String := "cinco reais e vinte e quatro centavos), de forma que o limite total da contribuição de\nmelhoria será o custo parcial das obras (custo total das obras menos custos da\n"
private def rem_dup_6dcdf8ff7fc0d858_c6 : String := "rotatória com a Rua Carlos Barbosa), custo parcial esse que está orçado em R$\n2.090.201,33 (dois milhões noventa mil duzentos e um reais e trinta e três centavos);\n\n"
private def rem_dup_6dcdf8ff7fc0d858_c7 : String := "IH - Limite Individual: a Valorização Imobiliária Individual, a ser\ndeterminada após a conclusão das obras, conforme previsto no artigo 11 desta Lei.\n\n"
private def rem_dup_6dcdf8ff7fc0d858_c8 : String := "8 1º- Para os fins desta Lei, considera-se:\n\nI- Custo orçado: a previsão dos gastos para a execução da obra,"
def rem_dup_6dcdf8ff7fc0d858_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-09-27;2659", sourceId := 2533, snapshot := "txt/2533.txt", sha256 := "ca68175878b109e1fb37240c71b5a9b0908a70310918dd86969a54ff3592c3d8", trechoExato := "", inicio := 2432, fim := 3835, linhaInicio := 74, linhaFim := 96, ponteiroJson := "", trechoPartes := [rem_dup_6dcdf8ff7fc0d858_c0, rem_dup_6dcdf8ff7fc0d858_c1, rem_dup_6dcdf8ff7fc0d858_c2, rem_dup_6dcdf8ff7fc0d858_c3, rem_dup_6dcdf8ff7fc0d858_c4, rem_dup_6dcdf8ff7fc0d858_c5, rem_dup_6dcdf8ff7fc0d858_c6, rem_dup_6dcdf8ff7fc0d858_c7, rem_dup_6dcdf8ff7fc0d858_c8] }
private def rem_dup_6dcdf8ff7fc0d858_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 2, prevRefArt := true, prevRefSub := true }
private theorem rem_dup_6dcdf8ff7fc0d858_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial rem_dup_6dcdf8ff7fc0d858_c0 = some (rem_dup_6dcdf8ff7fc0d858_s0, [(.cabecalho .artigo 400 false, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 336, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem rem_dup_6dcdf8ff7fc0d858_p1 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s0 rem_dup_6dcdf8ff7fc0d858_c1 = some (rem_dup_6dcdf8ff7fc0d858_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 486, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem rem_dup_6dcdf8ff7fc0d858_p2 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s1 rem_dup_6dcdf8ff7fc0d858_c2 = some (rem_dup_6dcdf8ff7fc0d858_s2, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 652, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem rem_dup_6dcdf8ff7fc0d858_p3 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s2 rem_dup_6dcdf8ff7fc0d858_c3 = some (rem_dup_6dcdf8ff7fc0d858_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 813, lineCount := 12, prevRefArt := true, prevRefSub := false }
private theorem rem_dup_6dcdf8ff7fc0d858_p4 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s3 rem_dup_6dcdf8ff7fc0d858_c4 = some (rem_dup_6dcdf8ff7fc0d858_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 979, lineCount := 14, prevRefArt := true, prevRefSub := true }
private theorem rem_dup_6dcdf8ff7fc0d858_p5 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s4 rem_dup_6dcdf8ff7fc0d858_c5 = some (rem_dup_6dcdf8ff7fc0d858_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1144, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem rem_dup_6dcdf8ff7fc0d858_p6 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s5 rem_dup_6dcdf8ff7fc0d858_c6 = some (rem_dup_6dcdf8ff7fc0d858_s6, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1295, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem rem_dup_6dcdf8ff7fc0d858_p7 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s6 rem_dup_6dcdf8ff7fc0d858_c7 = some (rem_dup_6dcdf8ff7fc0d858_s7, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def rem_dup_6dcdf8ff7fc0d858_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 97, Char.ofNat 103, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 58, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 117, Char.ofNat 67, Char.ofNat 32, Char.ofNat 45, Char.ofNat 73]], charCount := 1403, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem rem_dup_6dcdf8ff7fc0d858_p8 : BrLaw.Evidencia.escanearParte rem_dup_6dcdf8ff7fc0d858_s7 rem_dup_6dcdf8ff7fc0d858_c8 = some (rem_dup_6dcdf8ff7fc0d858_s8, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem rem_dup_6dcdf8ff7fc0d858_fim : BrLaw.Evidencia.finalizarScan rem_dup_6dcdf8ff7fc0d858_s8 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem rem_dup_6dcdf8ff7fc0d858 : BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere rem_dup_6dcdf8ff7fc0d858_citacao rem_dup_6dcdf8ff7fc0d858_evidencia .internaExplicita { artigo := 400, paragrafo := 0, inciso := 100, alinea := 0 } 6 22 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty rem_dup_6dcdf8ff7fc0d858_p8 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty rem_dup_6dcdf8ff7fc0d858_s8))))))))))
  exact BrLaw.Evidencia.remissaoDispositivoDuplicadoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 rem_dup_6dcdf8ff7fc0d858_fim (by decide +kernel) (by decide +kernel)

end BrLaw.Achados.Tol
