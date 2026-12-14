import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 2068/2018 | verificada_no_kernel | Comando alterador declara o Art. 25-A, mas transcreve o Art. 25
def cmd_div_5d3c2a5a5093f188_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "comando_alterador_divergente", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2018-11-29;2068", sourceId := 320, snapshot := "txt/320.txt", sha256 := "66363cb336a091240f219f56b090cdaf1620ea6b360bd8e4de6efcaa2319e2d7", trechoExato := "Art. 8° A Lei Ordinária n° 1.867/2013, passa a vigorar acrescida com do\nartigo 25-A com a seguinte redação:\n\"Art. 25. (...)", inicio := 4597, fim := 4720, linhaInicio := 82, linhaFim := 84, ponteiroJson := "" }
def cmd_div_5d3c2a5a5093f188_comando : BrLaw.Regras.ComandoAlterador := { artComando := 2501, artTranscrito := 2500, textoComando := "Art. 8° A Lei Ordinária n° 1.867/2013, passa a vigorar acrescida com do\nartigo 25-A com a seguinte redação:", textoTranscrito := "\"Art. 25. (...)" }
theorem cmd_div_5d3c2a5a5093f188 : BrLaw.Evidencia.ComandoAlteradorDivergenteConfere cmd_div_5d3c2a5a5093f188_evidencia cmd_div_5d3c2a5a5093f188_comando := by decide +kernel

-- LO 846/1989 | verificada_no_kernel | Comando alterador declara o Art. 5, mas transcreve o Art. 29
def cmd_div_7505e0ba5fda4de3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "comando_alterador_divergente", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1989-09-01;846", sourceId := 1615, snapshot := "txt/1615.txt", sha256 := "a83c29f1532e7d75f77154080c4f8f187bf3b390a9a74cbb996e91b86e389a73", trechoExato := "Art. 19. Fica incluído um parágrafo único no\nart. 5º da lei nº 754, de 10.12.84, com a seguinte redação:\n\nParagraço unico. A unidade de vator para custeio - UVC,\n\nsera automaticamente neajustada no mesmo percentual de\n\naumento da tarifa de ituminação púbtica verigicado no mes\n\nanterior.\n\nArt. 29. O inciso I do art. 69º da lei nº 754,de", inicio := 337, fim := 674, linhaInicio := 17, linhaFim := 28, ponteiroJson := "" }
def cmd_div_7505e0ba5fda4de3_comando : BrLaw.Regras.ComandoAlterador := { artComando := 500, artTranscrito := 2900, textoComando := "Art. 19. Fica incluído um parágrafo único no\nart. 5º da lei nº 754, de 10.12.84, com a seguinte redação:", textoTranscrito := "Art. 29. O inciso I do art. 69º da lei nº 754,de" }
theorem cmd_div_7505e0ba5fda4de3 : BrLaw.Evidencia.ComandoAlteradorDivergenteConfere cmd_div_7505e0ba5fda4de3_evidencia cmd_div_7505e0ba5fda4de3_comando := by decide +kernel

-- LO 1447/2006 | verificada_no_kernel | Comando alterador declara o Art. 4, mas transcreve o Art. 40
def cmd_div_dd6d991261c88750_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "comando_alterador_divergente", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-12-13;1447", sourceId := 2376, snapshot := "txt/2376.txt", sha256 := "574163c56094146eb0fefa0ce7d7b377e5bdba5a4bbde294b479df83ab2da0f5", trechoExato := "Art. 2º. Altera o Artigo 4º, que passa a ter a seguinte redação:\n\n\" Art. 40. A duração do estágio não poderá ser superior a 04 (quatro)", inicio := 327, fim := 462, linhaInicio := 15, linhaFim := 17, ponteiroJson := "" }
def cmd_div_dd6d991261c88750_comando : BrLaw.Regras.ComandoAlterador := { artComando := 400, artTranscrito := 4000, textoComando := "Art. 2º. Altera o Artigo 4º, que passa a ter a seguinte redação:", textoTranscrito := "\" Art. 40. A duração do estágio não poderá ser superior a 04 (quatro)" }
theorem cmd_div_dd6d991261c88750 : BrLaw.Evidencia.ComandoAlteradorDivergenteConfere cmd_div_dd6d991261c88750_evidencia cmd_div_dd6d991261c88750_comando := by decide +kernel

end BrLaw.Achados.Gua
