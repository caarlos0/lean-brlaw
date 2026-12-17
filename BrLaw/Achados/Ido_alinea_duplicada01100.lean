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

-- DEC 140/2026 | verificada_no_kernel | Alínea duplicada em Art. 2, inciso II: a), b)
def ali_dup_0df28a0cece12622_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-11-11;140", sourceId := 8905730, snapshot := "txt/8905730.txt", sha256 := "0dab477f36594375950f9f0a6c07d29e6e7c521199026bb1ce52f65455f2c0d9", trechoExato := "a) Titular: Karin Dettenborn Blatt\nb) Suplente: Izabel Ganzer de Souza\n\x0cIII – Secretaria Municipal de Desenvolvimento Social\na) Titular: Izabel C. S. Schafer\nb) Suplente: Marília Reck", inicio := 2074, fim := 2257, linhaInicio := 38, linhaFim := 42, ponteiroJson := "" }
theorem ali_dup_0df28a0cece12622 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_0df28a0cece12622_evidencia .alinea [100, 200] := by decide +kernel

end BrLaw.Achados.Ido
