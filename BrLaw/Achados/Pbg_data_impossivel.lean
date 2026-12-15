import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Pbg

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Pbg

-- PRT 6/2025 | verificada_no_kernel | Data inexistente: 29/02/2025
def data_imp_b3cad5fa588163ae_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "data_citada", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2025-01-29;6", sourceId := 230127496, snapshot := "txt/230127496.txt", sha256 := "69d4a2c5ca489fd5d144ec8580e2591e383e8e3a20e365a9b7b6ba5cd27f11f3", trechoExato := "29 de fevereiro de 2025", inicio := 1610, fim := 1633, linhaInicio := 37, linhaFim := 37, ponteiroJson := "" }
theorem data_imp_b3cad5fa588163ae : BrLaw.Evidencia.DataExtraidaConfere data_imp_b3cad5fa588163ae_evidencia 29 2 2025 := by decide +kernel

end BrLaw.Achados.Pbg
