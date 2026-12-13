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

-- LO 2020/2017 | verificada_no_kernel | Artigo duplicado: Art. 3
private def dup_40b0aef643f26d25_c0 : String := "Art. 3º  Em face da abertura do Crédito Adicional Suplementar por excesso de \n"
private def dup_40b0aef643f26d25_c1 : String := "arrecadação constante no artigo 1º demonstradas no presente Projeto Lei, no montante de R$ 597.981,00 (quinhentos e \n"
private def dup_40b0aef643f26d25_c2 : String := "noventa e sete mil, novecentos e oitenta e um reais), as despesas e parte das metas físicas programadas para o exercício \n"
private def dup_40b0aef643f26d25_c3 : String := "de 2017 nas ações orçamentária estabelecida na Lei de Diretrizes Orçamentárias (Lei Municipal 1990 de 30/06/2016) e \n"
private def dup_40b0aef643f26d25_c4 : String := "alterada pela (Lei Municipal 2001 de 07/12/2016), ficam reprogramadas na forma descrita nos Órgãos e Unidades abaixo. \nÓrgão: 8 -  Secretaria Municipal de Saúde \n"
private def dup_40b0aef643f26d25_c5 : String := "Unidade: 1 -  Fundo Municipal de Saúde \nAção: 1013 - Aquisição de Bens Imobilizado para Secretaria Municipal de Saúde \nFuncional: 0010.0301.0037 \n"
private def dup_40b0aef643f26d25_c6 : String := "Referência Modalidade de Aplicação  Vínculo Valor \n 3339093000000000000 - Indenizações e restituições 353 1.000,00 \n \n"
private def dup_40b0aef643f26d25_c7 : String := "3449052000000000000 - Equipamentos e material permanente 353 240.000,00 \n \n3449052000000000000 - Equipamentos e material permanente 365 5.000,00 \nÓrgão: 8 -  Secretaria Municipal de Saúde \n"
private def dup_40b0aef643f26d25_c8 : String := "Unidade: 1 -  Fundo Municipal de Saúde \nAção: 2050 - Manutenção das Atividades do Departamento Médico \nFuncional: 0010.0301.0037 \nReferência Modalidade de Aplicação  Vínculo Valor \n"
private def dup_40b0aef643f26d25_c9 : String := " \n3339030000000000000 - Material de consumo 365 5.000,00 \n \n3339032000000000000 - Material, bem ou serviço para distribuição gratuita 365 6.000,00 \n \n"
private def dup_40b0aef643f26d25_c10 : String := "3339039000000000000 - Outros serviços de terceiros - pessoa jurídica 365 8.000,00 \n \n3337230000000000000 - Material de consumo 495 100.000,00 \n"
private def dup_40b0aef643f26d25_c11 : String := " 3339093000000000000 - Indenizações e restituições 495 1.000,00 \n    Órgão: 8 -  Secretaria Municipal de Saúde \nUnidade: 1 -  Fundo Municipal de Saúde \n"
private def dup_40b0aef643f26d25_c12 : String := "Ação: 2052 - Manutenção das Atividades dos Consórcios - Ciscopar e Consamu \nFuncional: 0010.0301.0037 \nReferência Modalidade de Aplicação   Vínculo Valor \n"
private def dup_40b0aef643f26d25_c13 : String := "507 3317170000000000000 - Rateio pela participação em consórcio público 496 145.015,24 \n510 3337170000000000000 - Rateio pela participação em consórcio público 496 80.208,17 \n"
private def dup_40b0aef643f26d25_c14 : String := "513 3449052000000000000 - Equipamentos e material permanente 496 757,59 \nTOTAL 597.981,00 \nArt. 3º  Esta Lei entra em vigor na data de sua publicação.  "
def dup_40b0aef643f26d25_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-08-31;2020", sourceId := 271, snapshot := "txt/271.txt", sha256 := "4220a1c7436d56b6080bd92c035721cf44878b9d62152b61177b97de6bdffe08", trechoExato := "", inicio := 4754, fim := 6911, linhaInicio := 97, linhaFim := 135, ponteiroJson := "", trechoPartes := [dup_40b0aef643f26d25_c0, dup_40b0aef643f26d25_c1, dup_40b0aef643f26d25_c2, dup_40b0aef643f26d25_c3, dup_40b0aef643f26d25_c4, dup_40b0aef643f26d25_c5, dup_40b0aef643f26d25_c6, dup_40b0aef643f26d25_c7, dup_40b0aef643f26d25_c8, dup_40b0aef643f26d25_c9, dup_40b0aef643f26d25_c10, dup_40b0aef643f26d25_c11, dup_40b0aef643f26d25_c12, dup_40b0aef643f26d25_c13, dup_40b0aef643f26d25_c14] }
private def dup_40b0aef643f26d25_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 78, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_40b0aef643f26d25_c0 = some (dup_40b0aef643f26d25_s0, [(.cabecalho .artigo 300 false, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 195, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p1 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s0 dup_40b0aef643f26d25_c1 = some (dup_40b0aef643f26d25_s1, [(.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 317, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p2 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s1 dup_40b0aef643f26d25_c2 = some (dup_40b0aef643f26d25_s2, [(.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 434, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p3 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s2 dup_40b0aef643f26d25_c3 = some (dup_40b0aef643f26d25_s3, [(.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 596, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p4 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s3 dup_40b0aef643f26d25_c4 = some (dup_40b0aef643f26d25_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 742, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p5 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s4 dup_40b0aef643f26d25_c5 = some (dup_40b0aef643f26d25_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 860, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p6 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s5 dup_40b0aef643f26d25_c6 = some (dup_40b0aef643f26d25_s6, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1049, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p7 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s6 dup_40b0aef643f26d25_c7 = some (dup_40b0aef643f26d25_s7, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1230, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p8 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s7 dup_40b0aef643f26d25_c8 = some (dup_40b0aef643f26d25_s8, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1380, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p9 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s8 dup_40b0aef643f26d25_c9 = some (dup_40b0aef643f26d25_s9, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1523, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p10 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s9 dup_40b0aef643f26d25_c10 = some (dup_40b0aef643f26d25_s10, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1675, lineCount := 31, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p11 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s10 dup_40b0aef643f26d25_c11 = some (dup_40b0aef643f26d25_s11, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1830, lineCount := 34, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p12 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s11 dup_40b0aef643f26d25_c12 = some (dup_40b0aef643f26d25_s12, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s13 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 2005, lineCount := 36, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p13 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s12 dup_40b0aef643f26d25_c13 = some (dup_40b0aef643f26d25_s13, [(.texto, false), (.texto, false)]) := by decide +kernel
private def dup_40b0aef643f26d25_s14 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 32, Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 2157, lineCount := 38, prevRefArt := false, prevRefSub := false }
private theorem dup_40b0aef643f26d25_p14 : BrLaw.Evidencia.escanearParte dup_40b0aef643f26d25_s13 dup_40b0aef643f26d25_c14 = some (dup_40b0aef643f26d25_s14, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem dup_40b0aef643f26d25_fim : BrLaw.Evidencia.finalizarScan dup_40b0aef643f26d25_s14 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem dup_40b0aef643f26d25 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_40b0aef643f26d25_evidencia .artigo [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p12 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p13 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_40b0aef643f26d25_p14 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_40b0aef643f26d25_s14))))))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_40b0aef643f26d25_fim (by decide +kernel)

end BrLaw.Achados.Gua
