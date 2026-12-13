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

-- RES 23/2021 | nao_verificada | Inciso duplicado em Art. 12: I, II, III, IV, V
def inc_dup_61211b54b91fb1e0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2021-11-05;23", sourceId := 324, snapshot := "txt/324.txt", sha256 := "08d4a90225dce4d97fd75b7b39524a44b6f520c84962880beb095a8b4f95c79f", trechoExato := "I - em qualquer situação que envolva líqúdos, gases ou materiais inflamáveis, substâncias", inicio := 8216, fim := 8305, linhaInicio := 127, linhaFim := 127, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2021-11-05;23", sourceId := 324, snapshot := "txt/324.txt", sha256 := "08d4a90225dce4d97fd75b7b39524a44b6f520c84962880beb095a8b4f95c79f", trechoExato := "I - imobilizâÍ o âgÍessoÍ;", inicio := 9411, fim := 9437, linhaInicio := 145, linhaFim := 145, ponteiroJson := "" }]
theorem inc_dup_61211b54b91fb1e0 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_61211b54b91fb1e0_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 500, 100, 200, 300, 400, 500, 600, 700] [100, 200, 300, 400, 500] = true) := by decide +kernel

end BrLaw.Achados.Cac
