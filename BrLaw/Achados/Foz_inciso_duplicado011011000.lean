import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 3882/2011 | verificada_no_kernel | Inciso duplicado em Art. 4: I
private def inc_dup_f78b9d4652e2ea39_c0 : String := "I - O montante equivalente à parcela dos depósitos judiciais mantida na instituição\nfinanceira nos termos do $ 3º, do art. 1º, da Lei Federal nº 10.819, de 16 de dezembro de 2003,\n"
private def inc_dup_f78b9d4652e2ea39_c1 : String := "acrescida da remuneração que lhe foi originalmente atribuída: A M vo\n\nPO\n\nN\n\nN\n\n[CÓPIA\nLflitura do Manicípio de Soy do Touaçu\n\nas ESTADO DO PARANÁ\nsá —————\n"
private def inc_dup_f78b9d4652e2ea39_c2 : String := ". Lei nº 3.882 — fl. 02\n\nII - A diferença entre a soma dos cinquenta maiores depósitos efetuados nos termos do art.\n"
private def inc_dup_f78b9d4652e2ea39_c3 : String := "1º, da Lei Federal nº 10.819, de 16 de dezembro de 2003, e a soma das parcelas desses depósitos,\n"
private def inc_dup_f78b9d4652e2ea39_c4 : String := "mantidas na instituição financeira na forma do $ 3º, do mesmo art. 1º, da referida Lei Federal,\nambos acrescidos da remuneração que lhes foi originalmente atribuída.\n\n"
private def inc_dup_f78b9d4652e2ea39_c5 : String := "$ 1º O Fundo de Reserva dos Depósitos Judiciais será recomposto pelo Município em até\n48 (quarenta e oito) horas após comunicação da Instituição Financeira:\n\n"
private def inc_dup_f78b9d4652e2ea39_c6 : String := "I - sempre que seu saldo estiver abaixo dos limites estabelecidos no caput deste artigo;"
def inc_dup_f78b9d4652e2ea39_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2011-09-16;3882", sourceId := 3427, snapshot := "txt/3427.txt", sha256 := "27b502c6b03bb53442e6e84dfd52763142dec1318e24625d431a6aa00f2abc4a", trechoExato := "", inicio := 2444, fim := 3406, linhaInicio := 54, linhaFim := 79, ponteiroJson := "", trechoPartes := [inc_dup_f78b9d4652e2ea39_c0, inc_dup_f78b9d4652e2ea39_c1, inc_dup_f78b9d4652e2ea39_c2, inc_dup_f78b9d4652e2ea39_c3, inc_dup_f78b9d4652e2ea39_c4, inc_dup_f78b9d4652e2ea39_c5, inc_dup_f78b9d4652e2ea39_c6] }
private def inc_dup_f78b9d4652e2ea39_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 180, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_f78b9d4652e2ea39_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f78b9d4652e2ea39_c0 = some (inc_dup_f78b9d4652e2ea39_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f78b9d4652e2ea39_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 336, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f78b9d4652e2ea39_p1 : BrLaw.Evidencia.escanearParte inc_dup_f78b9d4652e2ea39_s0 inc_dup_f78b9d4652e2ea39_c1 = some (inc_dup_f78b9d4652e2ea39_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f78b9d4652e2ea39_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 452, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f78b9d4652e2ea39_p2 : BrLaw.Evidencia.escanearParte inc_dup_f78b9d4652e2ea39_s1 inc_dup_f78b9d4652e2ea39_c2 = some (inc_dup_f78b9d4652e2ea39_s2, [(.texto, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_f78b9d4652e2ea39_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 549, lineCount := 19, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_f78b9d4652e2ea39_p3 : BrLaw.Evidencia.escanearParte inc_dup_f78b9d4652e2ea39_s2 inc_dup_f78b9d4652e2ea39_c3 = some (inc_dup_f78b9d4652e2ea39_s3, [(.texto, false)]) := by decide +kernel
private def inc_dup_f78b9d4652e2ea39_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 716, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f78b9d4652e2ea39_p4 : BrLaw.Evidencia.escanearParte inc_dup_f78b9d4652e2ea39_s3 inc_dup_f78b9d4652e2ea39_c4 = some (inc_dup_f78b9d4652e2ea39_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f78b9d4652e2ea39_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 874, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f78b9d4652e2ea39_p5 : BrLaw.Evidencia.escanearParte inc_dup_f78b9d4652e2ea39_s4 inc_dup_f78b9d4652e2ea39_c5 = some (inc_dup_f78b9d4652e2ea39_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f78b9d4652e2ea39_f6 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 116, Char.ofNat 117, Char.ofNat 112, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 105, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 120, Char.ofNat 105, Char.ofNat 97, Char.ofNat 98, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 108, Char.ofNat 97, Char.ofNat 115, Char.ofNat 32, Char.ofNat 117, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_f78b9d4652e2ea39_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_f78b9d4652e2ea39_f6 :: inc_dup_f78b9d4652e2ea39_s5.curFragsRev, charCount := 962, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f78b9d4652e2ea39_p6 : BrLaw.Evidencia.escanearParte inc_dup_f78b9d4652e2ea39_s5 inc_dup_f78b9d4652e2ea39_c6 = some (inc_dup_f78b9d4652e2ea39_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_f78b9d4652e2ea39_s5) (p := inc_dup_f78b9d4652e2ea39_c6) (frag := inc_dup_f78b9d4652e2ea39_f6) (n := 88) (by decide +kernel) rfl (by decide)
private theorem inc_dup_f78b9d4652e2ea39_fim : BrLaw.Evidencia.finalizarScan inc_dup_f78b9d4652e2ea39_s6 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_f78b9d4652e2ea39 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f78b9d4652e2ea39_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f78b9d4652e2ea39_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f78b9d4652e2ea39_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f78b9d4652e2ea39_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f78b9d4652e2ea39_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f78b9d4652e2ea39_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f78b9d4652e2ea39_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f78b9d4652e2ea39_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f78b9d4652e2ea39_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f78b9d4652e2ea39_fim (by decide +kernel)

end BrLaw.Achados.Foz
