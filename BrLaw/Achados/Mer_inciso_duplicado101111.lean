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

-- LC 47/2019 | verificada_no_kernel | Inciso duplicado em Art. 73: VI
private def inc_dup_2317b556b5b67bf6_c0 : String := "VI - limitar áreas para exercício de atividades nas vias públicas e\nregulamentação própria considerando os seguintes itens:\n"
private def inc_dup_2317b556b5b67bf6_c1 : String := "      a) limitar o número de permissionários nos espaços públicos;\n      b) definir critérios para instalação de mesas e cadeiras nas calçadas e nos\nespaços públicos;\n"
private def inc_dup_2317b556b5b67bf6_c2 : String := "      c) adequar as calçadas às normas de acessibilidade, especialmente a NBR\n9050/2015 da ABNT;\n       VI -  ampliar a arborização nas vias de forma que seja seguido e implantado"
def inc_dup_2317b556b5b67bf6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "f372f2ea63cab5f24359901e2481f8c4574b58fe9eab1f234cfe10232972d963", trechoExato := "", inicio := 51208, fim := 51678, linhaInicio := 1019, linhaFim := 1026, ponteiroJson := "", trechoPartes := [inc_dup_2317b556b5b67bf6_c0, inc_dup_2317b556b5b67bf6_c1, inc_dup_2317b556b5b67bf6_c2] }
private def inc_dup_2317b556b5b67bf6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 124, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2317b556b5b67bf6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_2317b556b5b67bf6_c0 = some (inc_dup_2317b556b5b67bf6_s0, [(.cabecalho .inciso 600 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2317b556b5b67bf6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 291, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2317b556b5b67bf6_p1 : BrLaw.Evidencia.escanearParte inc_dup_2317b556b5b67bf6_s0 inc_dup_2317b556b5b67bf6_c1 = some (inc_dup_2317b556b5b67bf6_s1, [(.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2317b556b5b67bf6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 106, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 97, Char.ofNat 32, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 470, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2317b556b5b67bf6_p2 : BrLaw.Evidencia.escanearParte inc_dup_2317b556b5b67bf6_s1 inc_dup_2317b556b5b67bf6_c2 = some (inc_dup_2317b556b5b67bf6_s2, [(.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_2317b556b5b67bf6_fim : BrLaw.Evidencia.finalizarScan inc_dup_2317b556b5b67bf6_s2 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_2317b556b5b67bf6 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2317b556b5b67bf6_evidencia .inciso [600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2317b556b5b67bf6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2317b556b5b67bf6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2317b556b5b67bf6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_2317b556b5b67bf6_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_2317b556b5b67bf6_fim (by decide +kernel)

-- LC 52/2019 | verificada_no_kernel | Inciso duplicado em Art. 29: X
def inc_dup_f47952877e274749_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;52", sourceId := 534137720587, snapshot := "txt/534137720587.txt", sha256 := "2774098fe0981fd91e6715a303ad111456904836eeaa3a3027a4ee26b92388da", trechoExato := "X- elevação das fachadas voltadas para as vias públicas na mesma\nescala da planta baixa;\n\nX- | o órgão municipal responsável pela concessão das autorizações de", inicio := 15346, fim := 15505, linhaInicio := 391, linhaFim := 394, ponteiroJson := "" }
theorem inc_dup_f47952877e274749 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f47952877e274749_evidencia .inciso [1000] := by decide +kernel

-- LC 50/2019 | verificada_no_kernel | Inciso duplicado em Art. 32: V
def inc_dup_f5392a00b870e9e0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;50", sourceId := 647198485247, snapshot := "txt/647198485247.txt", sha256 := "9a3a33e664ad90379128af08926e6aa85979f8f03c6c2046772e16b9c9508262", trechoExato := "V- poluição hídrica;\n\nV- geração de resíduos sólidos;", inicio := 31460, fim := 31513, linhaInicio := 913, linhaFim := 915, ponteiroJson := "" }
theorem inc_dup_f5392a00b870e9e0 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f5392a00b870e9e0_evidencia .inciso [500] := by decide +kernel

end BrLaw.Achados.Mer
