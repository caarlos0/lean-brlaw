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

-- RI 1/2026 | verificada_no_kernel | Art. 233 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_da86672ec7b2f8a7_c0 : String := "Art. 233. Sempre que houver dúvida quanto ao resultado de votação, o Presidente, de ofício ou a requerimento\n"
private def par_conf_da86672ec7b2f8a7_c1 : String := "de qualquer Vereador, determinará a verificação do resultado, por uma única vez, antes de se passar a outro\nassunto.\n\n"
private def par_conf_da86672ec7b2f8a7_c2 : String := "§1º Quando a votação tiver sido simbólica, a verificação será realizada mediante votação nominal, observado\no procedimento previsto neste Regimento.\n\n"
private def par_conf_da86672ec7b2f8a7_c3 : String := "§2º Quando a votação tiver sido nominal por painel eletrônico ou por outro sistema eletrônico oficial, a\n"
private def par_conf_da86672ec7b2f8a7_c4 : String := "verificação ocorrerá mediante conferência do registro individual dos votos no sistema e do relatório\n"
private def par_conf_da86672ec7b2f8a7_c5 : String := "correspondente e, persistindo dúvida ou constatada falha técnica, o Presidente determinará a repetição da\nvotação nominal.\n\n"
private def par_conf_da86672ec7b2f8a7_c6 : String := "§3º Na verificação ou repetição de votação, somente serão admitidos votos dos Vereadores presentes no\nmomento em que ela for realizada.\n\n"
private def par_conf_da86672ec7b2f8a7_c7 : String := "Parágrafo único. O pedido de verificação será formulado verbalmente imediatamente após a proclamação do\n"
private def par_conf_da86672ec7b2f8a7_c8 : String := "resultado pelo Presidente e antes do anúncio de nova matéria ou do prosseguimento da pauta.\n\n\n                                              Subseção VII\n"
private def par_conf_da86672ec7b2f8a7_c9 : String := "                                          Da Justificativa de Voto\n\n\n\n\n                                                                                             77 | P á g i n a\n"
private def par_conf_da86672ec7b2f8a7_c10 : String := "           Rua João Pessoa, nº. 1051 CEP: 85.998-029. Fone (45) 3256-1279.\n                          camarademercedes@hotmail.com\n\x0c                              CAMARA MUNICIPAL DE MERCEDES\n"
private def par_conf_da86672ec7b2f8a7_c11 : String := "                                      Estado do Paraná"
def par_conf_da86672ec7b2f8a7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:regimento.interno:2026-06-15;1", sourceId := 1475, snapshot := "txt/1475.txt", sha256 := "b5af58ce8348a1ce313425b8285d254d1a6954840b40a579aff15979182808b4", trechoExato := "", inicio := 220561, fim := 222087, linhaInicio := 4423, linhaFim := 4452, ponteiroJson := "", trechoPartes := [par_conf_da86672ec7b2f8a7_c0, par_conf_da86672ec7b2f8a7_c1, par_conf_da86672ec7b2f8a7_c2, par_conf_da86672ec7b2f8a7_c3, par_conf_da86672ec7b2f8a7_c4, par_conf_da86672ec7b2f8a7_c5, par_conf_da86672ec7b2f8a7_c6, par_conf_da86672ec7b2f8a7_c7, par_conf_da86672ec7b2f8a7_c8, par_conf_da86672ec7b2f8a7_c9, par_conf_da86672ec7b2f8a7_c10, par_conf_da86672ec7b2f8a7_c11] }
private def par_conf_da86672ec7b2f8a7_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 109, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_da86672ec7b2f8a7_c0 = some (par_conf_da86672ec7b2f8a7_s0, [(.cabecalho .artigo 23300 false, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 227, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p1 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s0 par_conf_da86672ec7b2f8a7_c1 = some (par_conf_da86672ec7b2f8a7_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 377, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p2 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s1 par_conf_da86672ec7b2f8a7_c2 = some (par_conf_da86672ec7b2f8a7_s2, [(.cabecalho .paragrafo 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 482, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p3 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s2 par_conf_da86672ec7b2f8a7_c3 = some (par_conf_da86672ec7b2f8a7_s3, [(.cabecalho .paragrafo 200 false, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 583, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p4 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s3 par_conf_da86672ec7b2f8a7_c4 = some (par_conf_da86672ec7b2f8a7_s4, [(.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 707, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p5 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s4 par_conf_da86672ec7b2f8a7_c5 = some (par_conf_da86672ec7b2f8a7_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 844, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p6 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s5 par_conf_da86672ec7b2f8a7_c6 = some (par_conf_da86672ec7b2f8a7_s6, [(.cabecalho .paragrafo 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 948, lineCount := 16, prevRefArt := true, prevRefSub := true }
private theorem par_conf_da86672ec7b2f8a7_p7 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s6 par_conf_da86672ec7b2f8a7_c7 = some (par_conf_da86672ec7b2f8a7_s7, [(.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1101, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p8 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s7 par_conf_da86672ec7b2f8a7_c8 = some (par_conf_da86672ec7b2f8a7_s8, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1282, lineCount := 26, prevRefArt := true, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p9 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s8 par_conf_da86672ec7b2f8a7_c9 = some (par_conf_da86672ec7b2f8a7_s9, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1472, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p10 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s9 par_conf_da86672ec7b2f8a7_c10 = some (par_conf_da86672ec7b2f8a7_s10, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_da86672ec7b2f8a7_f11 : List Char := [Char.ofNat 225, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def par_conf_da86672ec7b2f8a7_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_conf_da86672ec7b2f8a7_f11 :: par_conf_da86672ec7b2f8a7_s10.curFragsRev, charCount := 1526, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem par_conf_da86672ec7b2f8a7_p11 : BrLaw.Evidencia.escanearParte par_conf_da86672ec7b2f8a7_s10 par_conf_da86672ec7b2f8a7_c11 = some (par_conf_da86672ec7b2f8a7_s11, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_conf_da86672ec7b2f8a7_s10) (p := par_conf_da86672ec7b2f8a7_c11) (frag := par_conf_da86672ec7b2f8a7_f11) (n := 54) (by decide +kernel) rfl (by decide)
private theorem par_conf_da86672ec7b2f8a7_fim : BrLaw.Evidencia.finalizarScan par_conf_da86672ec7b2f8a7_s11 = some (.texto, false) := by decide +kernel
theorem par_conf_da86672ec7b2f8a7 : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_da86672ec7b2f8a7_evidencia [1, 100, 200, 300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_da86672ec7b2f8a7_p11 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_da86672ec7b2f8a7_s11)))))))))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_da86672ec7b2f8a7_fim (by decide +kernel)

end BrLaw.Achados.Mer
