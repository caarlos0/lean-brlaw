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

-- LO 2422/2022 | nao_verificada | Inciso duplicado em Art. 2: I
def inc_dup_11450a975dd10f94_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-05-03;2422", sourceId := 2255, snapshot := "txt/2255.txt", sha256 := "7fb5fa100de7ecbb3d49bc0b8bd97ae148930b94061ea69f84805e45a854356b", trechoExato := "I- crédito adicional suplementar no valor de R$ 1.204.717,67 (um milhão", inicio := 684, fim := 755, linhaInicio := 20, linhaFim := 20, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-05-03;2422", sourceId := 2255, snapshot := "txt/2255.txt", sha256 := "7fb5fa100de7ecbb3d49bc0b8bd97ae148930b94061ea69f84805e45a854356b", trechoExato := "I - crédito adicional especial no valor de R$ 180.100,00 (cento e oitenta", inicio := 2697, fim := 2770, linhaInicio := 50, linhaFim := 50, ponteiroJson := "" }]
theorem inc_dup_11450a975dd10f94 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_11450a975dd10f94_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

-- LO 2472/2022 | nao_verificada | Inciso duplicado em Art. 3: I
def inc_dup_1ae6b39891a1b873_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-08-02;2472", sourceId := 2308, snapshot := "txt/2308.txt", sha256 := "4341ee93fdab2dd603f6cd0de37f5fc0a02a983ebecbf9d8fbf2f016541889af", trechoExato := "I- os cancelamentos parciais das seguintes naturezas de despesa e", inicio := 17060, fim := 17125, linhaInicio := 258, linhaFim := 258, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-08-02;2472", sourceId := 2308, snapshot := "txt/2308.txt", sha256 := "4341ee93fdab2dd603f6cd0de37f5fc0a02a983ebecbf9d8fbf2f016541889af", trechoExato := "I - recursos de superávit de exercícios anteriores nas seguintes fontes:", inicio := 21155, fim := 21227, linhaInicio := 308, linhaFim := 308, ponteiroJson := "" }]
theorem inc_dup_1ae6b39891a1b873 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_1ae6b39891a1b873_evidencias (BrLaw.todosDuplicados [100, 100, 400] [100] = true) := by decide +kernel

-- LO 2318/2020 | verificada_no_kernel | Inciso duplicado em Art. 2, parágrafo único: II
def inc_dup_65610f7c8fe46e4a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-04-24;2318", sourceId := 1555, snapshot := "txt/1555.txt", sha256 := "b66371ffc30fe7fa7aac4df51a4c9fed6b0c43ad32a76ce78dae2ddffb28b965", trechoExato := "II — de mais 5 (cinco) de Enfermeiro T8 ESF (1, II e II);\n\nII — de mais 10 (dez) de Farmacêutico-B ioquímico (I, II e III);", inicio := 1009, fim := 1132, linhaInicio := 26, linhaFim := 28, ponteiroJson := "" }
theorem inc_dup_65610f7c8fe46e4a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_65610f7c8fe46e4a_evidencia .inciso [200] := by decide +kernel

