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

-- PRT 426/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: II seguido de IV
def salto_inc_3c43606ab98bac90_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2014-12-10;426", sourceId := 1937114573, snapshot := "txt/1937114573.txt", sha256 := "a218371606555c91559b503cc5aa6fcfddd4f98f967ac82ebe4627002850debd", trechoExato := "II - CLAUDECIR PILATTI, período de 10 a 13 de\ndezembro de 2014, totalizando 03 (três) diárias\n\nIV - DIRCEU ANDERLE, período de 10 a 13 de dezembro", inicio := 864, fim := 1010, linhaInicio := 28, linhaFim := 31, ponteiroJson := "" }
theorem salto_inc_3c43606ab98bac90 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3c43606ab98bac90_evidencia .inciso 200 400 := by decide +kernel

-- PRT 432/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: II seguido de IV
def salto_inc_5a89af6b656ac9ce_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2014-12-17;432", sourceId := 1055607253, snapshot := "txt/1055607253.txt", sha256 := "839fb23640879d7315c4469ceac307a8b6a5b340990ca880f758c0a55b6f9bea", trechoExato := "II — Gilberto Maehler, período de 17 a 19 de dezembro de 2014,\n\ntotalizando 03 (três) diárias; e,\nIV — João Valério Specht, período de 17 a 19 de dezembro de 2014,", inicio := 887, fim := 1050, linhaInicio := 26, linhaFim := 29, ponteiroJson := "" }
theorem salto_inc_5a89af6b656ac9ce : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5a89af6b656ac9ce_evidencia .inciso 200 400 := by decide +kernel

-- PRT 11/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: II seguido de IV
def salto_inc_ab2830f07e8f859b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2014-04-22;11", sourceId := 303044114, snapshot := "txt/303044114.txt", sha256 := "8b5178b9d9e3b05668bb9b03a79d8fd06f3689b44c9f0d4d11fb04f58f3e7b6c", trechoExato := "II - Alberto Mareco, período de 23 a 26 de Abril de 2014, totalizando 03\n\n(três) diárias; e,\nIV - Odete Cristina Perez Mareco, período de 23 a 26 de abril de 2014,", inicio := 975, fim := 1138, linhaInicio := 29, linhaFim := 32, ponteiroJson := "" }
theorem salto_inc_ab2830f07e8f859b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ab2830f07e8f859b_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Pbg
