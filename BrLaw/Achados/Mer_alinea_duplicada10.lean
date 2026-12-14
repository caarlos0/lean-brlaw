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

-- LO 437/2005 | verificada_no_kernel | Alínea duplicada em Art. 10, inciso II: e)
def ali_dup_18f870becb958a5f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2005-06-16;437", sourceId := 618159090477, snapshot := "txt/618159090477.txt", sha256 := "87a4f60f2022e74dfb180a6b299358467fc2dfda5d4e7cdbacefc1e42562cdb2", trechoExato := "e) autras despesas correntes;\n    d) investimentos;\n    e) inversOes financeiras, e", inicio := 8351, fim := 8434, linhaInicio := 225, linhaFim := 227, ponteiroJson := "" }
theorem ali_dup_18f870becb958a5f : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_18f870becb958a5f_evidencia .alinea [500] := by decide +kernel

-- LC 6/2008 | verificada_no_kernel | Alínea duplicada em Art. 9, inciso I: a), b)
private def ali_dup_5db25601e6c2e846_c0 : String := "a) Rodovias;\n\n      b) Vias perimetrais:\n\n      c) Vias de penelra9ao;\n\n      d) Via estrutural.\n\n11 - Classe 2 . Tratego medio, compreendendo:\n\n      a) Vias coletoras;\n\n"
private def ali_dup_5db25601e6c2e846_c1 : String := "111 - Classe 3 - Tratego leve, compreendendo:\n\n      a) Vias locais;\n\n      b) Estradas vicinais."
def ali_dup_5db25601e6c2e846_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2008-10-23;6", sourceId := 69144944274, snapshot := "txt/69144944274.txt", sha256 := "83dbf3ca0acfe521c93e8a70bb65d57f0b3000e3dc85d2248e247405734e12e4", trechoExato := "", inicio := 10233, fim := 10501, linhaInicio := 326, linhaFim := 342, ponteiroJson := "", trechoPartes := [ali_dup_5db25601e6c2e846_c0, ali_dup_5db25601e6c2e846_c1] }
private def ali_dup_5db25601e6c2e846_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 171, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_5db25601e6c2e846_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_5db25601e6c2e846_c0 = some (ali_dup_5db25601e6c2e846_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false), (.cabecalho .alinea 400 false, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_5db25601e6c2e846_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 268, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_5db25601e6c2e846_p1 : BrLaw.Evidencia.escanearParte ali_dup_5db25601e6c2e846_s0 ali_dup_5db25601e6c2e846_c1 = some (ali_dup_5db25601e6c2e846_s1, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_5db25601e6c2e846_fim : BrLaw.Evidencia.finalizarScan ali_dup_5db25601e6c2e846_s1 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_5db25601e6c2e846 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_5db25601e6c2e846_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_5db25601e6c2e846_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_5db25601e6c2e846_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_5db25601e6c2e846_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_5db25601e6c2e846_fim (by decide +kernel)

-- LC 52/2019 | nao_verificada | Alínea duplicada em Art. 29, inciso IV: a), b), c), d), f)
def ali_dup_788932df6a8ae1d9_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;52", sourceId := 534137720587, snapshot := "txt/534137720587.txt", sha256 := "2774098fe0981fd91e6715a303ad111456904836eeaa3a3027a4ee26b92388da", trechoExato := "a) área total do pavimento;", inicio := 13786, fim := 13813, linhaInicio := 338, linhaFim := 338, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;52", sourceId := 534137720587, snapshot := "txt/534137720587.txt", sha256 := "2774098fe0981fd91e6715a303ad111456904836eeaa3a3027a4ee26b92388da", trechoExato := "a) pés direitos;", inicio := 14270, fim := 14286, linhaInicio := 356, linhaFim := 356, ponteiroJson := "" }, { papel := "alinea_duplicada_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;52", sourceId := 534137720587, snapshot := "txt/534137720587.txt", sha256 := "2774098fe0981fd91e6715a303ad111456904836eeaa3a3027a4ee26b92388da", trechoExato := "a) projeto da edificação ou das edificações dentro do lote;", inicio := 14613, fim := 14672, linhaInicio := 370, linhaFim := 370, ponteiroJson := "" }]
theorem ali_dup_788932df6a8ae1d9 : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_788932df6a8ae1d9_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 500, 600, 100, 200, 300, 400, 100, 200, 300, 600, 800, 900] [100, 200, 300, 400, 600] = true) := by decide +kernel

