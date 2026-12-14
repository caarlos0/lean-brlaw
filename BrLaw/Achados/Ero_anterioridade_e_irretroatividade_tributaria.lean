import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tributario

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LC 85/2025 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=taxa): publicação 2025-09-24, efeitos 2025-09-24 (CF/88 art. 150, III)
def ant_trib_6537e02eedc1c96e_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2025-09-24;85", sourceId := 846, snapshot := "txt/846.txt", sha256 := "46aa1242a96d7381fd5ca41a5665b93323735a821a5e44a6dfde1a1f39e53e6f", trechoExato := "TABELA DE COBRANÇA DA TAXA PE LICENÇA PARA LOCALIZAÇÃO E/OU", inicio := 1776, fim := 1835, linhaInicio := 49, linhaFim := 49, ponteiroJson := "" }
def ant_trib_6537e02eedc1c96e_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2025-09-24;85", sourceId := 846, snapshot := "txt/846.txt", sha256 := "46aa1242a96d7381fd5ca41a5665b93323735a821a5e44a6dfde1a1f39e53e6f", trechoExato := "Esta Lei entra em vigor na data de sua publicação.", inicio := 1170, fim := 1220, linhaInicio := 29, linhaFim := 29, ponteiroJson := "" }
def ant_trib_6537e02eedc1c96e_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2025-09-24;85", sourceId := 846, snapshot := "catalog.json?source_id=846", sha256 := "b3eaf3ba75ed1f7c23f5413a02e6f9a2e48cec45fe63193c792492549633b8dc", trechoExato := "\"data\":\"2025-09-24\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem ant_trib_6537e02eedc1c96e : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_6537e02eedc1c96e_tributo ant_trib_6537e02eedc1c96e_vigencia ant_trib_6537e02eedc1c96e_publicacao ⟨BrLaw.Regras.Data.mk 2025 9 24, BrLaw.Regras.Data.mk 2025 9 24, .taxa, true⟩ := by decide +kernel

-- LC 86/2026 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=contribuicao): publicação 2026-08-19, efeitos 2026-08-19 (CF/88 art. 150, III)
def ant_trib_df5d18a840683221_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2026-08-19;86", sourceId := 941, snapshot := "txt/941.txt", sha256 := "362944aa4c7add72cc44072733631ffa5e9d15b0f26cd835ef78024e13b70848", trechoExato := "Art. 194. Fica instituída no Município de Entre Rios do Oeste a Contribuição para o Custeio, a\nExpansão e a Melhoria do Serviço de Iluminação Pública e de Sistemas de Monitoramento para\nSegurança e Preservação de Logradouros Públicos — COSIP, nos termos do art. 149-A da Constituição", inicio := 1053, fim := 1336, linhaInicio := 23, linhaFim := 25, ponteiroJson := "" }
def ant_trib_df5d18a840683221_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2026-08-19;86", sourceId := 941, snapshot := "txt/941.txt", sha256 := "362944aa4c7add72cc44072733631ffa5e9d15b0f26cd835ef78024e13b70848", trechoExato := "Esta Lei entra em vigor na data de sua publicação.", inicio := 5161, fim := 5211, linhaInicio := 84, linhaFim := 84, ponteiroJson := "" }
def ant_trib_df5d18a840683221_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2026-08-19;86", sourceId := 941, snapshot := "catalog.json?source_id=941", sha256 := "b449846d7aca95582187b1ab926e36b06d897e1cd51c9dc92b5a198072aef956", trechoExato := "\"data_publicacao\":\"2026-08-19\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem ant_trib_df5d18a840683221 : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_df5d18a840683221_tributo ant_trib_df5d18a840683221_vigencia ant_trib_df5d18a840683221_publicacao ⟨BrLaw.Regras.Data.mk 2026 8 19, BrLaw.Regras.Data.mk 2026 8 19, .contribuicao, true⟩ := by decide +kernel

end BrLaw.Achados.Ero
