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
def ant_trib_d6a143614355533c_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2025-09-24;85", sourceId := 846, snapshot := "txt/846.txt", sha256 := "913cfe9dcb36d9f24f6bd399e2a8656027447574423a5491946b8217d9bc23ef", trechoExato := "TABELA DE COBRANÇA DA TAXA PE LICENÇA PARA LOCALIZAÇÃO E/OU", inicio := 1193, fim := 1252, linhaInicio := 33, linhaFim := 33, ponteiroJson := "" }
def ant_trib_d6a143614355533c_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2025-09-24;85", sourceId := 846, snapshot := "txt/846.txt", sha256 := "913cfe9dcb36d9f24f6bd399e2a8656027447574423a5491946b8217d9bc23ef", trechoExato := "Esta Lei entra em vigor na data de sua publicação.", inicio := 831, fim := 881, linhaInicio := 22, linhaFim := 22, ponteiroJson := "" }
def ant_trib_d6a143614355533c_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei.complementar:2025-09-24;85", sourceId := 846, snapshot := "catalog.json?source_id=846", sha256 := "b3eaf3ba75ed1f7c23f5413a02e6f9a2e48cec45fe63193c792492549633b8dc", trechoExato := "\"data\":\"2025-09-24\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem ant_trib_d6a143614355533c : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_d6a143614355533c_tributo ant_trib_d6a143614355533c_vigencia ant_trib_d6a143614355533c_publicacao ⟨BrLaw.Regras.Data.mk 2025 9 24, BrLaw.Regras.Data.mk 2025 9 24, .taxa, true⟩ := by decide +kernel

end BrLaw.Achados.Ero
