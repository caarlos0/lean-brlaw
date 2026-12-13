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

-- LO 664/2007 | nao_verificada | Inciso duplicado em Art. 4: I, IV, V, VI, VII, VIII, IX, X, XII, XIII, XV
def inc_dup_9a1f8da67e267925_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-10;664", sourceId := 158849773579, snapshot := "txt/158849773579.txt", sha256 := "cfe21ed1512e07b86bc88d4b9ce3c82a6665f6bac38784444e7ec3a8cc112f8e", trechoExato := "I - gerir o FMAS e estabelecer políticas de aplicação dos seus recursos, em conjunto com o", inicio := 1220, fim := 1310, linhaInicio := 31, linhaFim := 31, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-10;664", sourceId := 158849773579, snapshot := "txt/158849773579.txt", sha256 := "cfe21ed1512e07b86bc88d4b9ce3c82a6665f6bac38784444e7ec3a8cc112f8e", trechoExato := "I - deliberar e definir acerca da PoHtica Municipal de Assist6ncia Social, ern consonflncia com", inicio := 3442, fim := 3537, linhaInicio := 72, linhaFim := 72, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-10;664", sourceId := 158849773579, snapshot := "txt/158849773579.txt", sha256 := "cfe21ed1512e07b86bc88d4b9ce3c82a6665f6bac38784444e7ec3a8cc112f8e", trechoExato := "I - tres representantes da Secretaria Municipal de Assistencia Social;", inicio := 9009, fim := 9079, linhaInicio := 154, linhaFim := 154, ponteiroJson := "" }]
theorem inc_dup_9a1f8da67e267925 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_9a1f8da67e267925_evidencias (BrLaw.todosDuplicados [100, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 100, 400, 500, 600, 700, 800, 900, 1000, 1200, 1300, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500, 2600, 2700, 2800, 100, 200] [100, 400, 500, 600, 700, 800, 900, 1000, 1200, 1300, 1500] = true) := by decide +kernel

end BrLaw.Achados.Mer
