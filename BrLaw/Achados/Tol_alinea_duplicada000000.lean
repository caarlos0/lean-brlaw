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

-- LO 36/2020 | nao_verificada | Alínea duplicada em Art. 3, inciso I: a), b)
def ali_dup_ec5aa4ed8bd2877a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-06-22;36", sourceId := 1583, snapshot := "txt/1583.txt", sha256 := "fc93d73649ede334c2eb90adc5a8123390d186c43cdbdee9dba056d436d58e58", trechoExato := "a) os cancelamentos parciais das seguintes naturezas de despesa e fontes de", inicio := 9738, fim := 9813, linhaInicio := 125, linhaFim := 125, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-06-22;36", sourceId := 1583, snapshot := "txt/1583.txt", sha256 := "fc93d73649ede334c2eb90adc5a8123390d186c43cdbdee9dba056d436d58e58", trechoExato := "a) fonte 69 - Receitas Intraorçamentárias P869/05STN, no valor de R$", inicio := 15174, fim := 15242, linhaInicio := 210, linhaFim := 210, ponteiroJson := "" }]
theorem ali_dup_ec5aa4ed8bd2877a : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_ec5aa4ed8bd2877a_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 100, 200] [100, 200] = true) := by decide +kernel

end BrLaw.Achados.Tol
