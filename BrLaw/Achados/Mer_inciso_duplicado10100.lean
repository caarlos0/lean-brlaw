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

-- LO 367/2003 | nao_verificada | Inciso duplicado em Art. 204: I
def inc_dup_7acaea4a00e4cc43_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2003-12-14;367", sourceId := 518092564763, snapshot := "txt/518092564763.txt", sha256 := "11306d73738ff608c6cd071b4e4d54ab2850af59fea6cc071189ff3bbe64cf55", trechoExato := "I - Anualmente, pelo årgåo fazendårio, eom relac;:åo as atividades", inicio := 57782, fim := 57848, linhaInicio := 1057, linhaFim := 1057, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2003-12-14;367", sourceId := 518092564763, snapshot := "txt/518092564763.txt", sha256 := "11306d73738ff608c6cd071b4e4d54ab2850af59fea6cc071189ff3bbe64cf55", trechoExato := "I   -    em        nome    da    sociedade,    quando       esta   estiver     legalmente", inicio := 58864, fim := 58953, linhaInicio := 1078, linhaFim := 1078, ponteiroJson := "" }]
theorem inc_dup_7acaea4a00e4cc43 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_7acaea4a00e4cc43_evidencias (BrLaw.todosDuplicados [100, 200, 100] [100] = true) := by decide +kernel

end BrLaw.Achados.Mer
