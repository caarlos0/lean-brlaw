import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3486/2025 | verificada_no_kernel | Inciso duplicado em Art. 2, § 3º: X
private def inc_dup_e67d4d2dc2f6e652_c0 : String := "X - Apoiar a Inspeção Ante-Mortem: Auxiliar na identifícação de anomalias nos\n      animais vivos, sob supervisão do médico veterinário.\n"
private def inc_dup_e67d4d2dc2f6e652_c1 : String := "      XI       Colaborar na verificação da documentação sanitária, preenchendo\n      documentação necessária, sob supervisão do médico veterinário responsável;\n"
private def inc_dup_e67d4d2dc2f6e652_c2 : String := "      XII - Apoiar a Inspeção Post-Mortem: Auxiliar na identifícação de alterações e\n      tesões em carcaças e vísceras;\n"
private def inc_dup_e67d4d2dc2f6e652_c3 : String := "      XIII - Realizar cortes complementares em iinfonodos, órgãos e tecidos, conforme\n      instruções do médico veterinário responsável;\n"
private def inc_dup_e67d4d2dc2f6e652_c4 : String := "      XIV - Preencher as planilhas destinadas para controle interno do SIM/POA e na\n      organização de certificados sanitários, fichas de inspeção e laudos laboratoriais.\n"
private def inc_dup_e67d4d2dc2f6e652_c5 : String := "      XV - Auxiliar na emissão de relatórios parciais para o serviço de inspeção.\n      XVI - Atuar conforme as diretrizes do Serviço de Inspeção Municipal (SIM); Seguir\n"
private def inc_dup_e67d4d2dc2f6e652_c6 : String := "      normas específicas como o RIISPOA (Regulamento da Inspeção Industriai e\n      Sanitária            de         Produtos          de          Origem          Animai)\n"
private def inc_dup_e67d4d2dc2f6e652_c7 : String := "      X - desempenhar outras atividades correlatas ou que lhe forem atribuídas, visando"
def inc_dup_e67d4d2dc2f6e652_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-05-20;3486", sourceId := 745, snapshot := "txt/745.txt", sha256 := "4a4c20a2afb7fe9878ad44776bf9edd135f8e1b5a31ce759a4fabd6e15f72d27", trechoExato := "", inicio := 5334, fim := 6491, linhaInicio := 74, linhaFim := 88, ponteiroJson := "", trechoPartes := [inc_dup_e67d4d2dc2f6e652_c0, inc_dup_e67d4d2dc2f6e652_c1, inc_dup_e67d4d2dc2f6e652_c2, inc_dup_e67d4d2dc2f6e652_c3, inc_dup_e67d4d2dc2f6e652_c4, inc_dup_e67d4d2dc2f6e652_c5, inc_dup_e67d4d2dc2f6e652_c6, inc_dup_e67d4d2dc2f6e652_c7] }
private def inc_dup_e67d4d2dc2f6e652_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 137, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_e67d4d2dc2f6e652_c0 = some (inc_dup_e67d4d2dc2f6e652_s0, [(.cabecalho .inciso 1000 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e67d4d2dc2f6e652_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 297, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p1 : BrLaw.Evidencia.escanearParte inc_dup_e67d4d2dc2f6e652_s0 inc_dup_e67d4d2dc2f6e652_c1 = some (inc_dup_e67d4d2dc2f6e652_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e67d4d2dc2f6e652_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 419, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p2 : BrLaw.Evidencia.escanearParte inc_dup_e67d4d2dc2f6e652_s1 inc_dup_e67d4d2dc2f6e652_c2 = some (inc_dup_e67d4d2dc2f6e652_s2, [(.cabecalho .inciso 1200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e67d4d2dc2f6e652_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 557, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p3 : BrLaw.Evidencia.escanearParte inc_dup_e67d4d2dc2f6e652_s2 inc_dup_e67d4d2dc2f6e652_c3 = some (inc_dup_e67d4d2dc2f6e652_s3, [(.cabecalho .inciso 1300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e67d4d2dc2f6e652_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 730, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p4 : BrLaw.Evidencia.escanearParte inc_dup_e67d4d2dc2f6e652_s3 inc_dup_e67d4d2dc2f6e652_c4 = some (inc_dup_e67d4d2dc2f6e652_s4, [(.cabecalho .inciso 1400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e67d4d2dc2f6e652_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 900, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p5 : BrLaw.Evidencia.escanearParte inc_dup_e67d4d2dc2f6e652_s4 inc_dup_e67d4d2dc2f6e652_c5 = some (inc_dup_e67d4d2dc2f6e652_s5, [(.cabecalho .inciso 1500 false, false), (.cabecalho .inciso 1600 false, false)]) := by decide +kernel
private def inc_dup_e67d4d2dc2f6e652_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1070, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p6 : BrLaw.Evidencia.escanearParte inc_dup_e67d4d2dc2f6e652_s5 inc_dup_e67d4d2dc2f6e652_c6 = some (inc_dup_e67d4d2dc2f6e652_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e67d4d2dc2f6e652_f7 : List Char := [Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 237, Char.ofNat 117, Char.ofNat 98, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 104, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def inc_dup_e67d4d2dc2f6e652_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_e67d4d2dc2f6e652_f7 :: inc_dup_e67d4d2dc2f6e652_s6.curFragsRev, charCount := 1157, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e67d4d2dc2f6e652_p7 : BrLaw.Evidencia.escanearParte inc_dup_e67d4d2dc2f6e652_s6 inc_dup_e67d4d2dc2f6e652_c7 = some (inc_dup_e67d4d2dc2f6e652_s7, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_e67d4d2dc2f6e652_s6) (p := inc_dup_e67d4d2dc2f6e652_c7) (frag := inc_dup_e67d4d2dc2f6e652_f7) (n := 87) (by decide +kernel) rfl (by decide)
private theorem inc_dup_e67d4d2dc2f6e652_fim : BrLaw.Evidencia.finalizarScan inc_dup_e67d4d2dc2f6e652_s7 = some (.cabecalho .inciso 1000 false, false) := by decide +kernel
theorem inc_dup_e67d4d2dc2f6e652 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e67d4d2dc2f6e652_evidencia .inciso [1000] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e67d4d2dc2f6e652_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_e67d4d2dc2f6e652_s7)))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_e67d4d2dc2f6e652_fim (by decide +kernel)

end BrLaw.Achados.Ero
