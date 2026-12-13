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

-- LO 281/2000 | nao_verificada | Inciso duplicado em Art. 9: V, XI
def inc_dup_99d5223fadf80723_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "V - Equipar e manler os servit;;Os de lransportes;", inicio := 5197, fim := 5247, linhaInicio := 175, linhaFim := 175, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "V - Ampliar. equipar e manter 05 senn\x1fs de orientaqao e Jiscaliza9do", inicio := 7047, fim := 7115, linhaInicio := 253, linhaFim := 253, ponteiroJson := "" }]
theorem inc_dup_99d5223fadf80723 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_99d5223fadf80723_evidencias (BrLaw.todosDuplicados [500, 600, 1100, 1200, 1300, 1600, 400, 500, 1000, 1100] [500, 1100] = true) := by decide +kernel

-- LO 226/1998 | nao_verificada | Inciso duplicado em Art. 10: II, III
def inc_dup_b97b02ffed73629c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:1998-07-07;226", sourceId := 277382972909, snapshot := "txt/277382972909.txt", sha256 := "03772d6e15c5079ed97ead48305ab1b8ba251dd2773eb8fe401ff5803ad154a4", trechoExato := "II - superior, em cursa de Licenciatura de gradu3y3o plena, corn habilital;30", inicio := 6506, fim := 6583, linhaInicio := 194, linhaFim := 194, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:1998-07-07;226", sourceId := 277382972909, snapshot := "txt/277382972909.txt", sha256 := "03772d6e15c5079ed97ead48305ab1b8ba251dd2773eb8fe401ff5803ad154a4", trechoExato := "II - cargo e a vaga no quadro correspondente ao conjunto dos devercs,", inicio := 7839, fim := 7908, linhaInicio := 223, linhaFim := 223, ponteiroJson := "" }]
theorem inc_dup_b97b02ffed73629c : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_b97b02ffed73629c_evidencias (BrLaw.todosDuplicados [200, 300, 200, 300, 400] [200, 300] = true) := by decide +kernel

end BrLaw.Achados.Mer
