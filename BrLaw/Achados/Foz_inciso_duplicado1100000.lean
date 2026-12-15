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

-- LC 170/2011 | verificada_no_kernel | Inciso duplicado em Art. 10: I
private def inc_dup_ba82ca22074ef2e1_c0 : String := "I - para fins residenciais e comerciais, atendendo à Lei Complementar de Zoneamento e\nUso do Solo Urbano, edificação de habitação de interesse social, denominadas de Loteamentos\n"
private def inc_dup_ba82ca22074ef2e1_c1 : String := "Populares;\n\nXI - a Loteamentos em condomínio horizontal fechado;\n\nHI - para fins de habitação popular e de habitação de interesse social;\n\nIV - para fins industriais; e A) A,\n\nfl lj Í\n"
private def inc_dup_ba82ca22074ef2e1_c2 : String := "V - para outros fins.\n\nLsféstuva do Município do Soy do Squaçu\n\nESTADO DO PARANÁ\n\n——— . — —\n\n8 2º Quanto à localização:\n\n"
private def inc_dup_ba82ca22074ef2e1_c3 : String := "I - na Macrozona de Urbanização Consolidada não haverá exigências adicionais, salvo"
def inc_dup_ba82ca22074ef2e1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2011-06-01;170", sourceId := 3698, snapshot := "txt/3698.txt", sha256 := "d78f2dee8cbe21772c48779d55b8dcdd2380401f54166bccdb93dce501aef58b", trechoExato := "", inicio := 14154, fim := 14720, linhaInicio := 322, linhaFim := 343, ponteiroJson := "", trechoPartes := [inc_dup_ba82ca22074ef2e1_c0, inc_dup_ba82ca22074ef2e1_c1, inc_dup_ba82ca22074ef2e1_c2, inc_dup_ba82ca22074ef2e1_c3] }
private def inc_dup_ba82ca22074ef2e1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 178, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ba82ca22074ef2e1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_ba82ca22074ef2e1_c0 = some (inc_dup_ba82ca22074ef2e1_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ba82ca22074ef2e1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 362, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ba82ca22074ef2e1_p1 : BrLaw.Evidencia.escanearParte inc_dup_ba82ca22074ef2e1_s0 inc_dup_ba82ca22074ef2e1_c1 = some (inc_dup_ba82ca22074ef2e1_s1, [(.texto, false), (.texto, false), (.cabecalho .inciso 1100 false, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ba82ca22074ef2e1_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 483, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ba82ca22074ef2e1_p2 : BrLaw.Evidencia.escanearParte inc_dup_ba82ca22074ef2e1_s1 inc_dup_ba82ca22074ef2e1_c2 = some (inc_dup_ba82ca22074ef2e1_s2, [(.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ba82ca22074ef2e1_f3 : List Char := [Char.ofNat 111, Char.ofNat 118, Char.ofNat 108, Char.ofNat 97, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 103, Char.ofNat 105, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 111, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 85, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 122, Char.ofNat 111, Char.ofNat 114, Char.ofNat 99, Char.ofNat 97, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_ba82ca22074ef2e1_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_ba82ca22074ef2e1_f3 :: inc_dup_ba82ca22074ef2e1_s2.curFragsRev, charCount := 566, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ba82ca22074ef2e1_p3 : BrLaw.Evidencia.escanearParte inc_dup_ba82ca22074ef2e1_s2 inc_dup_ba82ca22074ef2e1_c3 = some (inc_dup_ba82ca22074ef2e1_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_ba82ca22074ef2e1_s2) (p := inc_dup_ba82ca22074ef2e1_c3) (frag := inc_dup_ba82ca22074ef2e1_f3) (n := 83) (by decide +kernel) rfl (by decide)
private theorem inc_dup_ba82ca22074ef2e1_fim : BrLaw.Evidencia.finalizarScan inc_dup_ba82ca22074ef2e1_s3 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_ba82ca22074ef2e1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_ba82ca22074ef2e1_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ba82ca22074ef2e1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ba82ca22074ef2e1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ba82ca22074ef2e1_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ba82ca22074ef2e1_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_ba82ca22074ef2e1_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_ba82ca22074ef2e1_fim (by decide +kernel)

end BrLaw.Achados.Foz
