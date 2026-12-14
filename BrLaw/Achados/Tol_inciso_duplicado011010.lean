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

-- LO 2646/2023 | verificada_no_kernel | Inciso duplicado em Art. 3: VII
private def inc_dup_a3dbc74e7441d398_c0 : String := "VII - responsabilizar-se pelo licenciamento, encargos e demais\nobrigações perante os órgãos ambientais e outros regulatórios das atividades a\n"
private def inc_dup_a3dbc74e7441d398_c1 : String := "serem exercidas pelo CIBiogás, assim como em relação aos produtores e\nfornecedores;\n\nVII - admitir em seu quadro de colaboradores pessoas que advenham"
def inc_dup_a3dbc74e7441d398_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-08-24;2646", sourceId := 2514, snapshot := "txt/2514.txt", sha256 := "38fb15bba8bbfd4378714f141bea0d5795225f624348590bac4283914066a0a4", trechoExato := "", inicio := 4373, fim := 4665, linhaInicio := 89, linhaFim := 94, ponteiroJson := "", trechoPartes := [inc_dup_a3dbc74e7441d398_c0, inc_dup_a3dbc74e7441d398_c1] }
private def inc_dup_a3dbc74e7441d398_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 142, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_a3dbc74e7441d398_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_a3dbc74e7441d398_c0 = some (inc_dup_a3dbc74e7441d398_s0, [(.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a3dbc74e7441d398_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 109, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 117, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 292, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a3dbc74e7441d398_p1 : BrLaw.Evidencia.escanearParte inc_dup_a3dbc74e7441d398_s0 inc_dup_a3dbc74e7441d398_c1 = some (inc_dup_a3dbc74e7441d398_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_a3dbc74e7441d398_fim : BrLaw.Evidencia.finalizarScan inc_dup_a3dbc74e7441d398_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_a3dbc74e7441d398 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a3dbc74e7441d398_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a3dbc74e7441d398_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a3dbc74e7441d398_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_a3dbc74e7441d398_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_a3dbc74e7441d398_fim (by decide +kernel)

-- LO 2499/2022 | nao_verificada | Inciso duplicado em Art. 3: I
def inc_dup_c3043835da731c01_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-10-11;2499", sourceId := 2344, snapshot := "txt/2344.txt", sha256 := "6214b5b1922440bbf4f7ab1cc1972f5f9a71d3d2ff0a1c04dbb29500e31cc36c", trechoExato := "I- os cancelamentos parciais das seguintes naturezas de despesa e", inicio := 10970, fim := 11035, linhaInicio := 156, linhaFim := 156, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-10-11;2499", sourceId := 2344, snapshot := "txt/2344.txt", sha256 := "6214b5b1922440bbf4f7ab1cc1972f5f9a71d3d2ff0a1c04dbb29500e31cc36c", trechoExato := "I - recurso proveniente de superávit financeiro de exercícios anteriores", inicio := 15167, fim := 15239, linhaInicio := 215, linhaFim := 215, ponteiroJson := "" }]
theorem inc_dup_c3043835da731c01 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_c3043835da731c01_evidencias (BrLaw.todosDuplicados [100, 100, 400] [100] = true) := by decide +kernel

-- LO 76/2018 | verificada_no_kernel | Inciso duplicado em Art. 2: VII
def inc_dup_de146bcff2808854_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-08-29;76", sourceId := 1248, snapshot := "txt/1248.txt", sha256 := "fcb181c2d762e1fb171f4443e51d6908d532afaeb0b2f70a3c10542847df6ac8", trechoExato := "VII- o Anexo de Metas Fiscais;\n\nVII - o Anexo de Riscos Fiscais;", inicio := 1361, fim := 1425, linhaInicio := 37, linhaFim := 39, ponteiroJson := "" }
theorem inc_dup_de146bcff2808854 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_de146bcff2808854_evidencia .inciso [700] := by decide +kernel

end BrLaw.Achados.Tol
