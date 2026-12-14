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

-- LO 3297/2025 | verificada_no_kernel | Inciso duplicado em Art. 3: XI
def inc_dup_30026886181a6acc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-04-17;3297", sourceId := 52, snapshot := "txt/52.txt", sha256 := "62af1bc4e59e7fa246e681b516d131fe960e46c068ec878d621fa3453429c3c1", trechoExato := "XI- Anexo XI — Mapa do Perímetro Urbano Moreninha;\n\nXI - Anexo XII - Memorial Descritivo do Perímetro Urbano", inicio := 2053, fim := 2161, linhaInicio := 74, linhaFim := 76, ponteiroJson := "" }
theorem inc_dup_30026886181a6acc : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_30026886181a6acc_evidencia .inciso [1100] := by decide +kernel

-- LO 2977/2022 | verificada_no_kernel | Inciso duplicado em Art. 26: VII
def inc_dup_f8bdfde371f0d81a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-06-28;2977", sourceId := 1995, snapshot := "txt/1995.txt", sha256 := "c5f7e16dd9fb611ff1e0bab3ea1660067781c5ae76f90b274b68443c4ef258c0", trechoExato := "VII- Demonstrativo VIII —- Margem de Expansão das Despesas\nObrigatórias de Caráter Continuado;\n\nVII- Demonstrativo IX - Memória e Metodologia de Cálculos", inicio := 18603, fim := 18756, linhaInicio := 493, linhaFim := 496, ponteiroJson := "" }
theorem inc_dup_f8bdfde371f0d81a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f8bdfde371f0d81a_evidencia .inciso [700] := by decide +kernel

end BrLaw.Achados.Sth
