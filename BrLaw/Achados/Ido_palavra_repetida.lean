import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 192/2025 | verificada_no_kernel | Palavra repetida: "onde onde"
def rep_0f508d03387d5056_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-12-23;192", sourceId := 7865036, snapshot := "txt/7865036.txt", sha256 := "d6ea9862a270a1ab42b52f3fde5a0abcf129962bbb7194c80ca65a04b4beef6d", trechoExato := "onde onde", inicio := 8975, fim := 8984, linhaInicio := 156, linhaFim := 156, ponteiroJson := "" }
theorem rep_0f508d03387d5056 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_0f508d03387d5056_evidencia "onde" "onde" := by decide +kernel

-- DEC 192/2025 | verificada_no_kernel | Palavra repetida: "onde onde"
def rep_1987fb8b51c72ece_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-12-23;192", sourceId := 7865036, snapshot := "txt/7865036.txt", sha256 := "d6ea9862a270a1ab42b52f3fde5a0abcf129962bbb7194c80ca65a04b4beef6d", trechoExato := "onde onde", inicio := 3269, fim := 3278, linhaInicio := 64, linhaFim := 64, ponteiroJson := "" }
theorem rep_1987fb8b51c72ece : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_1987fb8b51c72ece_evidencia "onde" "onde" := by decide +kernel

-- DEC 65/2025 | verificada_no_kernel | Palavra repetida: "finalidade finalidade"
def rep_32a03fdca2271990_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-04-24;65", sourceId := 7168496, snapshot := "txt/7168496.txt", sha256 := "14c31daa4269bf69e8bb94b399ad6e7e5b7f6f8c2dc484718799212e75b6d2b9", trechoExato := "finalidade finalidade", inicio := 1367, fim := 1388, linhaInicio := 22, linhaFim := 22, ponteiroJson := "" }
theorem rep_32a03fdca2271990 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_32a03fdca2271990_evidencia "finalidade" "finalidade" := by decide +kernel

-- DEC 35/2026 | verificada_no_kernel | Palavra repetida: "dos dos"
def rep_845cb5292a2fac08_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-03-19;35", sourceId := 8121069, snapshot := "txt/8121069.txt", sha256 := "cd769f6143c8de2c35cf8da56ca1ce653c8a180e029bf7c5e369a24d3d629e22", trechoExato := "dos dos", inicio := 13409, fim := 13416, linhaInicio := 281, linhaFim := 281, ponteiroJson := "" }
theorem rep_845cb5292a2fac08 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_845cb5292a2fac08_evidencia "dos" "dos" := by decide +kernel

end BrLaw.Achados.Ido
