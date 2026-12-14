import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tributario

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- LC 139/2026 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=itbi): publicação 2026-02-25, efeitos 2026-02-25 (CF/88 art. 150, III)
def ant_trib_8019a8a3f0a3e3ff_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei.complementar:2026-02-25;139", sourceId := 528, snapshot := "txt/528.txt", sha256 := "f23a6bea79ab7d5e346cd9688ac578abf92ad79d5562535575f7a37c87407f8a", trechoExato := "Art. 2º Alteram-se o caput e os 88 1º, 2º e 3º do art. 252 da Lei Complementar\nnº 1, de 28 de dezembro de 2001, que passam a vigorar com a seguinte redação:\n“Art. 252. A base de cálculo do ITBI é o valor do bem ou direito transmitido em", inicio := 1379, fim := 1615, linhaInicio := 47, linhaFim := 49, ponteiroJson := "" }
def ant_trib_8019a8a3f0a3e3ff_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei.complementar:2026-02-25;139", sourceId := 528, snapshot := "txt/528.txt", sha256 := "f23a6bea79ab7d5e346cd9688ac578abf92ad79d5562535575f7a37c87407f8a", trechoExato := "Esta Lei Complementar entra em vigor na data de sua publicação.", inicio := 4594, fim := 4657, linhaInicio := 119, linhaFim := 119, ponteiroJson := "" }
def ant_trib_8019a8a3f0a3e3ff_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:lei.complementar:2026-02-25;139", sourceId := 528, snapshot := "catalog.json?source_id=528", sha256 := "37caf90f08fd5043517f29cf795f575c109500f1f68b72c1b57fe84e0ea58599", trechoExato := "\"data\":\"2026-02-25\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem ant_trib_8019a8a3f0a3e3ff : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_8019a8a3f0a3e3ff_tributo ant_trib_8019a8a3f0a3e3ff_vigencia ant_trib_8019a8a3f0a3e3ff_publicacao ⟨BrLaw.Regras.Data.mk 2026 2 25, BrLaw.Regras.Data.mk 2026 2 25, .itbi, true⟩ := by decide +kernel

end BrLaw.Achados.Cac
