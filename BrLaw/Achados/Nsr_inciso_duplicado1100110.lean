import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1781/2015 | nao_verificada | Inciso duplicado em Art. 4: I, II
def inc_dup_540d6c88974bbdfc_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2015-10-28;1781", sourceId := 1403122041, snapshot := "txt/1403122041.txt", sha256 := "2d1a3ff8997057a78b4a93b57a5987f772d8158ce4349f142d25db5b40dfbee3", trechoExato := "I – O donatário fizer uso do imóvel doado para fins distintos daquele ", inicio := 3413, fim := 3483, linhaInicio := 65, linhaFim := 65, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2015-10-28;1781", sourceId := 1403122041, snapshot := "txt/1403122041.txt", sha256 := "2d1a3ff8997057a78b4a93b57a5987f772d8158ce4349f142d25db5b40dfbee3", trechoExato := "I– ITBI – Imposto de Transmissão de Bens Imóveis; ", inicio := 3759, fim := 3809, linhaInicio := 73, linhaFim := 73, ponteiroJson := "" }]
theorem inc_dup_540d6c88974bbdfc : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_540d6c88974bbdfc_evidencias (BrLaw.todosDuplicados [100, 200, 100, 200] [100, 200] = true) := by decide +kernel

-- LO 2272/2025 | nao_verificada | Inciso duplicado em Art. 4: I
def inc_dup_7a0ff0211359e6dc_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-07-08;2272", sourceId := 127639431, snapshot := "txt/127639431.txt", sha256 := "39dd675d9009e1e2f03097a0eebbdc87204af93bc12e60db2af102a1b6fc4d74", trechoExato := "I – ..........................................................................................; ", inicio := 1850, fim := 1946, linhaInicio := 40, linhaFim := 40, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-07-08;2272", sourceId := 127639431, snapshot := "txt/127639431.txt", sha256 := "39dd675d9009e1e2f03097a0eebbdc87204af93bc12e60db2af102a1b6fc4d74", trechoExato := "I - ........................................................................................: ", inicio := 2466, fim := 2560, linhaInicio := 53, linhaFim := 53, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-07-08;2272", sourceId := 127639431, snapshot := "txt/127639431.txt", sha256 := "39dd675d9009e1e2f03097a0eebbdc87204af93bc12e60db2af102a1b6fc4d74", trechoExato := "I – Promover projetos de integração das ações de controle na ", inicio := 2763, fim := 2824, linhaInicio := 59, linhaFim := 59, ponteiroJson := "" }]
theorem inc_dup_7a0ff0211359e6dc : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_7a0ff0211359e6dc_evidencias (BrLaw.todosDuplicados [100, 100, 100, 200, 300, 400, 500, 600] [100] = true) := by decide +kernel

end BrLaw.Achados.Nsr
