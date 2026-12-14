import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3212/2024 | verificada_no_kernel | Inciso duplicado em Art. 2: XI
def inc_dup_0db15ca94ca71bce_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2024-06-18;3212", sourceId := 426, snapshot := "txt/426.txt", sha256 := "4c1a4aebfbf9af2489a10e639e09e25f9d6238d0c10d460d7f6cc8867aa44d71", trechoExato := "XI — Dos Fundos Especiais;\n\nXI — Das Disposições Gerais e Finais.", inicio := 1517, fim := 1582, linhaInicio := 65, linhaFim := 67, ponteiroJson := "" }
theorem inc_dup_0db15ca94ca71bce : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_0db15ca94ca71bce_evidencia .inciso [1100] := by decide +kernel

end BrLaw.Achados.Sth