-- LO 6/2017 | verificada_no_kernel | Inciso duplicado em Art. 3: II
private def inc_dup_75bd1c61d2a5186e_c0 : String := "II — recursos provenientes das seguintes transferências:\na) Transferência SESA Incentivo Implantação Unidade de Acolhimento —\nfonte 369, no valor de R$ 70.000,00 (setenta mil reais);\n\n"
private def inc_dup_75bd1c61d2a5186e_c1 : String := "mm b) CONVÊNIO - SESA EQUIPAMENTOS PARA HOSPITAL\nREGIONAL/COMPLEMENTAÇÃO - fonte 10105, no valor de R$ 4.516.725,18 (quatro\n"
private def inc_dup_75bd1c61d2a5186e_c2 : String := "milhões quinhentos e dezesseis mil setecentos e vinte e cinco reais e dezoito centavos).\n\nII — superávit financeiro de exercício anterior nas seguintes fontes:"
def inc_dup_75bd1c61d2a5186e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-02-14;6", sourceId := 1011, snapshot := "txt/1011.txt", sha256 := "7ad7932f602f43bb92fe8509b4edf49abb843f51af75e7c235cdc7558fd02146", trechoExato := "", inicio := 13770, fim := 14237, linhaInicio := 185, linhaFim := 193, ponteiroJson := "", trechoPartes := [inc_dup_75bd1c61d2a5186e_c0, inc_dup_75bd1c61d2a5186e_c1, inc_dup_75bd1c61d2a5186e_c2] }
private def inc_dup_75bd1c61d2a5186e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 184, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_75bd1c61d2a5186e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_75bd1c61d2a5186e_c0 = some (inc_dup_75bd1c61d2a5186e_s0, [(.cabecalho .inciso 200 false, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_75bd1c61d2a5186e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 308, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_75bd1c61d2a5186e_p1 : BrLaw.Evidencia.escanearParte inc_dup_75bd1c61d2a5186e_s0 inc_dup_75bd1c61d2a5186e_c1 = some (inc_dup_75bd1c61d2a5186e_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_75bd1c61d2a5186e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 237, Char.ofNat 99, Char.ofNat 114, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 110, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 116, Char.ofNat 105, Char.ofNat 118, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 467, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_75bd1c61d2a5186e_p2 : BrLaw.Evidencia.escanearParte inc_dup_75bd1c61d2a5186e_s1 inc_dup_75bd1c61d2a5186e_c2 = some (inc_dup_75bd1c61d2a5186e_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_75bd1c61d2a5186e_fim : BrLaw.Evidencia.finalizarScan inc_dup_75bd1c61d2a5186e_s2 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_75bd1c61d2a5186e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_75bd1c61d2a5186e_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_75bd1c61d2a5186e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_75bd1c61d2a5186e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_75bd1c61d2a5186e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_75bd1c61d2a5186e_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_75bd1c61d2a5186e_fim (by decide +kernel)

-- LO 2697/2023 | verificada_no_kernel | Inciso duplicado em Art. 6: XVII
def inc_dup_857e8ef19680d18d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-11-27;2697", sourceId := 2610, snapshot := "txt/2610.txt", sha256 := "d38d53b35f31e1e1028c62e03b8d23163dc6d6cc6fdb1a5b5d48e0fdae99a84c", trechoExato := "XVII - uniformizar a orientação jurídica da Procuradoria-Geral do\nMunicípio, quando necessário, homologando pareceres;\n\nXVII - convocar o Colegiado de Procuradores, para deliberação e", inicio := 10278, fim := 10461, linhaInicio := 259, linhaFim := 262, ponteiroJson := "" }
theorem inc_dup_857e8ef19680d18d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_857e8ef19680d18d_evidencia .inciso [1700] := by decide +kernel

-- LC 20/2016 | verificada_no_kernel | Inciso duplicado em Art. 86: I
def inc_dup_9c2599207693b629_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "I— definição da área de abrangência e do perímetro da área da intervenção;\n\nI — finalidade da operação proposta;", inicio := 67734, fim := 67846, linhaInicio := 1735, linhaFim := 1737, ponteiroJson := "" }
theorem inc_dup_9c2599207693b629 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_9c2599207693b629_evidencia .inciso [100] := by decide +kernel

-- LO 2436/2022 | nao_verificada | Inciso duplicado em Art. 2: I
def inc_dup_a7dca4b57a4661bc_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-05-24;2436", sourceId := 2269, snapshot := "txt/2269.txt", sha256 := "6d7b54ebe8720ffd2b9eac1bf323eeabe33c8680c9a1e9885f320aa842ecae78", trechoExato := "I- no orçamento da administração direta:", inicio := 911, fim := 951, linhaInicio := 25, linhaFim := 25, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-05-24;2436", sourceId := 2269, snapshot := "txt/2269.txt", sha256 := "6d7b54ebe8720ffd2b9eac1bf323eeabe33c8680c9a1e9885f320aa842ecae78", trechoExato := "I - no orçamento do Fundo Municipal de Trânsito:", inicio := 7567, fim := 7615, linhaInicio := 112, linhaFim := 112, ponteiroJson := "" }]
theorem inc_dup_a7dca4b57a4661bc : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_a7dca4b57a4661bc_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

-- LO 2594/2023 | verificada_no_kernel | Inciso duplicado em Art. 9: II, VI
private def inc_dup_e9c853ffef24476d_c0 : String := "II - 1.789, de 2 de julho de 1996;\n\nII - 1.820, de 25 de março de 1999;\n\nIV - 1.907, de 22 de setembro de 2005;\nV- 2.012, de 20 de novembro de 2009;\nVI- 2.019, de 28 de dezembro de 2009;\n"
private def inc_dup_e9c853ffef24476d_c1 : String := "VI - 2.108, de 19 de setembro de 2012;"
def inc_dup_e9c853ffef24476d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-05-22;2594", sourceId := 2453, snapshot := "txt/2453.txt", sha256 := "89e944dec68a45916cba5149c8405b4550ca7a45079cf1c24049ed0a9e649d0c", trechoExato := "", inicio := 6443, fim := 6668, linhaInicio := 140, linhaFim := 147, ponteiroJson := "", trechoPartes := [inc_dup_e9c853ffef24476d_c0, inc_dup_e9c853ffef24476d_c1] }
private def inc_dup_e9c853ffef24476d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 187, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e9c853ffef24476d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_e9c853ffef24476d_c0 = some (inc_dup_e9c853ffef24476d_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .inciso 400 false, false), (.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_e9c853ffef24476d_f1 : List Char := [Char.ofNat 59, Char.ofNat 50, Char.ofNat 49, Char.ofNat 48, Char.ofNat 50, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 98, Char.ofNat 109, Char.ofNat 101, Char.ofNat 116, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 57, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 56, Char.ofNat 48, Char.ofNat 49, Char.ofNat 46, Char.ofNat 50, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_e9c853ffef24476d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_e9c853ffef24476d_f1 :: inc_dup_e9c853ffef24476d_s0.curFragsRev, charCount := 225, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e9c853ffef24476d_p1 : BrLaw.Evidencia.escanearParte inc_dup_e9c853ffef24476d_s0 inc_dup_e9c853ffef24476d_c1 = some (inc_dup_e9c853ffef24476d_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_e9c853ffef24476d_s0) (p := inc_dup_e9c853ffef24476d_c1) (frag := inc_dup_e9c853ffef24476d_f1) (n := 38) (by decide +kernel) rfl (by decide)
private theorem inc_dup_e9c853ffef24476d_fim : BrLaw.Evidencia.finalizarScan inc_dup_e9c853ffef24476d_s1 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_e9c853ffef24476d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e9c853ffef24476d_evidencia .inciso [200, 600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e9c853ffef24476d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e9c853ffef24476d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_e9c853ffef24476d_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_e9c853ffef24476d_fim (by decide +kernel)

end BrLaw.Achados.Tol
