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

-- LC 49/2019 | verificada_no_kernel | Inciso duplicado em Art. 48: V
private def inc_dup_51460fea84fbb520_c0 : String := "V- | Não outorgar qualquer escritura de compra e venda ou compromisso\nde compra e venda dos lotes caucionados antes de concluídas as obras previstas\nnos incisos | e Il deste artigo;\n\n"
private def inc_dup_51460fea84fbb520_c1 : String := "V- Utilizar o modelo de Contrato de Compra e Venda aprovado pela"
def inc_dup_51460fea84fbb520_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "", inicio := 48287, fim := 48534, linhaInicio := 1203, linhaFim := 1207, ponteiroJson := "", trechoPartes := [inc_dup_51460fea84fbb520_c0, inc_dup_51460fea84fbb520_c1] }
private def inc_dup_51460fea84fbb520_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_51460fea84fbb520_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_51460fea84fbb520_c0 = some (inc_dup_51460fea84fbb520_s0, [(.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_51460fea84fbb520_f1 : List Char := [Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 86, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 85, Char.ofNat 32, Char.ofNat 45, Char.ofNat 86]
private def inc_dup_51460fea84fbb520_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_51460fea84fbb520_f1 :: inc_dup_51460fea84fbb520_s0.curFragsRev, charCount := 247, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_51460fea84fbb520_p1 : BrLaw.Evidencia.escanearParte inc_dup_51460fea84fbb520_s0 inc_dup_51460fea84fbb520_c1 = some (inc_dup_51460fea84fbb520_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_51460fea84fbb520_s0) (p := inc_dup_51460fea84fbb520_c1) (frag := inc_dup_51460fea84fbb520_f1) (n := 64) (by decide +kernel) rfl (by decide)
private theorem inc_dup_51460fea84fbb520_fim : BrLaw.Evidencia.finalizarScan inc_dup_51460fea84fbb520_s1 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem inc_dup_51460fea84fbb520 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_51460fea84fbb520_evidencia .inciso [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_51460fea84fbb520_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_51460fea84fbb520_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_51460fea84fbb520_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_51460fea84fbb520_fim (by decide +kernel)

-- LO 367/2003 | nao_verificada | Inciso duplicado em Art. 204: I
def inc_dup_7acaea4a00e4cc43_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2003-12-14;367", sourceId := 518092564763, snapshot := "txt/518092564763.txt", sha256 := "11306d73738ff608c6cd071b4e4d54ab2850af59fea6cc071189ff3bbe64cf55", trechoExato := "I - Anualmente, pelo årgåo fazendårio, eom relac;:åo as atividades", inicio := 57782, fim := 57848, linhaInicio := 1057, linhaFim := 1057, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2003-12-14;367", sourceId := 518092564763, snapshot := "txt/518092564763.txt", sha256 := "11306d73738ff608c6cd071b4e4d54ab2850af59fea6cc071189ff3bbe64cf55", trechoExato := "I   -    em        nome    da    sociedade,    quando       esta   estiver     legalmente", inicio := 58864, fim := 58953, linhaInicio := 1078, linhaFim := 1078, ponteiroJson := "" }]
theorem inc_dup_7acaea4a00e4cc43 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_7acaea4a00e4cc43_evidencias (BrLaw.todosDuplicados [100, 200, 100] [100] = true) := by decide +kernel

end BrLaw.Achados.Mer
