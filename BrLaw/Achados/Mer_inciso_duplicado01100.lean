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

-- LO 1322/2014 | nao_verificada | Inciso duplicado em Art. 10: I, IV, V, VI, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII, XVIII, XIX, XX, XXI, XXII
def inc_dup_0e26c434076e1e0c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-10-29;1322", sourceId := 740520370046, snapshot := "txt/740520370046.txt", sha256 := "7ec843c7629a2b150b187cd9fb2e2211e7e146993cd4290bd2fed7a316b433d3", trechoExato := "I - Departamento de Assistência a Saúde;", inicio := 1846, fim := 1886, linhaInicio := 29, linhaFim := 29, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-10-29;1322", sourceId := 740520370046, snapshot := "txt/740520370046.txt", sha256 := "7ec843c7629a2b150b187cd9fb2e2211e7e146993cd4290bd2fed7a316b433d3", trechoExato := "I - prestar suporte técnico administrativo ao Conselho Municipal de Saúde, bem", inicio := 2083, fim := 2161, linhaInicio := 35, linhaFim := 35, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-10-29;1322", sourceId := 740520370046, snapshot := "txt/740520370046.txt", sha256 := "7ec843c7629a2b150b187cd9fb2e2211e7e146993cd4290bd2fed7a316b433d3", trechoExato := "I - desenvolver atividades relacionadasl com a exeCUl(80 de programas de", inicio := 4747, fim := 4819, linhaInicio := 73, linhaFim := 73, ponteiroJson := "" }, { papel := "inciso_duplicado_4", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-10-29;1322", sourceId := 740520370046, snapshot := "txt/740520370046.txt", sha256 := "7ec843c7629a2b150b187cd9fb2e2211e7e146993cd4290bd2fed7a316b433d3", trechoExato := "I - atuar na formulac;:ao da eslralegia e no controle da execuyao da politica", inicio := 7258, fim := 7335, linhaInicio := 115, linhaFim := 115, ponteiroJson := "" }]
theorem inc_dup_0e26c434076e1e0c : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_0e26c434076e1e0c_evidencias (BrLaw.todosDuplicados [100, 100, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 100, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 100, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300] [100, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200] = true) := by decide +kernel

end BrLaw.Achados.Mer
