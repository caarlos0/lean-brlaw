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

-- LO 728/2008 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso I: a), b), c), d)
private def ali_dup_32c4b1dc9475804c_c0 : String := "a) área minima de 230,00 m';\n\n       b) testada mínima de 11,00 m;\n\n\n      c) recuo mlnimo frontal de 3,00 m;\n"
private def ali_dup_32c4b1dc9475804c_c1 : String := "                                                                            PUBLICADO\n      d) afastamento mlnimo lateral de 1,50 m.\n"
private def ali_dup_32c4b1dc9475804c_c2 : String := "                                                                 Dat.      A'!   .f-..2iLf2o.QL\n      11- Em se tratando de lotes de esquina:\n"
private def ali_dup_32c4b1dc9475804c_c3 : String := "                                                                 O\x1f\"o       Q p\\Uy Yitg.\n                                                                 Pagina\"         03\n"
private def ali_dup_32c4b1dc9475804c_c4 : String := "      a) área mlnima de 250,00 m';                              NO E.içOo, \x1f 75\n      b) testada minima de 12,00 m;\n\n\n      c) recuo mínimo frontal de 3,00 m;\n\n"
private def ali_dup_32c4b1dc9475804c_c5 : String := "      d) afastamento mlnimo lateral interno de 1,50 m."
def ali_dup_32c4b1dc9475804c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-01-31;728", sourceId := 638411513931, snapshot := "txt/638411513931.txt", sha256 := "a9845b5e48eae0687f698870675db4aa167fa5cd25cef5322f39830463a2dc28", trechoExato := "", inicio := 877, fim := 1649, linhaInicio := 26, linhaFim := 44, ponteiroJson := "", trechoPartes := [ali_dup_32c4b1dc9475804c_c0, ali_dup_32c4b1dc9475804c_c1, ali_dup_32c4b1dc9475804c_c2, ali_dup_32c4b1dc9475804c_c3, ali_dup_32c4b1dc9475804c_c4, ali_dup_32c4b1dc9475804c_c5] }
private def ali_dup_32c4b1dc9475804c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 110, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_32c4b1dc9475804c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_32c4b1dc9475804c_c0 = some (ali_dup_32c4b1dc9475804c_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 300 false, false)]) := by decide +kernel
private def ali_dup_32c4b1dc9475804c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 243, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_32c4b1dc9475804c_p1 : BrLaw.Evidencia.escanearParte ali_dup_32c4b1dc9475804c_s0 ali_dup_32c4b1dc9475804c_c1 = some (ali_dup_32c4b1dc9475804c_s1, [(.texto, false), (.cabecalho .alinea 400 false, false)]) := by decide +kernel
private def ali_dup_32c4b1dc9475804c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 385, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_32c4b1dc9475804c_p2 : BrLaw.Evidencia.escanearParte ali_dup_32c4b1dc9475804c_s1 ali_dup_32c4b1dc9475804c_c2 = some (ali_dup_32c4b1dc9475804c_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_32c4b1dc9475804c_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 558, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_32c4b1dc9475804c_p3 : BrLaw.Evidencia.escanearParte ali_dup_32c4b1dc9475804c_s2 ali_dup_32c4b1dc9475804c_c3 = some (ali_dup_32c4b1dc9475804c_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_32c4b1dc9475804c_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 718, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_32c4b1dc9475804c_p4 : BrLaw.Evidencia.escanearParte ali_dup_32c4b1dc9475804c_s3 ali_dup_32c4b1dc9475804c_c4 = some (ali_dup_32c4b1dc9475804c_s4, [(.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_32c4b1dc9475804c_f5 : List Char := [Char.ofNat 46, Char.ofNat 109, Char.ofNat 32, Char.ofNat 48, Char.ofNat 53, Char.ofNat 44, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 105, Char.ofNat 110, Char.ofNat 108, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 97, Char.ofNat 102, Char.ofNat 97, Char.ofNat 32, Char.ofNat 41, Char.ofNat 100, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def ali_dup_32c4b1dc9475804c_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_32c4b1dc9475804c_f5 :: ali_dup_32c4b1dc9475804c_s4.curFragsRev, charCount := 772, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_32c4b1dc9475804c_p5 : BrLaw.Evidencia.escanearParte ali_dup_32c4b1dc9475804c_s4 ali_dup_32c4b1dc9475804c_c5 = some (ali_dup_32c4b1dc9475804c_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_32c4b1dc9475804c_s4) (p := ali_dup_32c4b1dc9475804c_c5) (frag := ali_dup_32c4b1dc9475804c_f5) (n := 54) (by decide +kernel) rfl (by decide)
private theorem ali_dup_32c4b1dc9475804c_fim : BrLaw.Evidencia.finalizarScan ali_dup_32c4b1dc9475804c_s5 = some (.cabecalho .alinea 400 false, false) := by decide +kernel
theorem ali_dup_32c4b1dc9475804c : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_32c4b1dc9475804c_evidencia .alinea [100, 200, 300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_32c4b1dc9475804c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_32c4b1dc9475804c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_32c4b1dc9475804c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_32c4b1dc9475804c_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_32c4b1dc9475804c_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_32c4b1dc9475804c_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_32c4b1dc9475804c_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_32c4b1dc9475804c_fim (by decide +kernel)

-- LO 437/2005 | verificada_no_kernel | Alínea duplicada em Art. 23, inciso I: e)
private def ali_dup_6a7bca3ff30c5b1e_c0 : String := "e) aumento salanal, salvo se for em decorrencia de senten9a judicial, de lei cu\ncontralo, ressalvada a revisào geral anual;\nd) eriar oorgo. emprego ou lunl'3o;\n"
private def ali_dup_6a7bca3ff30c5b1e_c1 : String := "e) alterar estrutura de carreira que implique aumento de despesa;"
def ali_dup_6a7bca3ff30c5b1e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2005-06-16;437", sourceId := 618159090477, snapshot := "txt/618159090477.txt", sha256 := "87a4f60f2022e74dfb180a6b299358467fc2dfda5d4e7cdbacefc1e42562cdb2", trechoExato := "", inicio := 17754, fim := 17979, linhaInicio := 495, linhaFim := 498, ponteiroJson := "", trechoPartes := [ali_dup_6a7bca3ff30c5b1e_c0, ali_dup_6a7bca3ff30c5b1e_c1] }
private def ali_dup_6a7bca3ff30c5b1e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_6a7bca3ff30c5b1e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_6a7bca3ff30c5b1e_c0 = some (ali_dup_6a7bca3ff30c5b1e_s0, [(.cabecalho .alinea 500 false, false), (.texto, false), (.cabecalho .alinea 400 false, false)]) := by decide +kernel
private def ali_dup_6a7bca3ff30c5b1e_f1 : List Char := [Char.ofNat 59, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]
private def ali_dup_6a7bca3ff30c5b1e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_6a7bca3ff30c5b1e_f1 :: ali_dup_6a7bca3ff30c5b1e_s0.curFragsRev, charCount := 225, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_6a7bca3ff30c5b1e_p1 : BrLaw.Evidencia.escanearParte ali_dup_6a7bca3ff30c5b1e_s0 ali_dup_6a7bca3ff30c5b1e_c1 = some (ali_dup_6a7bca3ff30c5b1e_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_6a7bca3ff30c5b1e_s0) (p := ali_dup_6a7bca3ff30c5b1e_c1) (frag := ali_dup_6a7bca3ff30c5b1e_f1) (n := 65) (by decide +kernel) rfl (by decide)
private theorem ali_dup_6a7bca3ff30c5b1e_fim : BrLaw.Evidencia.finalizarScan ali_dup_6a7bca3ff30c5b1e_s1 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_6a7bca3ff30c5b1e : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_6a7bca3ff30c5b1e_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_6a7bca3ff30c5b1e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_6a7bca3ff30c5b1e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_6a7bca3ff30c5b1e_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_6a7bca3ff30c5b1e_fim (by decide +kernel)

-- ELO 5/2004 | verificada_no_kernel | Alínea duplicada em Art. 554, inciso II: a), b)
private def ali_dup_7769210a993f6498_c0 : String := "a) qualquer das proibições estabelecidas no art. 36 desta Lei\n\nOrgânica;\n\nb) o disposto no inciso V do art. 56 desta Lei Orgânica;\n\n"
private def ali_dup_7769210a993f6498_c1 : String := "HI — por extinção, declarada pela Mesa da Câmara Municipal, quando:\n\na) sofrer condenação judicial em sentença transitada em julgado;\n\n"
private def ali_dup_7769210a993f6498_c2 : String := "b) perder ou tiver suspensos os direitos políticos;"
def ali_dup_7769210a993f6498_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:emenda.lei.organica:2004-08-19;5", sourceId := 1320, snapshot := "txt/1320.txt", sha256 := "db2b65f54266b0890863313ab2fcd11d4562bf5907c11b93bbb69cf154c48bbf", trechoExato := "", inicio := 8945, fim := 9263, linhaInicio := 252, linhaFim := 262, ponteiroJson := "", trechoPartes := [ali_dup_7769210a993f6498_c0, ali_dup_7769210a993f6498_c1, ali_dup_7769210a993f6498_c2] }
private def ali_dup_7769210a993f6498_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 132, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7769210a993f6498_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_7769210a993f6498_c0 = some (ali_dup_7769210a993f6498_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_7769210a993f6498_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 267, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7769210a993f6498_p1 : BrLaw.Evidencia.escanearParte ali_dup_7769210a993f6498_s0 ali_dup_7769210a993f6498_c1 = some (ali_dup_7769210a993f6498_s1, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_7769210a993f6498_f2 : List Char := [Char.ofNat 59, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 237, Char.ofNat 108, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]
private def ali_dup_7769210a993f6498_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_7769210a993f6498_f2 :: ali_dup_7769210a993f6498_s1.curFragsRev, charCount := 318, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7769210a993f6498_p2 : BrLaw.Evidencia.escanearParte ali_dup_7769210a993f6498_s1 ali_dup_7769210a993f6498_c2 = some (ali_dup_7769210a993f6498_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_7769210a993f6498_s1) (p := ali_dup_7769210a993f6498_c2) (frag := ali_dup_7769210a993f6498_f2) (n := 51) (by decide +kernel) rfl (by decide)
private theorem ali_dup_7769210a993f6498_fim : BrLaw.Evidencia.finalizarScan ali_dup_7769210a993f6498_s2 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_7769210a993f6498 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_7769210a993f6498_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7769210a993f6498_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7769210a993f6498_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7769210a993f6498_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_7769210a993f6498_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_7769210a993f6498_fim (by decide +kernel)

-- LC 51/2019 | verificada_no_kernel | Alínea duplicada em Art. 23, inciso I: a)
def ali_dup_9e6c7444495c9676_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;51", sourceId := 302628005718, snapshot := "txt/302628005718.txt", sha256 := "018ba7202838c760629cb011599805f97cd8ccebeba1a482c7091ef88a68d404", trechoExato := "a) Vias coletoras.\n\nWll- Classe 3 - Tráfego leve, compreendendo:\na) Vias locais;", inicio := 22825, fim := 22905, linhaInicio := 613, linhaFim := 616, ponteiroJson := "" }
theorem ali_dup_9e6c7444495c9676 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_9e6c7444495c9676_evidencia .alinea [100] := by decide +kernel

end BrLaw.Achados.Mer
