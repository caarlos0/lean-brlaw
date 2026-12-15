import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 3018/2004 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_c0dc770ba263f718_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2004-12-23;3018", sourceId := 4958, snapshot := "txt/4958.txt", sha256 := "c7cff392d594e0be7a8f15c3b5aa64372487051810cb911aa0e823e01bbb3c78", trechoExato := "Art. 1° Ficam os supermercados, hipermercados e shoppings centers localizados", inicio := 844, fim := 921, linhaInicio := 19, linhaFim := 19, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2004-12-23;3018", sourceId := 4958, snapshot := "txt/4958.txt", sha256 := "c7cff392d594e0be7a8f15c3b5aa64372487051810cb911aa0e823e01bbb3c78", trechoExato := "Art. 3° Poderá o Executivo Municipal estabelecer sanções administrativas                e", inicio := 1556, fim := 1645, linhaInicio := 31, linhaFim := 31, ponteiroJson := "" }]
theorem salto_art_c0dc770ba263f718 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_c0dc770ba263f718_evidencias ((BrLaw.saltos [100, 300, 400]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Foz
