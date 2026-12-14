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

-- ELO 5/2004 | verificada_no_kernel | Comando alterador declara o Art. 22, mas transcreve o Art. 23
def cmd_div_616bdc75bd761dc3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "comando_alterador_divergente", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:emenda.lei.organica:2004-08-19;5", sourceId := 1320, snapshot := "txt/1320.txt", sha256 := "db2b65f54266b0890863313ab2fcd11d4562bf5907c11b93bbb69cf154c48bbf", trechoExato := "Art. 8º. O art. 22, caput, passa a vigorar com a seguinte redação:\n\n“Art. 23 — A Câmara Municipal reunir-se-á, anualmente, de 15 de", inicio := 2865, fim := 2996, linhaInicio := 74, linhaFim := 76, ponteiroJson := "" }
def cmd_div_616bdc75bd761dc3_comando : BrLaw.Regras.ComandoAlterador := { artComando := 2200, artTranscrito := 2300, textoComando := "Art. 8º. O art. 22, caput, passa a vigorar com a seguinte redação:", textoTranscrito := "“Art. 23 — A Câmara Municipal reunir-se-á, anualmente, de 15 de" }
theorem cmd_div_616bdc75bd761dc3 : BrLaw.Evidencia.ComandoAlteradorDivergenteConfere cmd_div_616bdc75bd761dc3_evidencia cmd_div_616bdc75bd761dc3_comando := by decide +kernel

-- LO 1303/2014 | verificada_no_kernel | Comando alterador declara o Art. 17, mas transcreve o Art. 15
def cmd_div_649c353a3cabe2c5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "comando_alterador_divergente", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-09-10;1303", sourceId := 317788472041, snapshot := "txt/317788472041.txt", sha256 := "f635fabca87c5171d672bedcf357b145e7987215c7842d058e061df4eec4fb02", trechoExato := "Art. 1º. O art. 17, caput, da Lei Municipal n.º 1003, de 02 de julho de 2010, passa\na vigorar com a seguinte redação:\n\n“Art. 15. Às pessoas portadoras de deficiência é assegurado, nas termos da", inicio := 370, fim := 563, linhaInicio := 17, linhaFim := 20, ponteiroJson := "" }
def cmd_div_649c353a3cabe2c5_comando : BrLaw.Regras.ComandoAlterador := { artComando := 1700, artTranscrito := 1500, textoComando := "Art. 1º. O art. 17, caput, da Lei Municipal n.º 1003, de 02 de julho de 2010, passa\na vigorar com a seguinte redação:", textoTranscrito := "“Art. 15. Às pessoas portadoras de deficiência é assegurado, nas termos da" }
theorem cmd_div_649c353a3cabe2c5 : BrLaw.Evidencia.ComandoAlteradorDivergenteConfere cmd_div_649c353a3cabe2c5_evidencia cmd_div_649c353a3cabe2c5_comando := by decide +kernel

-- LO 1668/2021 | verificada_no_kernel | Comando alterador declara o Art. 17, mas transcreve o Art. 15
def cmd_div_ab9efae3a0a642db_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "comando_alterador_divergente", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2021-03-16;1668", sourceId := 338344745862, snapshot := "txt/338344745862.txt", sha256 := "56c746d23334abbc726922821e14032a4dbe94d2978a769f92142ca68c986fe7", trechoExato := "Art. 1º. O art. 17, caput, da Lei Ordinária n.º 10083, de 02 de julho de 2010, passa\na vigorar com a seguinte redação:\n\n“Art. 15. Às pessoas portadoras de deficiência é assegurado, nos termos da", inicio := 349, fim := 543, linhaInicio := 15, linhaFim := 18, ponteiroJson := "" }
def cmd_div_ab9efae3a0a642db_comando : BrLaw.Regras.ComandoAlterador := { artComando := 1700, artTranscrito := 1500, textoComando := "Art. 1º. O art. 17, caput, da Lei Ordinária n.º 10083, de 02 de julho de 2010, passa\na vigorar com a seguinte redação:", textoTranscrito := "“Art. 15. Às pessoas portadoras de deficiência é assegurado, nos termos da" }
theorem cmd_div_ab9efae3a0a642db : BrLaw.Evidencia.ComandoAlteradorDivergenteConfere cmd_div_ab9efae3a0a642db_evidencia cmd_div_ab9efae3a0a642db_comando := by decide +kernel

end BrLaw.Achados.Mer
