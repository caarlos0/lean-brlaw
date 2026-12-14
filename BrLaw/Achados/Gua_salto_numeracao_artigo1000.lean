import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1890/2014 | nao_verificada | Salto na numeração de artigos: Art. 34 seguido de Art. 36
def salto_art_82714b1d483260ad_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-06-30;1890", sourceId := 124, snapshot := "txt/124.txt", sha256 := "12ee9ad832163ef06f02fdebe8ed1fe75f715a70b62518fd95135be6c3089ef5", trechoExato := "Art. 34. O Fundo Municipal de Cultura e de Proteção ao Patrimônio Cultural - FMCPAC se", inicio := 27456, fim := 27542, linhaInicio := 650, linhaFim := 650, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-06-30;1890", sourceId := 124, snapshot := "txt/124.txt", sha256 := "12ee9ad832163ef06f02fdebe8ed1fe75f715a70b62518fd95135be6c3089ef5", trechoExato := "Art. 36. O Fundo Municipal de Cultura e de Proteção ao Patrimônio Cultural - FMCPAC", inicio := 29835, fim := 29918, linhaInicio := 706, linhaFim := 706, ponteiroJson := "" }]
theorem salto_art_82714b1d483260ad : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_82714b1d483260ad_evidencias ((BrLaw.saltos [100, 200, 300, 400, 500, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500, 2600, 2700, 2800, 2900, 3000, 3100, 3200, 3300, 3400, 3600, 3800, 3900, 4000, 4100, 4200, 4300, 4400, 4500, 4600, 4700, 4800, 4900, 5000, 5100, 5200, 5300, 5400, 5600, 5700, 5800, 5900, 6000, 6100, 6200, 6300, 6400, 6500, 6600, 6800, 7000, 7100, 7200, 7300, 7400, 7500, 7600, 7700, 7800, 7900, 8000, 8100, 8200, 8300, 8400, 8500, 8600, 8700, 8800, 8900, 9000, 9100, 9200, 9300, 9400, 9500, 9600, 9900, 10000, 10100, 10200, 10300, 10400, 10600, 10700, 10800, 10900, 11000, 11100, 11200, 11300, 11400, 11500]).contains (3400, 3600) = true) := by decide +kernel

end BrLaw.Achados.Gua
