import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tributario

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LC 1/2017 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=issqn): publicação 2017-10-03, efeitos 2017-10-03 (CF/88 art. 150, III)
def ant_trib_0db0f5351ddbd37d_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2017-10-02;1", sourceId := 291, snapshot := "txt/291.txt", sha256 := "561e36201bc5bcaa2a70c2030bccd3c9d667521c4a0981234db95986a1592fba", trechoExato := "§ 6º O vencimento do Imposto Sobre Serviços de Qualquer Natureza se dará \nno dia 10 (dez) do mês subsequente ao mês em que ocorreu o fato gerador, as fontes pagadoras, ao \nefetuarem a retenção do imposto, após a imediata emissão do respectivo recibo ao prestador, deverão", inicio := 5622, fim := 5893, linhaInicio := 114, linhaFim := 116, ponteiroJson := "" }
def ant_trib_0db0f5351ddbd37d_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2017-10-02;1", sourceId := 291, snapshot := "txt/291.txt", sha256 := "561e36201bc5bcaa2a70c2030bccd3c9d667521c4a0981234db95986a1592fba", trechoExato := "Esta Lei Complementar entra em vigor na data de sua publicação.", inicio := 7771, fim := 7834, linhaInicio := 158, linhaFim := 158, ponteiroJson := "" }
def ant_trib_0db0f5351ddbd37d_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2017-10-02;1", sourceId := 291, snapshot := "catalog.json?source_id=291", sha256 := "1bf64228cebfb77049ac593eb84dbb98bd39b29bb3405ad267ceb36e9ae249df", trechoExato := "\"data_publicacao\":\"2017-10-03\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem ant_trib_0db0f5351ddbd37d : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_0db0f5351ddbd37d_tributo ant_trib_0db0f5351ddbd37d_vigencia ant_trib_0db0f5351ddbd37d_publicacao ⟨BrLaw.Regras.Data.mk 2017 10 3, BrLaw.Regras.Data.mk 2017 10 3, .issqn, true⟩ := by decide +kernel

end BrLaw.Achados.Gua
