import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 892/2005 | verificada_no_kernel | Artigo duplicado: Art. 2
private def dup_14969aa151eeae55_c0 : String := "Art. 2º. - Para atender as despesas decorrentes desta Lei, fica o Chefe do Poder\nExecutivo autorizado a abrir Crédito Adicional Especial no orçamento vigente , de acordo com a\n"
private def dup_14969aa151eeae55_c1 : String := "seguinte classificação Orçamentária :\n\n                              05.00 – SECRETARIA DE EDUCAÇÃO E CULTURA\n                             05.02 – DEPARTAMENTO DE ENSINO\n"
private def dup_14969aa151eeae55_c2 : String := "                             12.364.435.2030 – Assist. a Estudantes Ens.Superior de Graduação\n                             3000000000-00 - Despesas Correntes\n"
private def dup_14969aa151eeae55_c3 : String := "                             3300000000-00 - Outras Despesas Correntes\n                             3350000000-00 - Transfs. a Insts.privs.s/fins Lucrativos\n"
private def dup_14969aa151eeae55_c4 : String := "                             3350410000-00 - Contribuições\n                             3350410300-00 - Contribuições a Entidades Educacionais\n"
private def dup_14969aa151eeae55_c5 : String := "                                              Recursos Ordinários Livres (Ex.Corr.)      R$ 26.000,00\n                                       1000 -\n\n\n\n"
private def dup_14969aa151eeae55_c6 : String := "              Art. 2.º - Os recursos necessários a cumprimento desta lei, decorrerão do previsto no"
def dup_14969aa151eeae55_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2005-04-20;892", sourceId := 1460465743, snapshot := "txt/1460465743.txt", sha256 := "92bb7e27d71f1a61eb177ebe1b860b1585ed398920295412c29efba07948d000", trechoExato := "", inicio := 962, fim := 2016, linhaInicio := 27, linhaFim := 44, ponteiroJson := "", trechoPartes := [dup_14969aa151eeae55_c0, dup_14969aa151eeae55_c1, dup_14969aa151eeae55_c2, dup_14969aa151eeae55_c3, dup_14969aa151eeae55_c4, dup_14969aa151eeae55_c5, dup_14969aa151eeae55_c6] }
private def dup_14969aa151eeae55_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 176, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem dup_14969aa151eeae55_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_14969aa151eeae55_c0 = some (dup_14969aa151eeae55_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def dup_14969aa151eeae55_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 346, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem dup_14969aa151eeae55_p1 : BrLaw.Evidencia.escanearParte dup_14969aa151eeae55_s0 dup_14969aa151eeae55_c1 = some (dup_14969aa151eeae55_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_14969aa151eeae55_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 504, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem dup_14969aa151eeae55_p2 : BrLaw.Evidencia.escanearParte dup_14969aa151eeae55_s1 dup_14969aa151eeae55_c2 = some (dup_14969aa151eeae55_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def dup_14969aa151eeae55_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 661, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem dup_14969aa151eeae55_p3 : BrLaw.Evidencia.escanearParte dup_14969aa151eeae55_s2 dup_14969aa151eeae55_c3 = some (dup_14969aa151eeae55_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def dup_14969aa151eeae55_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 804, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem dup_14969aa151eeae55_p4 : BrLaw.Evidencia.escanearParte dup_14969aa151eeae55_s3 dup_14969aa151eeae55_c4 = some (dup_14969aa151eeae55_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def dup_14969aa151eeae55_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 955, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem dup_14969aa151eeae55_p5 : BrLaw.Evidencia.escanearParte dup_14969aa151eeae55_s4 dup_14969aa151eeae55_c5 = some (dup_14969aa151eeae55_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_14969aa151eeae55_f6 : List Char := [Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 105, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 186, Char.ofNat 46, Char.ofNat 50, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def dup_14969aa151eeae55_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_14969aa151eeae55_f6 :: dup_14969aa151eeae55_s5.curFragsRev, charCount := 1054, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem dup_14969aa151eeae55_p6 : BrLaw.Evidencia.escanearParte dup_14969aa151eeae55_s5 dup_14969aa151eeae55_c6 = some (dup_14969aa151eeae55_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_14969aa151eeae55_s5) (p := dup_14969aa151eeae55_c6) (frag := dup_14969aa151eeae55_f6) (n := 99) (by decide +kernel) rfl (by decide)
private theorem dup_14969aa151eeae55_fim : BrLaw.Evidencia.finalizarScan dup_14969aa151eeae55_s6 = some (.cabecalho .artigo 200 false, false) := by decide +kernel
theorem dup_14969aa151eeae55 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_14969aa151eeae55_evidencia .artigo [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_14969aa151eeae55_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_14969aa151eeae55_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_14969aa151eeae55_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_14969aa151eeae55_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_14969aa151eeae55_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_14969aa151eeae55_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_14969aa151eeae55_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_14969aa151eeae55_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_14969aa151eeae55_fim (by decide +kernel)

-- LO 2258/2025 | verificada_no_kernel | Artigo duplicado: Art. 15
private def dup_7ac40c89951e19df_c0 : String := "Art. 15 O Anexo V – Das Atribuições dos Cargos de Provimento em Comissão\nda Lei nº 1.655, de 15 de julho de 2014 passa a vigorar com as alterações previstas no Anexo\nII desta Lei.\n\n"
private def dup_7ac40c89951e19df_c1 : String := "                Art. 15 Esta Lei entra em vigor na data de sua publicação."
def dup_7ac40c89951e19df_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-02-25;2258", sourceId := 2059240107, snapshot := "txt/2059240107.txt", sha256 := "facd10809bf4485861fbe01a8c1ca9042fbd7c12dfe19555daf2eae524892284", trechoExato := "", inicio := 14640, fim := 14895, linhaInicio := 240, linhaFim := 244, ponteiroJson := "", trechoPartes := [dup_7ac40c89951e19df_c0, dup_7ac40c89951e19df_c1] }
private def dup_7ac40c89951e19df_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem dup_7ac40c89951e19df_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_7ac40c89951e19df_c0 = some (dup_7ac40c89951e19df_s0, [(.cabecalho .artigo 1500 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_7ac40c89951e19df_f1 : List Char := [Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 53, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def dup_7ac40c89951e19df_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_7ac40c89951e19df_f1 :: dup_7ac40c89951e19df_s0.curFragsRev, charCount := 255, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem dup_7ac40c89951e19df_p1 : BrLaw.Evidencia.escanearParte dup_7ac40c89951e19df_s0 dup_7ac40c89951e19df_c1 = some (dup_7ac40c89951e19df_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_7ac40c89951e19df_s0) (p := dup_7ac40c89951e19df_c1) (frag := dup_7ac40c89951e19df_f1) (n := 74) (by decide +kernel) rfl (by decide)
private theorem dup_7ac40c89951e19df_fim : BrLaw.Evidencia.finalizarScan dup_7ac40c89951e19df_s1 = some (.cabecalho .artigo 1500 false, false) := by decide +kernel
theorem dup_7ac40c89951e19df : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_7ac40c89951e19df_evidencia .artigo [1500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_7ac40c89951e19df_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_7ac40c89951e19df_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_7ac40c89951e19df_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_7ac40c89951e19df_fim (by decide +kernel)

end BrLaw.Achados.Nsr
