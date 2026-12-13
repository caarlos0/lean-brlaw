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

-- LC 43/2013 | verificada_no_kernel | Inciso duplicado em Art. 31, § 2º: VII
def inc_dup_b370de4f37d78394_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2013-12-18;43", sourceId := 1012, snapshot := "txt/1012.txt", sha256 := "3b8ec462d6b64376404c62ffa7b030469d797ecf4cce2233c2c6a2064833c5db", trechoExato := "VII - os valores aferidos no mercado imobiliário;\n        VII - outros dados informativos tecnicamente reconhecidos.", inicio := 36260, fim := 36376, linhaInicio := 580, linhaFim := 581, ponteiroJson := "" }
theorem inc_dup_b370de4f37d78394 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b370de4f37d78394_evidencia .inciso [700] := by decide +kernel

-- LC 43/2013 | verificada_no_kernel | Inciso duplicado em Art. 173: II
def inc_dup_ba332e73693c35ec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2013-12-18;43", sourceId := 1012, snapshot := "txt/1012.txt", sha256 := "3b8ec462d6b64376404c62ffa7b030469d797ecf4cce2233c2c6a2064833c5db", trechoExato := "II – Serviços em logradouros públicos e em prédios;\n       II – Serviços de Cemitérios;", inicio := 145958, fim := 146045, linhaInicio := 2405, linhaFim := 2406, ponteiroJson := "" }
theorem inc_dup_ba332e73693c35ec : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_ba332e73693c35ec_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Ero
