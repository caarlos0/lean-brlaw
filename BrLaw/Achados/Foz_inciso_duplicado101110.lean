import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 4918/2020 | verificada_no_kernel | Inciso duplicado em Art. 10: II
def inc_dup_1f43e47d072ac3cc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-11-03;4918", sourceId := 772, snapshot := "txt/772.txt", sha256 := "e0a13225f8fccab6911d82b12ba0ea8d70281d2fdd718f3ffdd55940e90bf405", trechoExato := "II - contribuir para a convivência harmoniosa;\n\nII - respeitar os colegas nos diferentes contextos;", inicio := 6146, fim := 6245, linhaInicio := 134, linhaFim := 136, ponteiroJson := "" }
theorem inc_dup_1f43e47d072ac3cc : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1f43e47d072ac3cc_evidencia .inciso [200] := by decide +kernel

-- LO 3139/2005 | verificada_no_kernel | Inciso duplicado em Art. 8: II
def inc_dup_77afbf134d910f14_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-12-09;3139", sourceId := 4644, snapshot := "txt/4644.txt", sha256 := "d99919490c99b9bf085cfb202f60d375ddea80b956c85f792a0f69718617f1f3", trechoExato := "II - funcionamento no Município de Foz do Iguaçu;\nII - curso fregiientado ou a freguentar regularmente autorizado pelo Ministério da Educação;", inicio := 6882, fim := 7024, linhaInicio := 142, linhaFim := 143, ponteiroJson := "" }
theorem inc_dup_77afbf134d910f14 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_77afbf134d910f14_evidencia .inciso [200] := by decide +kernel

-- RES 30/2005 | verificada_no_kernel | Inciso duplicado em Art. 16: VII
def inc_dup_edd7f03dba814c8e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2005-09-16;30", sourceId := 3828, snapshot := "txt/3828.txt", sha256 := "8b72ab4dee289aaccddb869dc2a1ddc52206c1e41d48d42d27b36ce5407a0f24", trechoExato := "VII - determinar a reconstituição dos processos extraviados ou retidos indevidamente;\nVII - propor ação direta de inconstitucionalidade de lei ou ato normativo municipal;", inicio := 9432, fim := 9602, linhaInicio := 266, linhaFim := 267, ponteiroJson := "" }
theorem inc_dup_edd7f03dba814c8e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_edd7f03dba814c8e_evidencia .inciso [700] := by decide +kernel

-- LC 281/2017 | verificada_no_kernel | Inciso duplicado em Art. 6: I
def inc_dup_fd049430e8dd4dc2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2017-12-19;281", sourceId := 218, snapshot := "txt/218.txt", sha256 := "ecbf2b5c03e925eca3e36ad570609b9159f7a2b97e1e688e58d028ed06a7376a", trechoExato := "I - verificação da documentação entregue:\n\nI - análise dos parâmetros máximos solicitados e o cumprimento das condições", inicio := 4734, fim := 4853, linhaInicio := 99, linhaFim := 101, ponteiroJson := "" }
theorem inc_dup_fd049430e8dd4dc2 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_fd049430e8dd4dc2_evidencia .inciso [100] := by decide +kernel

end BrLaw.Achados.Foz
