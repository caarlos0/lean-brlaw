import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tecnica

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 13/2018 | verificada_no_kernel | Art. 1: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_387f21d80e389a42_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "txt/255.txt", sha256 := "f6d93fd25a26b68fa8cdb0142d8345eeaa15e02255911e85fcf7d1ffd0217864", trechoExato := "Art. 1 1. Consrdcrar-se-á r.ago qualquer cargo da N{esa, quando:", inicio := 11637, fim := 11701, linhaInicio := 211, linhaFim := 211, ponteiroJson := "" }
def fmt_art_387f21d80e389a42_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2018-12-14;13", sourceId := 255, snapshot := "catalog.json?source_id=255", sha256 := "8391aedb1cd87e4142d88d98d60775c99211ee46ac3e45e173c03995baaae31b", trechoExato := "\"data\":\"2018-12-14\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_387f21d80e389a42 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_387f21d80e389a42_cabecalho fmt_art_387f21d80e389a42_sancao 1 true false 20181214 := by decide +kernel

-- DL 111/2023 | verificada_no_kernel | Art.2: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_59501ae10861bdbf_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2023-12-05;111", sourceId := 409, snapshot := "txt/409.txt", sha256 := "b766040393645e3f7360a1114b9c7cff34572ff236981b18f2fd449ce7571718", trechoExato := "Art.2 Este Decreto Legislativo entra em vigor na data de sua publicagio oficial.", inicio := 670, fim := 750, linhaInicio := 16, linhaFim := 16, ponteiroJson := "" }
def fmt_art_59501ae10861bdbf_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2023-12-05;111", sourceId := 409, snapshot := "catalog.json?source_id=409", sha256 := "e883a87beb94484c60790c0d719c425787058041ac043df2ab478fd651319538", trechoExato := "\"data\":\"2023-12-05\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_59501ae10861bdbf : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_59501ae10861bdbf_cabecalho fmt_art_59501ae10861bdbf_sancao 2 true false 20231205 := by decide +kernel

-- DL 18/2019 | verificada_no_kernel | Art. 1.: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_6f7cf52367fdcf56_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2019-11-06;18", sourceId := 282, snapshot := "txt/282.txt", sha256 := "a5f7ec0617a4bfb864d9871015bfcc856ddafaf490fb47f9e261ad9ea9015470", trechoExato := "Art. 1.\" Outorga o f'ítulo de Honra ao Médto ao senhor Soldado QPN{ 1-0 Daniel", inicio := 714, fim := 792, linhaInicio := 20, linhaFim := 20, ponteiroJson := "" }
def fmt_art_6f7cf52367fdcf56_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2019-11-06;18", sourceId := 282, snapshot := "catalog.json?source_id=282", sha256 := "5a02c8405424c9964523f2b901d21ece367ee7b47acbfb9a83f31fe7b30538ae", trechoExato := "\"data\":\"2019-11-06\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_6f7cf52367fdcf56 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_6f7cf52367fdcf56_cabecalho fmt_art_6f7cf52367fdcf56_sancao 1 true false 20191106 := by decide +kernel

-- DL 158/2024 | verificada_no_kernel | Art. 1.: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º
def fmt_art_8cc38cd8ff38c9e6_cabecalho : BrLaw.Evidencia.FonteTrecho := { papel := "artigo_formatacao", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-12-17;158", sourceId := 468, snapshot := "txt/468.txt", sha256 := "c8044835ac284709e5c589d5a1354946ade470ae0a1a3be6c7ba643875034ad2", trechoExato := "Art. 1.\" Este Decreto Legislativo       e aprova o Parecer Pr6vio no 36, de2024 da Segurrda", inicio := 18680, fim := 18771, linhaInicio := 363, linhaFim := 363, ponteiroJson := "" }
def fmt_art_8cc38cd8ff38c9e6_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-12-17;158", sourceId := 468, snapshot := "catalog.json?source_id=468", sha256 := "3de50e7b4beaa00a100d33e0ebdbd06c781c20e51c3472cc64a5d497a84717d5", trechoExato := "\"data\":\"2024-12-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem fmt_art_8cc38cd8ff38c9e6 : BrLaw.Evidencia.ArtigoFormatacaoLC95Confere fmt_art_8cc38cd8ff38c9e6_cabecalho fmt_art_8cc38cd8ff38c9e6_sancao 1 true false 20241217 := by decide +kernel

end BrLaw.Achados.Cac
