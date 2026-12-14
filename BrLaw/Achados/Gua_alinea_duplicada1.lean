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

-- LO 1615/2008 | nao_verificada | Alínea duplicada em Art. 3, inciso II: a), b), c)
def ali_dup_c4324cb3f01a4c01_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-12-22;1615", sourceId := 2536, snapshot := "txt/2536.txt", sha256 := "fa3e87dadbcd174e78e54807cc02f0038ac26ed142cb6f56e22800982ac9061c", trechoExato := "a) Orçamento Fiscal", inicio := 3627, fim := 3646, linhaInicio := 104, linhaFim := 104, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-12-22;1615", sourceId := 2536, snapshot := "txt/2536.txt", sha256 := "fa3e87dadbcd174e78e54807cc02f0038ac26ed142cb6f56e22800982ac9061c", trechoExato := "a) Orçamento Fiscal", inicio := 6217, fim := 6236, linhaInicio := 172, linhaFim := 172, ponteiroJson := "" }, { papel := "alinea_duplicada_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-12-22;1615", sourceId := 2536, snapshot := "txt/2536.txt", sha256 := "fa3e87dadbcd174e78e54807cc02f0038ac26ed142cb6f56e22800982ac9061c", trechoExato := "a) Orçamento Fiscal", inicio := 8894, fim := 8913, linhaInicio := 273, linhaFim := 273, ponteiroJson := "" }]
theorem ali_dup_c4324cb3f01a4c01 : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_c4324cb3f01a4c01_evidencias (BrLaw.todosDuplicados [100, 200, 300, 100, 200, 300, 100, 200, 300] [100, 200, 300] = true) := by decide +kernel

end BrLaw.Achados.Gua
