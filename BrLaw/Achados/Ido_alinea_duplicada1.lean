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

-- DEC 144/2025 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso III: a)
def ali_dup_48e230e9786b78d6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-09-29;144", sourceId := 7619637, snapshot := "txt/7619637.txt", sha256 := "993a578ccbc352f0a4c83edaa082eeec1cca64e5266bd0c9ac67a407a956a303", trechoExato := "a)       Eloni Teresinha Grando; e\n     b)       Clarice Gambatto.\n     IV-Representantes do Pré-Escolar Pequeno Polegar:\n     a)       Marclei Wandscher.", inicio := 1648, fim := 1802, linhaInicio := 35, linhaFim := 38, ponteiroJson := "" }
theorem ali_dup_48e230e9786b78d6 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_48e230e9786b78d6_evidencia .alinea [100] := by decide +kernel

-- DEC 151/2025 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso V: a), b)
def ali_dup_57b06a6389251d09_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-10-14;151", sourceId := 7663501, snapshot := "txt/7663501.txt", sha256 := "ee529906a86dcbe8c0d39d2d2cb76bd985cb948c7a6edc25d6f0d0244295e46d", trechoExato := "a) Ismael Pedro Kosmann - Titular\n\n     b) Juliano da Silva - Suplente\n\x0cVI - Câmara de Vereadores:\n\na)      Nereu José Barth – Titular\nb)      Mário Heck – Suplente", inicio := 1508, fim := 1672, linhaInicio := 47, linhaFim := 53, ponteiroJson := "" }
theorem ali_dup_57b06a6389251d09 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_57b06a6389251d09_evidencia .alinea [100, 200] := by decide +kernel

-- DEC 151/2025 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso XV: a), b)
def ali_dup_c58ad4a34ac45241_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-10-14;151", sourceId := 7663501, snapshot := "txt/7663501.txt", sha256 := "ee529906a86dcbe8c0d39d2d2cb76bd985cb948c7a6edc25d6f0d0244295e46d", trechoExato := "a)      Valmor Reis - Titular\nb)      Gerlinde Spies Leite - Suplente\n\x0cXVI - Grêmio Estudantil Sandra Schneiders:\n\na) Vitor Alexandre Schmitt – Titular\n\nb) Lucas Felipe Schmidt – Suplente", inicio := 2695, fim := 2882, linhaInicio := 97, linhaFim := 103, ponteiroJson := "" }
theorem ali_dup_c58ad4a34ac45241 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_c58ad4a34ac45241_evidencia .alinea [100, 200] := by decide +kernel

-- DEC 59/2026 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso II: a), b)
def ali_dup_f8d80decf01b2266_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-04-27;59", sourceId := 8259781, snapshot := "txt/8259781.txt", sha256 := "801f3e78dfa12cd551e86b9bb3c4a9bc959dce66efac05bc7d70debd6294902b", trechoExato := "a) Titular: Adelson Marsaro\n     b) Suplente: Adroaldo Cola\n\n     a) Setor de Tributação e Fiscalização:\n     b) Titular: Leandro Magnaguagno", inicio := 870, fim := 1011, linhaInicio := 26, linhaFim := 30, ponteiroJson := "" }
theorem ali_dup_f8d80decf01b2266 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_f8d80decf01b2266_evidencia .alinea [100, 200] := by decide +kernel

end BrLaw.Achados.Ido
