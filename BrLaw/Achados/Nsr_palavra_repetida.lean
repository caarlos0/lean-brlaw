import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 2089/2020 | verificada_no_kernel | Palavra repetida: "pelo pelo"
def rep_267a415e4fe5b34a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2020-12-01;2089", sourceId := 1823605533, snapshot := "txt/1823605533.txt", sha256 := "0cd03d881601ae423735e422a827ad9b2fd00dd1b482c08de43afcc33c6be340", trechoExato := "pelo pelo", inicio := 15353, fim := 15362, linhaInicio := 245, linhaFim := 245, ponteiroJson := "" }
theorem rep_267a415e4fe5b34a : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_267a415e4fe5b34a_evidencia "pelo" "pelo" := by decide +kernel

-- LO 113/1983 | verificada_no_kernel | Palavra repetida: "cora cora"
def rep_fb015da4e9eed110_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1983-11-14;113", sourceId := 496624418, snapshot := "txt/496624418.txt", sha256 := "d024d5bc0714371e1915394efa726151b0d9f969b1d2919f1c2b6153d887e6ab", trechoExato := "cora cora", inicio := 2351, fim := 2360, linhaInicio := 120, linhaFim := 120, ponteiroJson := "" }
theorem rep_fb015da4e9eed110 : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_fb015da4e9eed110_evidencia "cora" "cora" := by decide +kernel

end BrLaw.Achados.Nsr
