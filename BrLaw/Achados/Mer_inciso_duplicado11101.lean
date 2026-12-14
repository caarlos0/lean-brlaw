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

-- LC 49/2019 | nao_verificada | Inciso duplicado em Art. 6: V, X
def inc_dup_5897e6b0efdfd0cc_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "V- Em terrenos que tenham sido aterrados com material nocivo à saúde", inicio := 8152, fim := 8220, linhaInicio := 208, linhaFim := 208, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "V- | Emterrenos com declividade igual ou superior a 30% (trinta por cento),", inicio := 8267, fim := 8342, linhaInicio := 211, linhaFim := 211, ponteiroJson := "" }]
theorem inc_dup_5897e6b0efdfd0cc : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_5897e6b0efdfd0cc_evidencias (BrLaw.todosDuplicados [500, 500, 1000, 1000] [500, 1000] = true) := by decide +kernel

-- LO 1498/2018 | verificada_no_kernel | Inciso duplicado em Art. 29: II
def inc_dup_71400157dfeb64e7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2018-05-08;1498", sourceId := 207879947734, snapshot := "txt/207879947734.txt", sha256 := "3b02bb0047b870d6e3011847a52fb962d4bf451441e9f3ff7ec682f342b6553a", trechoExato := "II — Departamento Financeiro Contábil;\n\nII — Departamento Técnico em Saúde;", inicio := 38036, fim := 38111, linhaInicio := 881, linhaFim := 883, ponteiroJson := "" }
theorem inc_dup_71400157dfeb64e7 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_71400157dfeb64e7_evidencia .inciso [200] := by decide +kernel

-- LC 49/2019 | verificada_no_kernel | Inciso duplicado em Art. 9: V
def inc_dup_c8d966825592271c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "V- Criação de sistema de quadras e lotes, favorecendo a centralidade e a\ncriação de vias e locais.\n\nV- | Distribuição de equipamentos comunitários fundamentada na demanda", inicio := 10939, fim := 11109, linhaInicio := 287, linhaFim := 290, ponteiroJson := "" }
theorem inc_dup_c8d966825592271c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c8d966825592271c_evidencia .inciso [500] := by decide +kernel

-- LO 1585/2019 | nao_verificada | Inciso duplicado em Art. 1, parágrafo único: V, IV, VI
def inc_dup_fb97cf1ce4161049_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-10-03;1585", sourceId := 316876118858, snapshot := "txt/316876118858.txt", sha256 := "7b7a7002ff997b517e988d790fa570b1662aaf383b5132fe367fdb5dd7fa8f84", trechoExato := "V- A função avaliativa refere-se ao acompanhamento sistemático das ações", inicio := 1809, fim := 1881, linhaInicio := 47, linhaFim := 47, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-10-03;1585", sourceId := 316876118858, snapshot := "txt/316876118858.txt", sha256 := "7b7a7002ff997b517e988d790fa570b1662aaf383b5132fe367fdb5dd7fa8f84", trechoExato := "V - analisar a prestação de contas da equipe diretiva da instituição;", inicio := 2714, fim := 2783, linhaInicio := 74, linhaFim := 74, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-10-03;1585", sourceId := 316876118858, snapshot := "txt/316876118858.txt", sha256 := "7b7a7002ff997b517e988d790fa570b1662aaf383b5132fe367fdb5dd7fa8f84", trechoExato := "V — alunos regularmente matriculados e frequentando a Educação Infantil e", inicio := 3445, fim := 3518, linhaInicio := 95, linhaFim := 95, ponteiroJson := "" }]
theorem inc_dup_fb97cf1ce4161049 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_fb97cf1ce4161049_evidencias (BrLaw.todosDuplicados [500, 400, 500, 600, 700, 800, 900, 400, 500, 600] [500, 400, 600] = true) := by decide +kernel

end BrLaw.Achados.Mer
