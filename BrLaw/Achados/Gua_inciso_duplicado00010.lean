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

-- LC 7/2025 | verificada_no_kernel | Inciso duplicado em Art. 39: I
private def inc_dup_a5f8f3a4850ad04b_c0 : String := "I. Classe 1 — Tráfego Pesado, compreendendo:\n\na) Vias urbanas ainda não pavimentadas, que podem estar em leito natural e as\nestradas municipais;\n\nb) Rodovias;\n"
private def inc_dup_a5f8f3a4850ad04b_c1 : String := "c) Vias Arteriais e Vias Marginais.\n\nI. Classe 2 — Tráfego Médio, compreendendo:"
def inc_dup_a5f8f3a4850ad04b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-12-18;7", sourceId := 2082, snapshot := "txt/2082.txt", sha256 := "b6ca55a5abf779c7434b4f0ff7248ecb9640e46df8fe2effee833777e183ec1a", trechoExato := "", inicio := 50685, fim := 50924, linhaInicio := 1016, linhaFim := 1024, ponteiroJson := "", trechoPartes := [inc_dup_a5f8f3a4850ad04b_c0, inc_dup_a5f8f3a4850ad04b_c1] }
private def inc_dup_a5f8f3a4850ad04b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a5f8f3a4850ad04b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_a5f8f3a4850ad04b_c0 = some (inc_dup_a5f8f3a4850ad04b_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def inc_dup_a5f8f3a4850ad04b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 105, Char.ofNat 100, Char.ofNat 233, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 101, Char.ofNat 102, Char.ofNat 225, Char.ofNat 114, Char.ofNat 84, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 50, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 67, Char.ofNat 32, Char.ofNat 46, Char.ofNat 73]], charCount := 239, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a5f8f3a4850ad04b_p1 : BrLaw.Evidencia.escanearParte inc_dup_a5f8f3a4850ad04b_s0 inc_dup_a5f8f3a4850ad04b_c1 = some (inc_dup_a5f8f3a4850ad04b_s1, [(.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_a5f8f3a4850ad04b_fim : BrLaw.Evidencia.finalizarScan inc_dup_a5f8f3a4850ad04b_s1 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_a5f8f3a4850ad04b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a5f8f3a4850ad04b_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a5f8f3a4850ad04b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a5f8f3a4850ad04b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_a5f8f3a4850ad04b_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_a5f8f3a4850ad04b_fim (by decide +kernel)

end BrLaw.Achados.Gua
