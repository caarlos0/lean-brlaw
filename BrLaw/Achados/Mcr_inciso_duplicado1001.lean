import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LO 5573/2025 | verificada_no_kernel | Inciso duplicado em Art. 32: V
def inc_dup_2c19de96ff8bb866_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-05-06;5573", sourceId := 11391, snapshot := "txt/11391.txt", sha256 := "69ce4eb10f74f333d635d6bd6fe77a4811e09dcace7540f68648201c28b2372c", trechoExato := "V - valores recebidos a fundo perdido;\nV - rendimentos de aplicações financeiras;", inicio := 32843, fim := 32924, linhaInicio := 549, linhaFim := 550, ponteiroJson := "" }
theorem inc_dup_2c19de96ff8bb866 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2c19de96ff8bb866_evidencia .inciso [500] := by decide +kernel

-- LO 5726/2026 | verificada_no_kernel | Inciso duplicado em Art. 8: V
def inc_dup_672884fc8dd89fbf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-12-03;5726", sourceId := 15977, snapshot := "txt/15977.txt", sha256 := "7548f21446fc1a12c8625d33229ce9d465bafaeae46064a122d86860509ed3c4", trechoExato := "V - pontos e terminais de transporte coletivo;\nV - áreas comerciais e de serviços;", inicio := 7829, fim := 7911, linhaInicio := 139, linhaFim := 140, ponteiroJson := "" }
theorem inc_dup_672884fc8dd89fbf : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_672884fc8dd89fbf_evidencia .inciso [500] := by decide +kernel

end BrLaw.Achados.Mcr
