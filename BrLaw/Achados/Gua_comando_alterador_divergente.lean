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

end BrLaw.Achados.Gua
