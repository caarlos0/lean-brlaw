import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1101/2007 | verificada_no_kernel | Inciso duplicado em Art. 28: I
def inc_dup_688a9fca45c102fd_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-12-05;1101", sourceId := 200938460, snapshot := "txt/200938460.txt", sha256 := "5e13e5ceae17e2ba2b79951f71557cb9e4a1aacdecab73f1d5274fb78b799d5c", trechoExato := "I— Possuir atestado de saúde atualizado;\n\nI — Não Ter adornos nas mãos ou pulsos;", inicio := 14615, fim := 14696, linhaInicio := 331, linhaFim := 333, ponteiroJson := "" }
theorem inc_dup_688a9fca45c102fd : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_688a9fca45c102fd_evidencia .inciso [100] := by decide +kernel

end BrLaw.Achados.Nsr
