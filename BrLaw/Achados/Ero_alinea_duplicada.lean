import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3633/2026 | nao_verificada | Alínea duplicada em Art. 2, inciso VI: a), b), c), d)
def ali_dup_124a69caa01b8f4d_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-08;3633", sourceId := 910, snapshot := "txt/910.txt", sha256 := "20b1efe7d0c8c8137796dbed570786c7d691943cfa23094334686b9ce36dd403", trechoExato := "a)", inicio := 5849, fim := 5851, linhaInicio := 96, linhaFim := 96, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-08;3633", sourceId := 910, snapshot := "txt/910.txt", sha256 := "20b1efe7d0c8c8137796dbed570786c7d691943cfa23094334686b9ce36dd403", trechoExato := "a) Estar em dia com o Cadastro de Produtores Rurais - CAD - PRO;", inicio := 6371, fim := 6435, linhaInicio := 110, linhaFim := 110, ponteiroJson := "" }]
theorem ali_dup_124a69caa01b8f4d : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_124a69caa01b8f4d_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 100, 200, 300, 400, 500, 600] [100, 200, 300, 400] = true) := by decide +kernel

-- LO 3643/2026 | nao_verificada | Alínea duplicada em Art. 30, inciso III: a), b), c), d)
def ali_dup_4426d6853d0de346_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-17;3643", sourceId := 921, snapshot := "txt/921.txt", sha256 := "7d2bf5cf1c83b4d1dded9cb86c3bbfc74710207dc79ca1bec8aee20af293288f", trechoExato := "a) construção de barracões e similares, destinados à concessão e", inicio := 39991, fim := 40055, linhaInicio := 667, linhaFim := 667, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-17;3643", sourceId := 921, snapshot := "txt/921.txt", sha256 := "7d2bf5cf1c83b4d1dded9cb86c3bbfc74710207dc79ca1bec8aee20af293288f", trechoExato := "a) Documento de constituição da empresa;", inicio := 40648, fim := 40688, linhaInicio := 679, linhaFim := 679, ponteiroJson := "" }]
theorem ali_dup_4426d6853d0de346 : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_4426d6853d0de346_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 100, 200, 300, 400] [100, 200, 300, 400] = true) := by decide +kernel

end BrLaw.Achados.Ero
