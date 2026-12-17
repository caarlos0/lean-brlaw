import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 105/2026 | verificada_no_kernel | Alínea duplicada em Art. 2, inciso III: b)
def ali_dup_bf272c274576fa64_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-08-12;105", sourceId := 8602345, snapshot := "txt/8602345.txt", sha256 := "3355346f1c87fc8242c16eadc11e74f12cd384a220c2cd9b875f8ca6f75d4452", trechoExato := "b) Daiane Disegna Muller.\nSuplentes: a) Gecilda Lorenzet Sturm;\nb) Liane Melz Wendenburg.", inicio := 2565, fim := 2654, linhaInicio := 22, linhaFim := 24, ponteiroJson := "" }
theorem ali_dup_bf272c274576fa64 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_bf272c274576fa64_evidencia .alinea [200] := by decide +kernel

end BrLaw.Achados.Ido
