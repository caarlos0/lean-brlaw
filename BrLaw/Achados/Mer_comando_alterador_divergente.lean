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

-- LO 1303/2014 | verificada_no_kernel | Comando alterador declara o Art. 17, mas transcreve o Art. 15
def cmd_div_214d2f14c6fea7f2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "comando_alterador_divergente", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-09-10;1303", sourceId := 317788472041, snapshot := "txt/317788472041.txt", sha256 := "0c8d445cdd0095e2b64a00c714ddcab0925a404a0e3f35335185d648bd115d5e", trechoExato := "      Art. 1°. O art. 17, caput, da Lei Municipal n.o 1003, de 02 de julho de 2010, passa\na vigorar com a seguinte redação:\n\n\n      \"Art. 15. Às pessoas portadoras de deficiência é assegurado, nas termos da", inicio := 563, fim := 769, linhaInicio := 17, linhaFim := 21, ponteiroJson := "" }
def cmd_div_214d2f14c6fea7f2_comando : BrLaw.Regras.ComandoAlterador := { artComando := 1700, artTranscrito := 1500, textoComando := "      Art. 1°. O art. 17, caput, da Lei Municipal n.o 1003, de 02 de julho de 2010, passa\na vigorar com a seguinte redação:", textoTranscrito := "\"Art. 15. Às pessoas portadoras de deficiência é assegurado, nas termos da" }
theorem cmd_div_214d2f14c6fea7f2 : BrLaw.Evidencia.ComandoAlteradorDivergenteConfere cmd_div_214d2f14c6fea7f2_evidencia cmd_div_214d2f14c6fea7f2_comando := by decide +kernel

end BrLaw.Achados.Mer
