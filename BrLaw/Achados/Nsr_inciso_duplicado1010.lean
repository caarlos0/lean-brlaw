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

-- LO 1210/2008 | nao_verificada | Inciso duplicado em Art. 5: IV
def inc_dup_49151e14ba46a996_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2008-11-19;1210", sourceId := 58561960, snapshot := "txt/58561960.txt", sha256 := "ab8f07c6a0b75d73bde6f6e136ada51b8f9c735ac6f4a97c264c7b585cb81e39", trechoExato := "IV – Persistindo a irregularidade, mesmo após a imposição de multa em dobro, será", inicio := 5194, fim := 5275, linhaInicio := 84, linhaFim := 84, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2008-11-19;1210", sourceId := 58561960, snapshot := "txt/58561960.txt", sha256 := "ab8f07c6a0b75d73bde6f6e136ada51b8f9c735ac6f4a97c264c7b585cb81e39", trechoExato := "IV.", inicio := 5942, fim := 5945, linhaInicio := 93, linhaFim := 93, ponteiroJson := "" }]
theorem inc_dup_49151e14ba46a996 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_49151e14ba46a996_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 400] [400] = true) := by decide +kernel

-- LO 1101/2007 | verificada_no_kernel | Inciso duplicado em Art. 32: VII
def inc_dup_6b6355f2c3f033d2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-12-05;1101", sourceId := 200938460, snapshot := "txt/200938460.txt", sha256 := "5e13e5ceae17e2ba2b79951f71557cb9e4a1aacdecab73f1d5274fb78b799d5c", trechoExato := "VII — Data de fabricação do produto;\n\nVII— A expressão “prazo de validade” ou “consumir até”;", inicio := 16669, fim := 16762, linhaInicio := 390, linhaFim := 392, ponteiroJson := "" }
theorem inc_dup_6b6355f2c3f033d2 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_6b6355f2c3f033d2_evidencia .inciso [700] := by decide +kernel

-- LO 1411/2011 | verificada_no_kernel | Inciso duplicado em Art. 2: II
def inc_dup_b2b4538f2c56220e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2011-12-07;1411", sourceId := 249896929, snapshot := "txt/249896929.txt", sha256 := "eb225b9704005b42a37f533b0cd087edc72cb1445430f6b4bb159912497cdabc", trechoExato := "II - assistência a situações de comoção pública ou emergência;\n\nII - assistência a emergências em saúde pública e combate e prevenção a", inicio := 918, fim := 1053, linhaInicio := 29, linhaFim := 31, ponteiroJson := "" }
theorem inc_dup_b2b4538f2c56220e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b2b4538f2c56220e_evidencia .inciso [200] := by decide +kernel

-- LO 2142/2022 | nao_verificada | Inciso duplicado em Art. 1: IV, V, I
def inc_dup_d6cc008429aed56d_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-10-13;2142", sourceId := 1021622624, snapshot := "txt/1021622624.txt", sha256 := "1ed3304f2c9242267983e3d17c5f7d6ebf3f4097bc140646242de92809e717a4", trechoExato := "IV - 01 (uma) Plantadeira adubadeira, marca IMASA, modelo PHX 700", inicio := 3611, fim := 3676, linhaInicio := 62, linhaFim := 62, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-10-13;2142", sourceId := 1021622624, snapshot := "txt/1021622624.txt", sha256 := "1ed3304f2c9242267983e3d17c5f7d6ebf3f4097bc140646242de92809e717a4", trechoExato := "IV – Rogerio Walmir Hitz, pessoa física, inscrita no CPF sob nº", inicio := 3984, fim := 4047, linhaInicio := 68, linhaFim := 68, ponteiroJson := "" }]
theorem inc_dup_d6cc008429aed56d : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_d6cc008429aed56d_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 500, 400, 500, 600, 700, 800, 100, 900, 100] [400, 500, 100] = true) := by decide +kernel

end BrLaw.Achados.Nsr
