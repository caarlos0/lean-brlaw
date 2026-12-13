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

-- LO 1203/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de IV
def salto_inc_32c540abc9ce5e08_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2013-03-01;1203", sourceId := 1099198294492, snapshot := "txt/1099198294492.txt", sha256 := "8dd795c08d94f1b51758dc24e8c2fd4b7131502d4f58a5f229864e18499e5d88", trechoExato := "I - manicure e pedicure;\n11 - corte de cabelo e penteados;\n111 - depilaçM;\nIV - massagem relaxante;", inicio := 905, fim := 1004, linhaInicio := 19, linhaFim := 22, ponteiroJson := "" }
theorem salto_inc_32c540abc9ce5e08 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_32c540abc9ce5e08_evidencia .inciso 100 400 := by decide +kernel

-- LO 263/1999 | nao_verificada | Salto na numeração de incisos em Art. 18: II seguido de IV
def salto_inc_695147d1cfcd1d46_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:1999-07-06;263", sourceId := 714359714300, snapshot := "txt/714359714300.txt", sha256 := "a4f35f7098021c6b42be8e8df0f2abb5b6fe8a6f56821a0226a4560dcc48b80c", trechoExato := "II - Ministrar cursos de treinamento para melhorar a qualidade dos", inicio := 13155, fim := 13221, linhaInicio := 304, linhaFim := 304, ponteiroJson := "" }, { papel := "inciso_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:1999-07-06;263", sourceId := 714359714300, snapshot := "txt/714359714300.txt", sha256 := "a4f35f7098021c6b42be8e8df0f2abb5b6fe8a6f56821a0226a4560dcc48b80c", trechoExato := "IV - Alocar recursos financeiros para o educando, viabžlizando e exigindo", inicio := 13372, fim := 13445, linhaInicio := 308, linhaFim := 308, ponteiroJson := "" }]
theorem salto_inc_695147d1cfcd1d46 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_inc_695147d1cfcd1d46_evidencias ((BrLaw.saltos [100, 200, 400, 500, 600, 700, 800, 900]).contains (200, 400) = true) := by decide +kernel

end BrLaw.Achados.Mer
