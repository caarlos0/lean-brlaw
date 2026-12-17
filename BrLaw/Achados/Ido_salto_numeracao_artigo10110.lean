import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 17/2022 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 4
def salto_art_a9c990bb11bd9848_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-01-07;17", sourceId := 3561861, snapshot := "txt/3561861.txt", sha256 := "f5678fe9dfd9b67259906ef77232daaf837be8eac3c40901902bc17f23d79577", trechoExato := "Art. 2º. Permanecem inalteradas e vigentes as demais disposições do Decreto nº 04, de 3 de janeiro de 2022.\nArt. 4º. Este Decreto entra em vigor na data de sua publicação.", inicio := 1290, fim := 1461, linhaInicio := 8, linhaFim := 9, ponteiroJson := "" }
theorem salto_art_a9c990bb11bd9848 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_a9c990bb11bd9848_evidencia .artigo 200 400 := by decide +kernel

-- DEC 63/2025 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_df17be14188049c2_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-04-23;63", sourceId := 7165199, snapshot := "txt/7165199.txt", sha256 := "faa446b3249621957c385a9cf1370a632115bcd0bf6c657929025f54fc87e9b7", trechoExato := "Art. 1º Fica homologado para conhecimento dos candidatos inscritos no Programa Municipal de Concessão de Bolsa de Estudos, relativo ao Edital nº 001/2025, para o primeiro semestre de 2025, o Resultado Preliminar, conforme abaixo relacionado:", inicio := 415, fim := 656, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-04-23;63", sourceId := 7165199, snapshot := "txt/7165199.txt", sha256 := "faa446b3249621957c385a9cf1370a632115bcd0bf6c657929025f54fc87e9b7", trechoExato := "Art. 3º Os Candidatos com inscrição em situação “Indeferido” deverão realizar a entrega da documentação adicional ou interpor recurso à Comissão Municipal de Avaliação, conforme disposto no Edital nº 001/2025.", inicio := 7784, fim := 7993, linhaInicio := 739, linhaFim := 739, ponteiroJson := "" }]
theorem salto_art_df17be14188049c2 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_df17be14188049c2_evidencias ((BrLaw.saltos [100, 300, 400]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Ido
