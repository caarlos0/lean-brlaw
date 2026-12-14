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

-- LC 20/2016 | verificada_no_kernel | Inciso duplicado em Art. 5: XVI
private def inc_dup_3290ef653bba2591_c0 : String := "XVI — isonomia de condições para os agentes públicos e privados na\npromoção de empreendimentos e atividades relativos ao processo de urbanização,\natendido o interesse social;\n\n"
private def inc_dup_3290ef653bba2591_c1 : String := "XVI — promoção do exercício da cidadania através da implantação de"
def inc_dup_3290ef653bba2591_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 6181, fim := 6423, linhaInicio := 142, linhaFim := 146, ponteiroJson := "", trechoPartes := [inc_dup_3290ef653bba2591_c0, inc_dup_3290ef653bba2591_c1] }
private def inc_dup_3290ef653bba2591_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 176, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_3290ef653bba2591_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_3290ef653bba2591_c0 = some (inc_dup_3290ef653bba2591_s0, [(.cabecalho .inciso 1600 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_3290ef653bba2591_f1 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 233, Char.ofNat 118, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 237, Char.ofNat 99, Char.ofNat 114, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 88]
private def inc_dup_3290ef653bba2591_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_3290ef653bba2591_f1 :: inc_dup_3290ef653bba2591_s0.curFragsRev, charCount := 242, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_3290ef653bba2591_p1 : BrLaw.Evidencia.escanearParte inc_dup_3290ef653bba2591_s0 inc_dup_3290ef653bba2591_c1 = some (inc_dup_3290ef653bba2591_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_3290ef653bba2591_s0) (p := inc_dup_3290ef653bba2591_c1) (frag := inc_dup_3290ef653bba2591_f1) (n := 66) (by decide +kernel) rfl (by decide)
private theorem inc_dup_3290ef653bba2591_fim : BrLaw.Evidencia.finalizarScan inc_dup_3290ef653bba2591_s1 = some (.cabecalho .inciso 1600 false, false) := by decide +kernel
theorem inc_dup_3290ef653bba2591 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_3290ef653bba2591_evidencia .inciso [1600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_3290ef653bba2591_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_3290ef653bba2591_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_3290ef653bba2591_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_3290ef653bba2591_fim (by decide +kernel)

-- LO 64/2017 | nao_verificada | Inciso duplicado em Art. 3: I
def inc_dup_43499f4643aa3d3a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-08-01;64", sourceId := 1089, snapshot := "txt/1089.txt", sha256 := "b2015cd28e1938d51b9b0f4a4a46f93f41516a85685c0676f3941a7e926b89d8", trechoExato := "I — cancelamentos parciais das seguintes naturezas de despesa e fontes de", inicio := 15678, fim := 15751, linhaInicio := 203, linhaFim := 203, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-08-01;64", sourceId := 1089, snapshot := "txt/1089.txt", sha256 := "b2015cd28e1938d51b9b0f4a4a46f93f41516a85685c0676f3941a7e926b89d8", trechoExato := "I — transferências de recursos provenientes das seguintes fontes:", inicio := 34408, fim := 34473, linhaInicio := 420, linhaFim := 420, ponteiroJson := "" }]
theorem inc_dup_43499f4643aa3d3a : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_43499f4643aa3d3a_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

-- LO 2525/2022 | nao_verificada | Inciso duplicado em Art. 3: I
def inc_dup_cf5897800613ae6b_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-12-07;2525", sourceId := 2371, snapshot := "txt/2371.txt", sha256 := "3cb65e2fad8af01dacec96de50a1fb7ba2742d3d86a4a3ae3661e172d87eefef", trechoExato := "I- os cancelamentos parciais das seguintes naturezas de despesa e", inicio := 4171, fim := 4236, linhaInicio := 70, linhaFim := 70, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-12-07;2525", sourceId := 2371, snapshot := "txt/2371.txt", sha256 := "3cb65e2fad8af01dacec96de50a1fb7ba2742d3d86a4a3ae3661e172d87eefef", trechoExato := "I - recurso proveniente de superávit financeiro de exercícios anteriores", inicio := 7187, fim := 7259, linhaInicio := 102, linhaFim := 102, ponteiroJson := "" }]
theorem inc_dup_cf5897800613ae6b : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_cf5897800613ae6b_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

-- LO 35/2018 | nao_verificada | Inciso duplicado em Art. 2: I
def inc_dup_e76222b635edf476_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-06-06;35", sourceId := 1294, snapshot := "txt/1294.txt", sha256 := "9cbc5373dbdef83672b836691b7a7e4dc84a2b35de19278f5dc8c74913bcb25c", trechoExato := "I - crédito adicional suplementar no valor de R$ 4.791.168,34 (quatro", inicio := 708, fim := 777, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-06-06;35", sourceId := 1294, snapshot := "txt/1294.txt", sha256 := "9cbc5373dbdef83672b836691b7a7e4dc84a2b35de19278f5dc8c74913bcb25c", trechoExato := "I - crédito adicional especial no valor de R$ 13.700,00 (treze mil", inicio := 17006, fim := 17072, linhaInicio := 229, linhaFim := 229, ponteiroJson := "" }]
theorem inc_dup_e76222b635edf476 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_e76222b635edf476_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

end BrLaw.Achados.Tol