-- LO 1166/2012 | verificada_no_kernel | Alínea duplicada em Art. 28, inciso I: e)
private def ali_dup_d1ab89275ba9fa69_c0 : String := "e) aumento salarial, salvo se for em decorrencia de senten9a judicial,\nde lei ou contrato, ressalvada a revisāo geral anual;\n                 d) criar cargo, emprego ou fun9ā0;\n"
private def ali_dup_d1ab89275ba9fa69_c1 : String := "                 e) alterar estrutura de carreira que implique aumento de despesa;"
def ali_dup_d1ab89275ba9fa69_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2012-07-04;1166", sourceId := 746452885960, snapshot := "txt/746452885960.txt", sha256 := "4ec040847791057edc7ad98a49511ebd7499dcdcdede5c765fd79002904a10a3", trechoExato := "", inicio := 21145, fim := 21404, linhaInicio := 382, linhaFim := 385, ponteiroJson := "", trechoPartes := [ali_dup_d1ab89275ba9fa69_c0, ali_dup_d1ab89275ba9fa69_c1] }
private def ali_dup_d1ab89275ba9fa69_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d1ab89275ba9fa69_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_d1ab89275ba9fa69_c0 = some (ali_dup_d1ab89275ba9fa69_s0, [(.cabecalho .alinea 500 false, false), (.texto, false), (.cabecalho .alinea 400 false, false)]) := by decide +kernel
private def ali_dup_d1ab89275ba9fa69_f1 : List Char := [Char.ofNat 59, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def ali_dup_d1ab89275ba9fa69_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_d1ab89275ba9fa69_f1 :: ali_dup_d1ab89275ba9fa69_s0.curFragsRev, charCount := 259, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d1ab89275ba9fa69_p1 : BrLaw.Evidencia.escanearParte ali_dup_d1ab89275ba9fa69_s0 ali_dup_d1ab89275ba9fa69_c1 = some (ali_dup_d1ab89275ba9fa69_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_d1ab89275ba9fa69_s0) (p := ali_dup_d1ab89275ba9fa69_c1) (frag := ali_dup_d1ab89275ba9fa69_f1) (n := 82) (by decide +kernel) rfl (by decide)
private theorem ali_dup_d1ab89275ba9fa69_fim : BrLaw.Evidencia.finalizarScan ali_dup_d1ab89275ba9fa69_s1 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_d1ab89275ba9fa69 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_d1ab89275ba9fa69_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d1ab89275ba9fa69_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d1ab89275ba9fa69_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_d1ab89275ba9fa69_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_d1ab89275ba9fa69_fim (by decide +kernel)

-- LO 535/2006 | verificada_no_kernel | Alínea duplicada em Art. 10, inciso II: e)
def ali_dup_f151e986cd282316_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2006-07-03;535", sourceId := 98224774876, snapshot := "txt/98224774876.txt", sha256 := "03031a2dd7bd95e99407d11705009af1eebbfb3aae108793b5f21d8eeae62c74", trechoExato := "e) outras despesas correntes;\nd) investimentos;\ne) invers6es jinanceiras, e", inicio := 8144, fim := 8219, linhaInicio := 198, linhaFim := 200, ponteiroJson := "" }
theorem ali_dup_f151e986cd282316 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_f151e986cd282316_evidencia .alinea [500] := by decide +kernel

-- LO 1600/2019 | verificada_no_kernel | Alínea duplicada em Art. 15, parágrafo único, inciso IV: a)
def ali_dup_f5fc3d26943edd02_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-12-03;1600", sourceId := 1001559556675, snapshot := "txt/1001559556675.txt", sha256 := "b5475199c82e6e1dd0f7171cc54137265a51f8992cf0674c2f76b73be20549d2", trechoExato := "a) o desenvolvimento de capacidades e habilidades para o exercício da\nparticipação social e cidadania;\n\na) a conquista de melhores graus de liberdade, respeito à dignidade", inicio := 15522, fim := 15693, linhaInicio := 393, linhaFim := 396, ponteiroJson := "" }
theorem ali_dup_f5fc3d26943edd02 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_f5fc3d26943edd02_evidencia .alinea [100] := by decide +kernel

end BrLaw.Achados.Mer
