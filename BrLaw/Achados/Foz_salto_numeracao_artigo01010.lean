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

-- LO 2909/2004 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_7119cc8c65ce8ca6_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2004-05-06;2909", sourceId := 4699, snapshot := "txt/4699.txt", sha256 := "7a6a4fc0246ab5986762222d29e396ce62f4ce8681ff143feeee8d320b32258a", trechoExato := "Art. 1° Fica o Poder Executivo Municipal, através da Secretaria Municipal de Educação,", inicio := 823, fim := 909, linhaInicio := 22, linhaFim := 22, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2004-05-06;2909", sourceId := 4699, snapshot := "txt/4699.txt", sha256 := "7a6a4fc0246ab5986762222d29e396ce62f4ce8681ff143feeee8d320b32258a", trechoExato := "Art.  3° As despesas decorrentes da presente Lei correrão              à conta das dotações", inicio := 1824, fim := 1915, linhaInicio := 37, linhaFim := 37, ponteiroJson := "" }]
theorem salto_art_7119cc8c65ce8ca6 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_7119cc8c65ce8ca6_evidencias ((BrLaw.saltos [100, 300, 400, 500, 600]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Foz
