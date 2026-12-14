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

-- LO 2499/2022 | nao_verificada | Inciso duplicado em Art. 2: I
def inc_dup_3075cbbdf5af3b43_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-10-11;2499", sourceId := 2344, snapshot := "txt/2344.txt", sha256 := "6214b5b1922440bbf4f7ab1cc1972f5f9a71d3d2ff0a1c04dbb29500e31cc36c", trechoExato := "I- crédito adicional suplementar no valor de R$ 4.286.279,99 (quatro", inicio := 688, fim := 756, linhaInicio := 20, linhaFim := 20, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-10-11;2499", sourceId := 2344, snapshot := "txt/2344.txt", sha256 := "6214b5b1922440bbf4f7ab1cc1972f5f9a71d3d2ff0a1c04dbb29500e31cc36c", trechoExato := "I - crédito adicional especial no valor de R$ 415.230,00 (quatrocentos", inicio := 9696, fim := 9766, linhaInicio := 140, linhaFim := 140, ponteiroJson := "" }]
theorem inc_dup_3075cbbdf5af3b43 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_3075cbbdf5af3b43_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

end BrLaw.Achados.Tol
