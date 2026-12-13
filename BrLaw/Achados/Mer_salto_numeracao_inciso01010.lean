import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1003/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 17: I seguido de III
def salto_inc_eb0509cf91dcb853_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-07-02;1003", sourceId := 1001499185226, snapshot := "txt/1001499185226.txt", sha256 := "7006f255d56c01e8f5b7d9146afe77edd7d4f0edb69256595c7e06d37e6258a2", trechoExato := "I - ao conteudo das provas;\n\n        11 - a avalia<;ao e aos criterios de aprova<;:ao;\n\n\n        III - ao horario e ao local de aplica<;ao das provas; e", inicio := 11752, fim := 11904, linhaInicio := 275, linhaFim := 280, ponteiroJson := "" }
theorem salto_inc_eb0509cf91dcb853 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_eb0509cf91dcb853_evidencia .inciso 100 300 := by decide +kernel

end BrLaw.Achados.Mer
