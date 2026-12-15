import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 3025/2005 | verificada_no_kernel | Inciso duplicado em Art. 22: II
def inc_dup_587b58f28eedacff_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-01-18;3025", sourceId := 2032, snapshot := "txt/2032.txt", sha256 := "67babb07f082f947ac6a6e3ea4889e37451e0d88360b7fa35875b706bc7ec5d1", trechoExato := "II — Departamento de Cerimonial e Relações Públicas;\n\nII — Departamento de Informações Institucionais.", inicio := 16233, fim := 16335, linhaInicio := 425, linhaFim := 427, ponteiroJson := "" }
theorem inc_dup_587b58f28eedacff : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_587b58f28eedacff_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Foz
