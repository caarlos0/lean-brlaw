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

-- LO 4357/2015 | verificada_no_kernel | Inciso duplicado em Art. 49-A: II
def inc_dup_13c42f735ce18a48_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2015-08-03;4357", sourceId := 554, snapshot := "txt/554.txt", sha256 := "2ba2de0f238d3d5659642c957fc4d561611874781df5590029c4ed4036f441b6", trechoExato := "II - Diretoria de Análise de Projetos;\n\nII - Diretoria de Gestão de Projetos;", inicio := 13283, fim := 13360, linhaInicio := 311, linhaFim := 313, ponteiroJson := "" }
theorem inc_dup_13c42f735ce18a48 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_13c42f735ce18a48_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Foz
