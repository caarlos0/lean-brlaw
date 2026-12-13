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

-- RI 1/2026 | verificada_no_kernel | Art. 183 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_ac8dfebb2182d84f_c0 : String := "Art. 183. Moção é a proposição pela qual a Câmara Municipal se manifesta, de forma expressa e\n"
private def par_conf_ac8dfebb2182d84f_c1 : String := "fundamentada, sobre fato determinado de interesse público, para registrar aplauso, congratulação, pesar,\n"
private def par_conf_ac8dfebb2182d84f_c2 : String := "solidariedade, apoio, apelo, protesto ou repúdio, vedada sua utilização para promoção pessoal, propaganda\npolítico-partidária ou ofensa à honra e à imagem de pessoas.\n\n"
private def par_conf_ac8dfebb2182d84f_c3 : String := "§1º A moção conterá a identificação do fato determinado, a motivação sucinta, o destinatário, quando houver,\n"
private def par_conf_ac8dfebb2182d84f_c4 : String := "e a providência pretendida, admitindo-se, conforme o caso, o encaminhamento da deliberação às autoridades,\nentidades ou interessados.\n\n"
private def par_conf_ac8dfebb2182d84f_c5 : String := "§2º A moção que contiver imputação ofensiva, linguagem incompatível com o decoro parlamentar, ou que não\n"
private def par_conf_ac8dfebb2182d84f_c6 : String := "descreva fato determinado e verificável não será recebida, aplicando-se o procedimento regimental de controle\n"
private def par_conf_ac8dfebb2182d84f_c7 : String := "de admissibilidade e recurso, quando cabível, e também não será recebida, no período eleitoral, a moção que\n\n\n\n"
private def par_conf_ac8dfebb2182d84f_c8 : String := "                                                                                               61 | P á g i n a\n           Rua João Pessoa, nº. 1051 CEP: 85.998-029. Fone (45) 3256-1279.\n"
private def par_conf_ac8dfebb2182d84f_c9 : String := "                          camarademercedes@hotmail.com\n\x0c                               CAMARA MUNICIPAL DE MERCEDES\n                                       Estado do Paraná\n\n\n"
private def par_conf_ac8dfebb2182d84f_c10 : String := "tenha conteúdo ou finalidade aptos a caracterizar propaganda eleitoral, promoção pessoal de pré-candidato,\n"
private def par_conf_ac8dfebb2182d84f_c11 : String := "candidato, partido ou federação, ou ataque pessoal com potencial de influenciar o eleitorado.\n\n"
private def par_conf_ac8dfebb2182d84f_c12 : String := "Parágrafo único. Subscrita, no mínimo, por 1/3 (um terço) dos Vereadores, a moção será lida no Expediente,\n"
private def par_conf_ac8dfebb2182d84f_c13 : String := "encaminhada à Comissão de Constituição, Legislação e Redação para exame de juridicidade, regimentalidade\n"
private def par_conf_ac8dfebb2182d84f_c14 : String := "e técnica legislativa, e, em seguida, incluída na Ordem do Dia para deliberação do Plenário.\n\n\n                                              Capítulo VI\n"
private def par_conf_ac8dfebb2182d84f_c15 : String := "                                     DOS REQUERIMENTOS INTERNOS"
def par_conf_ac8dfebb2182d84f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:regimento.interno:2026-06-15;1", sourceId := 1475, snapshot := "txt/1475.txt", sha256 := "b5af58ce8348a1ce313425b8285d254d1a6954840b40a579aff15979182808b4", trechoExato := "", inicio := 177061, fim := 178989, linhaInicio := 3510, linhaFim := 3541, ponteiroJson := "", trechoPartes := [par_conf_ac8dfebb2182d84f_c0, par_conf_ac8dfebb2182d84f_c1, par_conf_ac8dfebb2182d84f_c2, par_conf_ac8dfebb2182d84f_c3, par_conf_ac8dfebb2182d84f_c4, par_conf_ac8dfebb2182d84f_c5, par_conf_ac8dfebb2182d84f_c6, par_conf_ac8dfebb2182d84f_c7, par_conf_ac8dfebb2182d84f_c8, par_conf_ac8dfebb2182d84f_c9, par_conf_ac8dfebb2182d84f_c10, par_conf_ac8dfebb2182d84f_c11, par_conf_ac8dfebb2182d84f_c12, par_conf_ac8dfebb2182d84f_c13, par_conf_ac8dfebb2182d84f_c14, par_conf_ac8dfebb2182d84f_c15] }
private def par_conf_ac8dfebb2182d84f_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 94, lineCount := 1, prevRefArt := true, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_ac8dfebb2182d84f_c0 = some (par_conf_ac8dfebb2182d84f_s0, [(.cabecalho .artigo 18300 false, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 199, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p1 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s0 par_conf_ac8dfebb2182d84f_c1 = some (par_conf_ac8dfebb2182d84f_s1, [(.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 367, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p2 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s1 par_conf_ac8dfebb2182d84f_c2 = some (par_conf_ac8dfebb2182d84f_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 476, lineCount := 6, prevRefArt := true, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p3 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s2 par_conf_ac8dfebb2182d84f_c3 = some (par_conf_ac8dfebb2182d84f_s3, [(.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 611, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p4 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s3 par_conf_ac8dfebb2182d84f_c4 = some (par_conf_ac8dfebb2182d84f_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 716, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p5 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s4 par_conf_ac8dfebb2182d84f_c5 = some (par_conf_ac8dfebb2182d84f_s5, [(.cabecalho .paragrafo 200 false, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 826, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p6 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s5 par_conf_ac8dfebb2182d84f_c6 = some (par_conf_ac8dfebb2182d84f_s6, [(.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 937, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p7 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s6 par_conf_ac8dfebb2182d84f_c7 = some (par_conf_ac8dfebb2182d84f_s7, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1124, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p8 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s7 par_conf_ac8dfebb2182d84f_c8 = some (par_conf_ac8dfebb2182d84f_s8, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1298, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p9 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s8 par_conf_ac8dfebb2182d84f_c9 = some (par_conf_ac8dfebb2182d84f_s9, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1405, lineCount := 23, prevRefArt := true, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p10 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s9 par_conf_ac8dfebb2182d84f_c10 = some (par_conf_ac8dfebb2182d84f_s10, [(.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1500, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p11 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s10 par_conf_ac8dfebb2182d84f_c11 = some (par_conf_ac8dfebb2182d84f_s11, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1607, lineCount := 26, prevRefArt := true, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p12 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s11 par_conf_ac8dfebb2182d84f_c12 = some (par_conf_ac8dfebb2182d84f_s12, [(.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s13 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1712, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p13 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s12 par_conf_ac8dfebb2182d84f_c13 = some (par_conf_ac8dfebb2182d84f_s13, [(.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_s14 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1865, lineCount := 31, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p14 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s13 par_conf_ac8dfebb2182d84f_c14 = some (par_conf_ac8dfebb2182d84f_s14, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_ac8dfebb2182d84f_f15 : List Char := [Char.ofNat 83, Char.ofNat 79, Char.ofNat 78, Char.ofNat 82, Char.ofNat 69, Char.ofNat 84, Char.ofNat 78, Char.ofNat 73, Char.ofNat 32, Char.ofNat 83, Char.ofNat 79, Char.ofNat 84, Char.ofNat 78, Char.ofNat 69, Char.ofNat 77, Char.ofNat 73, Char.ofNat 82, Char.ofNat 69, Char.ofNat 85, Char.ofNat 81, Char.ofNat 69, Char.ofNat 82, Char.ofNat 32, Char.ofNat 83, Char.ofNat 79, Char.ofNat 68, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def par_conf_ac8dfebb2182d84f_s15 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_conf_ac8dfebb2182d84f_f15 :: par_conf_ac8dfebb2182d84f_s14.curFragsRev, charCount := 1928, lineCount := 31, prevRefArt := false, prevRefSub := false }
private theorem par_conf_ac8dfebb2182d84f_p15 : BrLaw.Evidencia.escanearParte par_conf_ac8dfebb2182d84f_s14 par_conf_ac8dfebb2182d84f_c15 = some (par_conf_ac8dfebb2182d84f_s15, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_conf_ac8dfebb2182d84f_s14) (p := par_conf_ac8dfebb2182d84f_c15) (frag := par_conf_ac8dfebb2182d84f_f15) (n := 63) (by decide +kernel) rfl (by decide)
private theorem par_conf_ac8dfebb2182d84f_fim : BrLaw.Evidencia.finalizarScan par_conf_ac8dfebb2182d84f_s15 = some (.texto, false) := by decide +kernel
theorem par_conf_ac8dfebb2182d84f : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_ac8dfebb2182d84f_evidencia [1, 100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p12 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p13 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p14 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_ac8dfebb2182d84f_p15 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_ac8dfebb2182d84f_s15)))))))))))))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_ac8dfebb2182d84f_fim (by decide +kernel)

end BrLaw.Achados.Mer
