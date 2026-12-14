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

-- LC 20/2016 | verificada_no_kernel | Inciso duplicado em Art. 55: I
private def inc_dup_2dd953bf4865e2c5_c0 : String := "I— imóveis integrantes das áreas de proteção ambiental;\n\nII — áreas de parques de conservação, de lazer e lineares, de bosques de lazer\n"
private def inc_dup_2dd953bf4865e2c5_c1 : String := "e de conservação, de reservas biológicas e as unidades de conservação específicas;\n\nNI — imóveis com bosques nativos relevantes, onde o índice de cobertura\n"
private def inc_dup_2dd953bf4865e2c5_c2 : String := "florestal seja igual ou superior a 50% (cinquenta por cento) da área do imóvel;\n\nIV — imóveis com áreas de preservação permanente, conforme o\n"
private def inc_dup_2dd953bf4865e2c5_c3 : String := "estabelecido no Código Florestal Brasileiro, onde o índice de comprometimento dessas\náreas seja igual ou superior a 50% (cinquenta por cento) da área do imóvel.\n\n"
private def inc_dup_2dd953bf4865e2c5_c4 : String := "8 1º — Considera-se não-edificado o lote ou gleba onde o coeficiente de\naproveitamento é igual a zero.\n\n8 2º — Considera-se subutilizado o lote ou gleba edificados, nas seguintes\n"
private def inc_dup_2dd953bf4865e2c5_c5 : String := "condições:\n\nI — situados em eixos estruturais e de adensamento, áreas com"
def inc_dup_2dd953bf4865e2c5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 49289, fim := 50137, linhaInicio := 1294, linhaFim := 1312, ponteiroJson := "", trechoPartes := [inc_dup_2dd953bf4865e2c5_c0, inc_dup_2dd953bf4865e2c5_c1, inc_dup_2dd953bf4865e2c5_c2, inc_dup_2dd953bf4865e2c5_c3, inc_dup_2dd953bf4865e2c5_c4, inc_dup_2dd953bf4865e2c5_c5] }
private def inc_dup_2dd953bf4865e2c5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 136, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2dd953bf4865e2c5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_2dd953bf4865e2c5_c0 = some (inc_dup_2dd953bf4865e2c5_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_2dd953bf4865e2c5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 292, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2dd953bf4865e2c5_p1 : BrLaw.Evidencia.escanearParte inc_dup_2dd953bf4865e2c5_s0 inc_dup_2dd953bf4865e2c5_c1 = some (inc_dup_2dd953bf4865e2c5_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2dd953bf4865e2c5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 434, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_2dd953bf4865e2c5_p2 : BrLaw.Evidencia.escanearParte inc_dup_2dd953bf4865e2c5_s1 inc_dup_2dd953bf4865e2c5_c2 = some (inc_dup_2dd953bf4865e2c5_s2, [(.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_2dd953bf4865e2c5_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 596, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2dd953bf4865e2c5_p3 : BrLaw.Evidencia.escanearParte inc_dup_2dd953bf4865e2c5_s2 inc_dup_2dd953bf4865e2c5_c3 = some (inc_dup_2dd953bf4865e2c5_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2dd953bf4865e2c5_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 775, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2dd953bf4865e2c5_p4 : BrLaw.Evidencia.escanearParte inc_dup_2dd953bf4865e2c5_s3 inc_dup_2dd953bf4865e2c5_c4 = some (inc_dup_2dd953bf4865e2c5_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2dd953bf4865e2c5_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 120, Char.ofNat 105, Char.ofNat 101, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73]], charCount := 848, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2dd953bf4865e2c5_p5 : BrLaw.Evidencia.escanearParte inc_dup_2dd953bf4865e2c5_s4 inc_dup_2dd953bf4865e2c5_c5 = some (inc_dup_2dd953bf4865e2c5_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_2dd953bf4865e2c5_fim : BrLaw.Evidencia.finalizarScan inc_dup_2dd953bf4865e2c5_s5 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_2dd953bf4865e2c5 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2dd953bf4865e2c5_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2dd953bf4865e2c5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2dd953bf4865e2c5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2dd953bf4865e2c5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2dd953bf4865e2c5_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2dd953bf4865e2c5_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2dd953bf4865e2c5_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_2dd953bf4865e2c5_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_2dd953bf4865e2c5_fim (by decide +kernel)

-- LO 2487/2022 | nao_verificada | Inciso duplicado em Art. 2: I
def inc_dup_458133d6ff675098_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-09-06;2487", sourceId := 2328, snapshot := "txt/2328.txt", sha256 := "28893e527b8c957c6605851469033b7d6e1bf605e34b1656a1a4718e5731175e", trechoExato := "I- crédito adicional suplementar no valor de R$ 14.300.604,66 (quatorze", inicio := 688, fim := 759, linhaInicio := 20, linhaFim := 20, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-09-06;2487", sourceId := 2328, snapshot := "txt/2328.txt", sha256 := "28893e527b8c957c6605851469033b7d6e1bf605e34b1656a1a4718e5731175e", trechoExato := "I - crédito adicional especial no valor de R$ 131.108,00 (cento e trinta", inicio := 9420, fim := 9492, linhaInicio := 137, linhaFim := 137, ponteiroJson := "" }]
theorem inc_dup_458133d6ff675098 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_458133d6ff675098_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

-- LO 2646/2023 | verificada_no_kernel | Inciso duplicado em Art. 3: VII
private def inc_dup_e06766844a2e1310_c0 : String := "VII - responsabilizar-se pelo licenciamento, encargos e demais\nobrigações perante os órgãos ambientais e outros regulatórios das atividades a\n"
private def inc_dup_e06766844a2e1310_c1 : String := "serem exercidas pelo CIBiogás, assim como em relação aos produtores e\nfornecedores;\n\nVII - admitir em seu quadro de colaboradores pessoas que advenham"
def inc_dup_e06766844a2e1310_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-08-24;2646", sourceId := 2514, snapshot := "txt/2514.txt", sha256 := "40508f1ba1f0f6e42c559f823050a4eabda880f5fdc88c7e707b9ed907ce2340", trechoExato := "", inicio := 4357, fim := 4649, linhaInicio := 90, linhaFim := 95, ponteiroJson := "", trechoPartes := [inc_dup_e06766844a2e1310_c0, inc_dup_e06766844a2e1310_c1] }
private def inc_dup_e06766844a2e1310_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 142, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_e06766844a2e1310_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_e06766844a2e1310_c0 = some (inc_dup_e06766844a2e1310_s0, [(.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e06766844a2e1310_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 109, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 117, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 292, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e06766844a2e1310_p1 : BrLaw.Evidencia.escanearParte inc_dup_e06766844a2e1310_s0 inc_dup_e06766844a2e1310_c1 = some (inc_dup_e06766844a2e1310_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_e06766844a2e1310_fim : BrLaw.Evidencia.finalizarScan inc_dup_e06766844a2e1310_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_e06766844a2e1310 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e06766844a2e1310_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e06766844a2e1310_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e06766844a2e1310_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_e06766844a2e1310_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_e06766844a2e1310_fim (by decide +kernel)

end BrLaw.Achados.Tol
