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

-- RES 13/2018 | nao_verificada | Inciso duplicado em Art. 217: I, II
def inc_dup_8dd56e20cd79bf76_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "txt/255.txt", sha256 := "f6d93fd25a26b68fa8cdb0142d8345eeaa15e02255911e85fcf7d1ffd0217864", trechoExato := "I - pata ptomulgaçào de leis:", inicio := 216591, fim := 216620, linhaInicio := 3785, linhaFim := 3785, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "txt/255.txt", sha256 := "f6d93fd25a26b68fa8cdb0142d8345eeaa15e02255911e85fcf7d1ffd0217864", trechoExato := "I - detcrminará a sua lcitura na Sessào [)rdinária seguintc ao seu rccebimcnto e mandará", inicio := 218680, fim := 218768, linhaInicio := 3821, linhaFim := 3821, ponteiroJson := "" }]
theorem inc_dup_8dd56e20cd79bf76 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_8dd56e20cd79bf76_evidencias (BrLaw.todosDuplicados [100, 200, 100, 200, 300] [100, 200] = true) := by decide +kernel

end BrLaw.Achados.Cac
