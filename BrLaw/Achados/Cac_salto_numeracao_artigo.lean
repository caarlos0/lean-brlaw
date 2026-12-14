import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- LO 7942/2026 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 4
def salto_art_094e203e53fca0a3_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei:2026-05-26;7942", sourceId := 587, snapshot := "txt/587.txt", sha256 := "43d60ee070cf5279d09d1672c3589ce04e6be369cbdf9a04133b339a2ed159b2", trechoExato := "Art. 1º Ficam alterados os limites da Unidade de Conservação Ambiental", inicio := 364, fim := 434, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei:2026-05-26;7942", sourceId := 587, snapshot := "txt/587.txt", sha256 := "43d60ee070cf5279d09d1672c3589ce04e6be369cbdf9a04133b339a2ed159b2", trechoExato := "Art. 4º Esta Lei entra em vigor na data de sua publicaç", inicio := 13306, fim := 13361, linhaInicio := 242, linhaFim := 242, ponteiroJson := "" }]
theorem salto_art_094e203e53fca0a3 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_094e203e53fca0a3_evidencias ((BrLaw.saltos [100, 400]).contains (100, 400) = true) := by decide +kernel

-- LO 7975/2026 | nao_verificada | Salto na numeração de artigos: Art. 5 seguido de Art. 7
def salto_art_231f7e26311b829a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei:2026-07-23;7975", sourceId := 617, snapshot := "txt/617.txt", sha256 := "f850aee7a2a98d1a9babb29df47073b996df4f1055a8897c4b80204dd43a13b4", trechoExato := "Art. 5º O benefício será devido a todo aluno que efetivar matrícula ou rematrícula em instituição de ensino da Rede Municipal de", inicio := 4495, fim := 4623, linhaInicio := 63, linhaFim := 63, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei:2026-07-23;7975", sourceId := 617, snapshot := "txt/617.txt", sha256 := "f850aee7a2a98d1a9babb29df47073b996df4f1055a8897c4b80204dd43a13b4", trechoExato := "Art. 7º Ficam estabelecidos, para o primeiro ano de vigência desta Lei, os seguintes valores mínimos de referência para o crédito do", inicio := 6647, fim := 6779, linhaInicio := 96, linhaFim := 96, ponteiroJson := "" }]
theorem salto_art_231f7e26311b829a : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_231f7e26311b829a_evidencias ((BrLaw.saltos [100, 2000, 300, 400, 500, 700, 800, 9200, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400]).contains (500, 700) = true) := by decide +kernel

-- LO 7941/2026 | nao_verificada | Salto na numeração de artigos: Art. 4 seguido de Art. 6
def salto_art_bc7750990fd555df_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei:2026-05-26;7941", sourceId := 586, snapshot := "txt/586.txt", sha256 := "a95822a9456e6aff2e02a1d427e0db74d57079df5d3663ccb347e964c7c7433d", trechoExato := "Art. 4º As ações que compõem a Política Municipal de Atenção à Saúde Mental", inicio := 2818, fim := 2893, linhaInicio := 75, linhaFim := 75, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei:2026-05-26;7941", sourceId := 586, snapshot := "txt/586.txt", sha256 := "a95822a9456e6aff2e02a1d427e0db74d57079df5d3663ccb347e964c7c7433d", trechoExato := "Art. 6º O Poder Executivo Municipal poderá regulamentar esta Lei naquilo que", inicio := 4547, fim := 4623, linhaInicio := 122, linhaFim := 122, ponteiroJson := "" }]
theorem salto_art_bc7750990fd555df : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_bc7750990fd555df_evidencias ((BrLaw.saltos [100, 300, 400, 600, 700]).contains (400, 600) = true) := by decide +kernel

-- LC 140/2026 | nao_verificada | Salto na numeração de artigos: Art. 9 seguido de Art. 11
def salto_art_c96eda73b6d20e81_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei.complementar:2026-07-23;140", sourceId := 614, snapshot := "txt/614.txt", sha256 := "7ebe26d5ff940c015eb149befc7b8d4c5d90c2a542ab57400592278acd80da05", trechoExato := "Art. 9º Quando o débito estiver sendo discutido judicialmente pelo requerente da compensação, ou houver execução fiscal do Ec", inicio := 4079, fim := 4204, linhaInicio := 69, linhaFim := 69, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei.complementar:2026-07-23;140", sourceId := 614, snapshot := "txt/614.txt", sha256 := "7ebe26d5ff940c015eb149befc7b8d4c5d90c2a542ab57400592278acd80da05", trechoExato := "Art. 11. O requerimento de compensação não suspende a exigibilidade do crédito tributário, e, em consequência, a fluência dos", inicio := 6940, fim := 7065, linhaInicio := 117, linhaFim := 117, ponteiroJson := "" }]
theorem salto_art_c96eda73b6d20e81 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_c96eda73b6d20e81_evidencias ((BrLaw.saltos [100, 200, 300, 400, 500, 600, 700, 800, 900, 1100, 1200, 1300, 1400]).contains (900, 1100) = true) := by decide +kernel

end BrLaw.Achados.Cac
