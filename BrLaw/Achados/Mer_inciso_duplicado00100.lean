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

-- LC 73/2024 | nao_verificada | Inciso duplicado em Art. 1, § 1º: II
def inc_dup_d144f103dc86f39c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-06-04;73", sourceId := 282672759977, snapshot := "txt/282672759977.txt", sha256 := "830176e7f2b5adf0421909d007d2dcad61221387b51bda0ab0f448e566de63e0", trechoExato := "II – exclusivamente para microempresas e empresas de pequeno porte sediadas ", inicio := 3499, fim := 3575, linhaInicio := 79, linhaFim := 79, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-06-04;73", sourceId := 282672759977, snapshot := "txt/282672759977.txt", sha256 := "830176e7f2b5adf0421909d007d2dcad61221387b51bda0ab0f448e566de63e0", trechoExato := "II -  consórcio composto em sua totalidade por microempresa s e empresas de ", inicio := 3820, fim := 3896, linhaInicio := 86, linhaFim := 86, ponteiroJson := "" }]
theorem inc_dup_d144f103dc86f39c : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_d144f103dc86f39c_evidencias (BrLaw.todosDuplicados [100, 200, 200] [200] = true) := by decide +kernel

end BrLaw.Achados.Mer
