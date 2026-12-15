import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Pbg

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Pbg

-- PRT 426/2014 | verificada_no_kernel | Inciso duplicado em Art. 1: II
def inc_dup_0451fbabb4fd148d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2014-12-10;426", sourceId := 1937114573, snapshot := "txt/1937114573.txt", sha256 := "a218371606555c91559b503cc5aa6fcfddd4f98f967ac82ebe4627002850debd", trechoExato := "II - ADILSON MANHABOSCO, período de 10 a 13 de\ndezembro de 2014, totalizando 03 (três) diárias;\n\nII - CLAUDECIR PILATTI, período de 10 a 13 de", inicio := 767, fim := 909, linhaInicio := 25, linhaFim := 28, ponteiroJson := "" }
theorem inc_dup_0451fbabb4fd148d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_0451fbabb4fd148d_evidencia .inciso [200] := by decide +kernel

-- PRT 11/2014 | verificada_no_kernel | Inciso duplicado em Art. 1: II
def inc_dup_0cb2328023b4f299_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2014-04-22;11", sourceId := 303044114, snapshot := "txt/303044114.txt", sha256 := "8b5178b9d9e3b05668bb9b03a79d8fd06f3689b44c9f0d4d11fb04f58f3e7b6c", trechoExato := "II - Pedro Luiz Hinkel, período de 23 a 25 de Abril de 2014, totalizando\n\n03 (três) diárias;\nII - Alberto Mareco, período de 23 a 26 de Abril de 2014, totalizando 03", inicio := 882, fim := 1047, linhaInicio := 26, linhaFim := 29, ponteiroJson := "" }
theorem inc_dup_0cb2328023b4f299 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_0cb2328023b4f299_evidencia .inciso [200] := by decide +kernel

-- PRT 13/2014 | verificada_no_kernel | Inciso duplicado em Art. 10: II
def inc_dup_2ebcfd9896341e93_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2014-05-14;13", sourceId := 1246373844, snapshot := "txt/1246373844.txt", sha256 := "b048aff9eb981dfdbf2a4c49ad05afe38496f0c67a56c0ec8bf22f2bfdb05721", trechoExato := "II- ADILSON MANHABOSCO, período de 14 a 17 de maio\nde 2014, totalizando 03 (três) diárias; e,\n\nII - CLAUDECIR PILATTI, período de 14 a 17 de maio", inicio := 1014, fim := 1159, linhaInicio := 33, linhaFim := 36, ponteiroJson := "" }
theorem inc_dup_2ebcfd9896341e93 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2ebcfd9896341e93_evidencia .inciso [200] := by decide +kernel

-- PRT 25/2015 | verificada_no_kernel | Inciso duplicado em Art. 1: II
def inc_dup_9847685a5a94a058_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2015-06-23;25", sourceId := 1673465969, snapshot := "txt/1673465969.txt", sha256 := "87db2b422a16da0edc9eaae54a152f376a499419d60ae968f5eb7c2a2fb4fa26", trechoExato := "II - Dirceu Anderle, período de 23 a 26 de junho de 2015,\ntotalizando 03 (três) diárias; e,\n\nII - Mariano Scharnetzki, período de 23 a 26 de junho", inicio := 868, fim := 1014, linhaInicio := 27, linhaFim := 30, ponteiroJson := "" }
theorem inc_dup_9847685a5a94a058 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_9847685a5a94a058_evidencia .inciso [200] := by decide +kernel

-- PRT 432/2014 | verificada_no_kernel | Inciso duplicado em Art. 1: II
def inc_dup_b188473209309699_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2014-12-17;432", sourceId := 1055607253, snapshot := "txt/1055607253.txt", sha256 := "839fb23640879d7315c4469ceac307a8b6a5b340990ca880f758c0a55b6f9bea", trechoExato := "II — Odete Cristina Perez Mareco, período de 17 a 20 de dezembro de\n\n2014, totalizando 03 (três) diárias;\nII — Gilberto Maehler, período de 17 a 19 de dezembro de 2014,", inicio := 781, fim := 949, linhaInicio := 23, linhaFim := 26, ponteiroJson := "" }
theorem inc_dup_b188473209309699 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b188473209309699_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Pbg
