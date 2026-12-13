import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 2742/2019 | nao_verificada | Parágrafo duplicado em Art. 7: § 1º, § 2º
def par_dup_1efe61094920102c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2019-08-13;2742", sourceId := 1989, snapshot := "txt/1989.txt", sha256 := "94d4c206d35fc8fa71955a805545b437c3412268606beb2438769a7df477cc52", trechoExato := "§ 1º \"No caso em que a pessoa falecida seja beneficiária de Plano de Assistência Funeral, o auxílio será limitado a R$ 1.000,00 (mil reais).\" Alteração feita pelo Art. 2º. - Lei Ordinária-EXEC nº 2.971, de 14 de junho de 2022.", inicio := 4672, fim := 4898, linhaInicio := 26, linhaFim := 26, ponteiroJson := "" }, { papel := "paragrafo_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2019-08-13;2742", sourceId := 1989, snapshot := "txt/1989.txt", sha256 := "94d4c206d35fc8fa71955a805545b437c3412268606beb2438769a7df477cc52", trechoExato := "§ 1º O benefício de que trata esse inciso fica limitado a 30.000 (trinta mil) quilômetros ao ano.", inicio := 5813, fim := 5910, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }, { papel := "paragrafo_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2019-08-13;2742", sourceId := 1989, snapshot := "txt/1989.txt", sha256 := "94d4c206d35fc8fa71955a805545b437c3412268606beb2438769a7df477cc52", trechoExato := "§ 1º Para concessão do benefício de que trata esse inciso será exigida a participação da gestante no grupo de atendimento, desenvolvido pelo Serviço de Proteção e Atendimento Integral à Família- PAIF.", inicio := 6377, fim := 6577, linhaInicio := 35, linhaFim := 35, ponteiroJson := "" }, { papel := "paragrafo_duplicado_4", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2019-08-13;2742", sourceId := 1989, snapshot := "txt/1989.txt", sha256 := "94d4c206d35fc8fa71955a805545b437c3412268606beb2438769a7df477cc52", trechoExato := "§ 1º O valor do auxílio de que trata esse inciso, será de até R$ 100,00 (cem reais) por auxílio, limitados a 200 (duzentos) auxílios por ano;", inicio := 7116, fim := 7257, linhaInicio := 38, linhaFim := 38, ponteiroJson := "" }, { papel := "paragrafo_duplicado_5", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2019-08-13;2742", sourceId := 1989, snapshot := "txt/1989.txt", sha256 := "94d4c206d35fc8fa71955a805545b437c3412268606beb2438769a7df477cc52", trechoExato := "§ 1º O aluguel poderá ser pago até o valor equivalente a 1 (um) salário mínimo nacional vigente, pelo período de até 6 (seis) meses.", inicio := 8510, fim := 8642, linhaInicio := 43, linhaFim := 43, ponteiroJson := "" }]
theorem par_dup_1efe61094920102c : BrLaw.Evidencia.RegraSobreDadosExtraidos par_dup_1efe61094920102c_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 500, 100, 200, 100, 200, 100, 100, 200] [100, 200] = true) := by decide +kernel

end BrLaw.Achados.Sth
