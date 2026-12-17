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

-- DEC 112/2021 | verificada_no_kernel | Artigo duplicado: Art. 3
def dup_923b9f797dbaee6b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-06-22;112", sourceId := 3120382, snapshot := "txt/3120382.txt", sha256 := "dea4ddfac5d440692e1b7891d0f369c3a52860d85dfd0860add59293e28b6d5a", trechoExato := "Art. 3º Permanecem inalterados e vigentes as demais disposições do Decreto Municipal nº 226, de 27 de novembro de 2020.\nArt. 3º Este Decreto entra em vigor na data de sua publicação.", inicio := 1734, fim := 1916, linhaInicio := 40, linhaFim := 41, ponteiroJson := "" }
theorem dup_923b9f797dbaee6b : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_923b9f797dbaee6b_evidencia .artigo [300] := by decide +kernel

end BrLaw.Achados.Ido
