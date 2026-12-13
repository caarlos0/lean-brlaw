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

-- LO 2195/2023 | verificada_no_kernel | Parágrafo duplicado em Art. 81: § 4º
private def par_dup_3d7e842ddef1768e_c0 : String := "§ 4º - Para a remoção, respeitar-se-á a classificação. O resultado é a soma dos valores \natribuídos conforme segue: \n"
private def par_dup_3d7e842ddef1768e_c1 : String := "I – 0,50 (zero vírgula cinquenta) ponto por ano de serviço ininterrupto no cargo de \nProfessor, Professor de Educação Infantil, Atendente de Creche (em extinção) ou Monitora de \n"
private def par_dup_3d7e842ddef1768e_c2 : String := "Creche (em extinção) prestado na Rede Pública Municipal de Nova Santa Rosa, considerando-se \n"
private def par_dup_3d7e842ddef1768e_c3 : String := "interrupção o previsto nos incisos V, VI e VII do Art. 86 da Lei Complementar nº 012/2009. O tempo \nde serviço deve ser comprovado documentalmente, anexando cópia ao processo; \n"
private def par_dup_3d7e842ddef1768e_c4 : String := "II – Por formação, com comprovação documental, anexando cópia ao processo de \ntransferência. \na) 02 pontos para Nível I – Ensino Médio Magistério; \n"
private def par_dup_3d7e842ddef1768e_c5 : String := "b) 05 pontos para Nível II – Licenciatura Plena; \nc) 06 pontos para Nível III – Especialização na área da Educação com no mínimo 360 horas; \n"
private def par_dup_3d7e842ddef1768e_c6 : String := "d) 07 pontos para Nível IV – Mestrado na área da educação; \ne) 08 pontos para Nível V – Doutorado na área da educação. \n"
private def par_dup_3d7e842ddef1768e_c7 : String := "§ 4º - Para a contagem de pontos por formação, será considerada a maior habilitação do "
def par_dup_3d7e842ddef1768e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-10-17;2195", sourceId := 770179900, snapshot := "txt/770179900.txt", sha256 := "d6013c43b35aa95fc658b24e0f7e003b3bb80f505c9249c91dd82dc742130e18", trechoExato := "", inicio := 76398, fim := 77459, linhaInicio := 1214, linhaFim := 1228, ponteiroJson := "", trechoPartes := [par_dup_3d7e842ddef1768e_c0, par_dup_3d7e842ddef1768e_c1, par_dup_3d7e842ddef1768e_c2, par_dup_3d7e842ddef1768e_c3, par_dup_3d7e842ddef1768e_c4, par_dup_3d7e842ddef1768e_c5, par_dup_3d7e842ddef1768e_c6, par_dup_3d7e842ddef1768e_c7] }
private def par_dup_3d7e842ddef1768e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 117, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_dup_3d7e842ddef1768e_c0 = some (par_dup_3d7e842ddef1768e_s0, [(.cabecalho .paragrafo 400 false, false), (.texto, false)]) := by decide +kernel
private def par_dup_3d7e842ddef1768e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 295, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p1 : BrLaw.Evidencia.escanearParte par_dup_3d7e842ddef1768e_s0 par_dup_3d7e842ddef1768e_c1 = some (par_dup_3d7e842ddef1768e_s1, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def par_dup_3d7e842ddef1768e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 388, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p2 : BrLaw.Evidencia.escanearParte par_dup_3d7e842ddef1768e_s1 par_dup_3d7e842ddef1768e_c2 = some (par_dup_3d7e842ddef1768e_s2, [(.texto, false)]) := by decide +kernel
private def par_dup_3d7e842ddef1768e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 565, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p3 : BrLaw.Evidencia.escanearParte par_dup_3d7e842ddef1768e_s2 par_dup_3d7e842ddef1768e_c3 = some (par_dup_3d7e842ddef1768e_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_dup_3d7e842ddef1768e_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 713, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p4 : BrLaw.Evidencia.escanearParte par_dup_3d7e842ddef1768e_s3 par_dup_3d7e842ddef1768e_c4 = some (par_dup_3d7e842ddef1768e_s4, [(.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def par_dup_3d7e842ddef1768e_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 854, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p5 : BrLaw.Evidencia.escanearParte par_dup_3d7e842ddef1768e_s4 par_dup_3d7e842ddef1768e_c5 = some (par_dup_3d7e842ddef1768e_s5, [(.cabecalho .alinea 200 false, false), (.cabecalho .alinea 300 false, false)]) := by decide +kernel
private def par_dup_3d7e842ddef1768e_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 974, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p6 : BrLaw.Evidencia.escanearParte par_dup_3d7e842ddef1768e_s5 par_dup_3d7e842ddef1768e_c6 = some (par_dup_3d7e842ddef1768e_s6, [(.cabecalho .alinea 400 false, false), (.cabecalho .alinea 500 false, false)]) := by decide +kernel
private def par_dup_3d7e842ddef1768e_f7 : List Char := [Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 103, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 80, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 186, Char.ofNat 52, Char.ofNat 32, Char.ofNat 167]
private def par_dup_3d7e842ddef1768e_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_dup_3d7e842ddef1768e_f7 :: par_dup_3d7e842ddef1768e_s6.curFragsRev, charCount := 1061, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem par_dup_3d7e842ddef1768e_p7 : BrLaw.Evidencia.escanearParte par_dup_3d7e842ddef1768e_s6 par_dup_3d7e842ddef1768e_c7 = some (par_dup_3d7e842ddef1768e_s7, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_dup_3d7e842ddef1768e_s6) (p := par_dup_3d7e842ddef1768e_c7) (frag := par_dup_3d7e842ddef1768e_f7) (n := 87) (by decide +kernel) rfl (by decide)
private theorem par_dup_3d7e842ddef1768e_fim : BrLaw.Evidencia.finalizarScan par_dup_3d7e842ddef1768e_s7 = some (.cabecalho .paragrafo 400 false, false) := by decide +kernel
theorem par_dup_3d7e842ddef1768e : BrLaw.Evidencia.DuplicadoExtraidoConfere par_dup_3d7e842ddef1768e_evidencia .paragrafo [400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_3d7e842ddef1768e_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_dup_3d7e842ddef1768e_s7)))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_dup_3d7e842ddef1768e_fim (by decide +kernel)

end BrLaw.Achados.Nsr
