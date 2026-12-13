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
def rep_a0ca369bb9efb72d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "palavra_repetida", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2020-12-01;2089", sourceId := 1823605533, snapshot := "txt/1823605533.txt", sha256 := "caf94d6ba81715510f051e84aaa8651ec5cd5e0ca53c72ed1601e5154940f82b", trechoExato := "pelo pelo", inicio := 14053, fim := 14062, linhaInicio := 255, linhaFim := 255, ponteiroJson := "" }
theorem rep_a0ca369bb9efb72d : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere rep_a0ca369bb9efb72d_evidencia "pelo" "pelo" := by decide +kernel

end BrLaw.Achados.Nsr
