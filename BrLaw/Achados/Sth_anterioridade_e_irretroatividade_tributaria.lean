import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tributario

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3019/2022 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=taxa): publicação 2022-10-05, efeitos 2022-10-05 (CF/88 art. 150, III)
def ant_trib_4bbc9686e08df75f_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-10-05;3019", sourceId := 2034, snapshot := "txt/2034.txt", sha256 := "0bcc5f3444c78b8994cd0bc5fdcddedcb6e7836f32101b7251ee0c7ccd4fc609", trechoExato := "Art. 1º. Fica instituída a taxa de utilização de espaços públicos, preservação, manutenção ambiental e conservação junto ao Balneário de Santa Helena, e dá outras providências, através da cobrança dos seguintes valores:", inicio := 294, fim := 513, linhaInicio := 4, linhaFim := 4, ponteiroJson := "" }
def ant_trib_4bbc9686e08df75f_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-10-05;3019", sourceId := 2034, snapshot := "txt/2034.txt", sha256 := "0bcc5f3444c78b8994cd0bc5fdcddedcb6e7836f32101b7251ee0c7ccd4fc609", trechoExato := "Esta lei entra em vigor na data de sua publicação, revogadas as disposições em contrário.", inicio := 25239, fim := 25328, linhaInicio := 230, linhaFim := 230, ponteiroJson := "" }
def ant_trib_4bbc9686e08df75f_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-10-05;3019", sourceId := 2034, snapshot := "catalog.json?source_id=2034", sha256 := "cdb2a60180dc1fcc8da861eeeb62291326095423901f046bc45efff454e57167", trechoExato := "\"data\":\"2022-10-05\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem ant_trib_4bbc9686e08df75f : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_4bbc9686e08df75f_tributo ant_trib_4bbc9686e08df75f_vigencia ant_trib_4bbc9686e08df75f_publicacao ⟨BrLaw.Regras.Data.mk 2022 10 5, BrLaw.Regras.Data.mk 2022 10 5, .taxa, true⟩ := by decide +kernel

end BrLaw.Achados.Sth
