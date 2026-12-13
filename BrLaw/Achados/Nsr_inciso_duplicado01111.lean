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

-- LO 1873/2017 | nao_verificada | Inciso duplicado em Art. 5: I
def inc_dup_2dae2528e3e67585_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-03-08;1873", sourceId := 2034152971, snapshot := "txt/2034152971.txt", sha256 := "f553d147246d9797e55274b495249ca9a7e3b10294791cdaf69fb8f003dc5ee7", trechoExato := "I - ...........................................................", inicio := 1871, fim := 1934, linhaInicio := 42, linhaFim := 42, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-03-08;1873", sourceId := 2034152971, snapshot := "txt/2034152971.txt", sha256 := "f553d147246d9797e55274b495249ca9a7e3b10294791cdaf69fb8f003dc5ee7", trechoExato := "I - promover o relacionamento entre a Municipalidade, imprensa e opinião pública,", inicio := 2205, fim := 2286, linhaInicio := 48, linhaFim := 48, ponteiroJson := "" }]
theorem inc_dup_2dae2528e3e67585 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_2dae2528e3e67585_evidencias (BrLaw.todosDuplicados [100, 100, 300, 400, 500, 600, 700, 800, 900] [100] = true) := by decide +kernel

end BrLaw.Achados.Nsr
