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

-- LO 3042/2005 | verificada_no_kernel | Inciso duplicado em Art. 3, parágrafo único: I
def inc_dup_67b1bef9de905362_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-04-28;3042", sourceId := 4790, snapshot := "txt/4790.txt", sha256 := "d8ad972817257fe28c62d7cf13da7569864e5576870aea8ea94b63edd7be1713", trechoExato := "I- termômetro;\n\nI - horário padrão do país; e", inicio := 893, fim := 938, linhaInicio := 25, linhaFim := 27, ponteiroJson := "" }
theorem inc_dup_67b1bef9de905362 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_67b1bef9de905362_evidencia .inciso [100] := by decide +kernel

-- LO 3863/2011 | verificada_no_kernel | Inciso duplicado em Art. 2: II
def inc_dup_af375a86d8d6d655_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2011-08-09;3863", sourceId := 3446, snapshot := "txt/3446.txt", sha256 := "a410cd8ce465607f8c6c049fa3d216bca3fdf73b9dfcaec697d2342d1e1bcec4", trechoExato := "II — ser confeccionadas em material não tóxico;\n\nII — conter mensagens de caráter instrutivo, educativo e de conscientização aos", inicio := 901, fim := 1029, linhaInicio := 29, linhaFim := 31, ponteiroJson := "" }
theorem inc_dup_af375a86d8d6d655 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_af375a86d8d6d655_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Foz
