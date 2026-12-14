import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LC 7/2025 | nao_verificada | Inciso duplicado em Art. 5: II, V, VII, VIII
def inc_dup_1054872c20cf0313_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-12-18;7", sourceId := 2082, snapshot := "txt/2082.txt", sha256 := "b6ca55a5abf779c7434b4f0ff7248ecb9640e46df8fe2effee833777e183ec1a", trechoExato := "II. acostamento: parte da via diferenciada da pista de rolamento destinada à parada ou", inicio := 3321, fim := 3407, linhaInicio := 78, linhaFim := 78, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-12-18;7", sourceId := 2082, snapshot := "txt/2082.txt", sha256 := "b6ca55a5abf779c7434b4f0ff7248ecb9640e46df8fe2effee833777e183ec1a", trechoExato := "II. alinhamento predial: a linha divisória entre o terreno e o espaço público;", inicio := 3552, fim := 3630, linhaInicio := 82, linhaFim := 82, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-12-18;7", sourceId := 2082, snapshot := "txt/2082.txt", sha256 := "b6ca55a5abf779c7434b4f0ff7248ecb9640e46df8fe2effee833777e183ec1a", trechoExato := "II. fixar as condições necessárias para que as vias de circulação possam", inicio := 7281, fim := 7353, linhaInicio := 172, linhaFim := 172, ponteiroJson := "" }]
theorem inc_dup_1054872c20cf0313 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_1054872c20cf0313_evidencias (BrLaw.todosDuplicados [100, 200, 200, 500, 700, 800, 1000, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500, 200, 400, 500, 600, 700, 800, 900] [200, 500, 700, 800] = true) := by decide +kernel

-- LO 1974/2015 | verificada_no_kernel | Inciso duplicado em Art. 1: II
def inc_dup_b27b1d8d7865789b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-12-22;1974", sourceId := 222, snapshot := "txt/222.txt", sha256 := "019db5446506c2330facefecf1ea007828c1eec74b49dcd6ff0e59a3c67f9d60", trechoExato := "II — Michele Aparecida Franzoni, portadora de CPF nº\n104.612.399-81, CIRG nº 10.779.681-9 SESP/PR;\n\nII — Valdinei Ferreira de Lima, portador de CPF º", inicio := 764, fim := 913, linhaInicio := 25, linhaFim := 28, ponteiroJson := "" }
theorem inc_dup_b27b1d8d7865789b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b27b1d8d7865789b_evidencia .inciso [200] := by decide +kernel

-- LO 1559/2008 | verificada_no_kernel | Inciso duplicado em Art. 2: I
private def inc_dup_bcf004412a66e6e6_c0 : String := "I - 21.14.01 01.00 OPERAÇÕES DE CRÉDITO INTERNAS PARA PROGRAMAS DE\nEDUCAÇÃO. (Aquisição de Micro ônibus). R$ 221.780,00; j :\n\n"
private def inc_dup_bcf004412a66e6e6_c1 : String := "I - 21.14.05 02.00 OPERAÇÕES DE CRÉDITO INTERNAS PARA PROGRAMAS DE"
def inc_dup_bcf004412a66e6e6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-03-18;1559", sourceId := 2483, snapshot := "txt/2483.txt", sha256 := "6d8b605bec15e395ab34a36d9db3bc018911ed84ce119c6115130e53820ae9f2", trechoExato := "", inicio := 2349, fim := 2541, linhaInicio := 50, linhaFim := 53, ponteiroJson := "", trechoPartes := [inc_dup_bcf004412a66e6e6_c0, inc_dup_bcf004412a66e6e6_c1] }
private def inc_dup_bcf004412a66e6e6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 126, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_bcf004412a66e6e6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_bcf004412a66e6e6_c0 = some (inc_dup_bcf004412a66e6e6_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_bcf004412a66e6e6_f1 : List Char := [Char.ofNat 69, Char.ofNat 68, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 77, Char.ofNat 65, Char.ofNat 82, Char.ofNat 71, Char.ofNat 79, Char.ofNat 82, Char.ofNat 80, Char.ofNat 32, Char.ofNat 65, Char.ofNat 82, Char.ofNat 65, Char.ofNat 80, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 78, Char.ofNat 82, Char.ofNat 69, Char.ofNat 84, Char.ofNat 78, Char.ofNat 73, Char.ofNat 32, Char.ofNat 79, Char.ofNat 84, Char.ofNat 73, Char.ofNat 68, Char.ofNat 201, Char.ofNat 82, Char.ofNat 67, Char.ofNat 32, Char.ofNat 69, Char.ofNat 68, Char.ofNat 32, Char.ofNat 83, Char.ofNat 69, Char.ofNat 213, Char.ofNat 199, Char.ofNat 65, Char.ofNat 82, Char.ofNat 69, Char.ofNat 80, Char.ofNat 79, Char.ofNat 32, Char.ofNat 48, Char.ofNat 48, Char.ofNat 46, Char.ofNat 50, Char.ofNat 48, Char.ofNat 32, Char.ofNat 53, Char.ofNat 48, Char.ofNat 46, Char.ofNat 52, Char.ofNat 49, Char.ofNat 46, Char.ofNat 49, Char.ofNat 50, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_bcf004412a66e6e6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_bcf004412a66e6e6_f1 :: inc_dup_bcf004412a66e6e6_s0.curFragsRev, charCount := 192, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_bcf004412a66e6e6_p1 : BrLaw.Evidencia.escanearParte inc_dup_bcf004412a66e6e6_s0 inc_dup_bcf004412a66e6e6_c1 = some (inc_dup_bcf004412a66e6e6_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_bcf004412a66e6e6_s0) (p := inc_dup_bcf004412a66e6e6_c1) (frag := inc_dup_bcf004412a66e6e6_f1) (n := 66) (by decide +kernel) rfl (by decide)
private theorem inc_dup_bcf004412a66e6e6_fim : BrLaw.Evidencia.finalizarScan inc_dup_bcf004412a66e6e6_s1 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_bcf004412a66e6e6 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_bcf004412a66e6e6_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_bcf004412a66e6e6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_bcf004412a66e6e6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_bcf004412a66e6e6_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_bcf004412a66e6e6_fim (by decide +kernel)

-- LO 2101/2019 | verificada_no_kernel | Inciso duplicado em Art. 1: II
def inc_dup_c5d208e7b01990c9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-07-04;2101", sourceId := 353, snapshot := "txt/353.txt", sha256 := "533d7b07eaddbf1511f32528b753be8021a1eb2e027f72644047e50f6be90d2e", trechoExato := "II - as Prioridades da Administração Municipal;\n\nII - a Estrutura dos Orçamentos;", inicio := 757, fim := 838, linhaInicio := 25, linhaFim := 27, ponteiroJson := "" }
theorem inc_dup_c5d208e7b01990c9 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c5d208e7b01990c9_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Gua
