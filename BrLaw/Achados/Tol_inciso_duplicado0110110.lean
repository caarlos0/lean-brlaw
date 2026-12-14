import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2257/2018 | verificada_no_kernel | Inciso duplicado em Art. 4: VII
private def inc_dup_1991f1ec682c404e_c0 : String := "VII - desenvolvimento de um sistema de circulação viária e de\ntransportes que ofereça alternativas de acesso ao centro urbano tradicional,\n"
private def inc_dup_1991f1ec682c404e_c1 : String := "interligação entre os bairros e criação de áreas de estacionamento integradas ao\nsistema de transporte coletivo;\n\nVII - planejamento da mobilidade urbana orientado pelo"
def inc_dup_1991f1ec682c404e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-04-25;2257", sourceId := 1184, snapshot := "txt/1184.txt", sha256 := "03ea22cd6ffd1fb6fc5f3f48f75885e3801430d275449ce52e65d6a1fbb92410", trechoExato := "", inicio := 3026, fim := 3333, linhaInicio := 85, linhaFim := 90, ponteiroJson := "", trechoPartes := [inc_dup_1991f1ec682c404e_c0, inc_dup_1991f1ec682c404e_c1] }
private def inc_dup_1991f1ec682c404e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 139, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_1991f1ec682c404e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_1991f1ec682c404e_c0 = some (inc_dup_1991f1ec682c404e_s0, [(.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_1991f1ec682c404e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 106, Char.ofNat 101, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 307, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_1991f1ec682c404e_p1 : BrLaw.Evidencia.escanearParte inc_dup_1991f1ec682c404e_s0 inc_dup_1991f1ec682c404e_c1 = some (inc_dup_1991f1ec682c404e_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_1991f1ec682c404e_fim : BrLaw.Evidencia.finalizarScan inc_dup_1991f1ec682c404e_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_1991f1ec682c404e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1991f1ec682c404e_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1991f1ec682c404e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1991f1ec682c404e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_1991f1ec682c404e_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_1991f1ec682c404e_fim (by decide +kernel)

end BrLaw.Achados.Tol
