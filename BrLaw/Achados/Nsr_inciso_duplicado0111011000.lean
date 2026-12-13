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

-- LO 1667/2014 | verificada_no_kernel | Inciso duplicado em Art. 30: IV
private def inc_dup_fc848bbf0aeba234_c0 : String := "IV - produto do desenvolvimento de suas finalidades institucionais, tais\ncomo: arrecadação dos preços públicos cobrados pela cessão de bens municipais sujeitos à\n"
private def inc_dup_fc848bbf0aeba234_c1 : String := "administração da Secretaria Municipal de Educação e Cultura; resultado da venda de\ningressos de espetáculos ou de outros eventos artísticos e promoções, produtos e serviços\n"
private def inc_dup_fc848bbf0aeba234_c2 : String := "de caráter cultural;\n               IV - doações e legados nos termos da legislação vigente;"
def inc_dup_fc848bbf0aeba234_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-08-27;1667", sourceId := 1863370741, snapshot := "txt/1863370741.txt", sha256 := "f6cefec35c162af37dbd5fcbc65f99d7dd7c50e80904983784d51bd899261215", trechoExato := "", inicio := 29060, fim := 29487, linhaInicio := 477, linhaFim := 482, ponteiroJson := "", trechoPartes := [inc_dup_fc848bbf0aeba234_c0, inc_dup_fc848bbf0aeba234_c1, inc_dup_fc848bbf0aeba234_c2] }
private def inc_dup_fc848bbf0aeba234_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_fc848bbf0aeba234_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_fc848bbf0aeba234_c0 = some (inc_dup_fc848bbf0aeba234_s0, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_fc848bbf0aeba234_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 335, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_fc848bbf0aeba234_p1 : BrLaw.Evidencia.escanearParte inc_dup_fc848bbf0aeba234_s0 inc_dup_fc848bbf0aeba234_c1 = some (inc_dup_fc848bbf0aeba234_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_fc848bbf0aeba234_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 115, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 427, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_fc848bbf0aeba234_p2 : BrLaw.Evidencia.escanearParte inc_dup_fc848bbf0aeba234_s1 inc_dup_fc848bbf0aeba234_c2 = some (inc_dup_fc848bbf0aeba234_s2, [(.texto, false)]) := by decide +kernel
private theorem inc_dup_fc848bbf0aeba234_fim : BrLaw.Evidencia.finalizarScan inc_dup_fc848bbf0aeba234_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_fc848bbf0aeba234 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_fc848bbf0aeba234_evidencia .inciso [400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fc848bbf0aeba234_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fc848bbf0aeba234_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fc848bbf0aeba234_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_fc848bbf0aeba234_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_fc848bbf0aeba234_fim (by decide +kernel)

end BrLaw.Achados.Nsr
