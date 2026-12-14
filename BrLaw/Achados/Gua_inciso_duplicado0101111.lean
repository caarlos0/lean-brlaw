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

-- LO 2310/2023 | verificada_no_kernel | Inciso duplicado em Art. 4: I
def inc_dup_d266ead9a0519b1c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2023-10-03;2310", sourceId := 553, snapshot := "txt/553.txt", sha256 := "1de712bd765a6aa54a6ae0ceabfcb21c4ec58d051528b90fc42edbd4d09337e8", trechoExato := "I- a donatária deixar de atender a finalidade determinada no artigo 2º\ndesta Lei;\n\nI — a construção de unidades habitacionais não iniciar em até 24 (vinte", inicio := 1558, fim := 1712, linhaInicio := 35, linhaFim := 38, ponteiroJson := "" }
theorem inc_dup_d266ead9a0519b1c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_d266ead9a0519b1c_evidencia .inciso [100] := by decide +kernel

end BrLaw.Achados.Gua
