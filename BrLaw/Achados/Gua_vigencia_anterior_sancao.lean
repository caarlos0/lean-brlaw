import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LC 1/2011 | verificada_no_kernel | Vigência fixa (20110101) anterior à sanção no catálogo (20110223) e à assinatura no texto (20110223), sem retroatividade expressa
def vig_ant_1d2340e91cbabb34_evidencia_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2011-02-23;1", sourceId := 1965, snapshot := "txt/1965.txt", sha256 := "890207b5d263f37bbe83f9d9036cec56b29e22c5575c6cb3fa6a05122ee913a7", trechoExato := "Esta Lei entrará em vigor em 1º de janeiro de 2011.", inicio := 2191, fim := 2242, linhaInicio := 22, linhaFim := 22, ponteiroJson := "" }
def vig_ant_1d2340e91cbabb34_evidencia_assinatura : BrLaw.Evidencia.FonteTrecho := { papel := "data_assinatura_texto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2011-02-23;1", sourceId := 1965, snapshot := "txt/1965.txt", sha256 := "890207b5d263f37bbe83f9d9036cec56b29e22c5575c6cb3fa6a05122ee913a7", trechoExato := "Gabinete do Prefeito Municipal de Guaíra - Pr., em 23 de fevereiro de 2011.", inicio := 2243, fim := 2318, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }
def vig_ant_1d2340e91cbabb34_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "data_sancao_catalogo", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2011-02-23;1", sourceId := 1965, snapshot := "catalog.json?source_id=1965", sha256 := "302517aca85260fac0f5d908c6c4562c2b33090827214bac1a0752c7ebb9dca1", trechoExato := "\"data\":\"2011-02-23\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vig_ant_1d2340e91cbabb34 : BrLaw.Evidencia.VigenciaAnteriorSancaoExtraidaConfere vig_ant_1d2340e91cbabb34_evidencia_vigencia vig_ant_1d2340e91cbabb34_evidencia_assinatura vig_ant_1d2340e91cbabb34_evidencia_sancao ⟨20110101, 20110223, 20110223, false⟩ := by decide +kernel

-- LO 2284/2023 | verificada_no_kernel | Vigência fixa (20230501) anterior à sanção no catálogo (20230601) e à assinatura no texto (20230601), sem retroatividade expressa
def vig_ant_b7be6af656d52b0f_evidencia_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2023-06-01;2284", sourceId := 173, snapshot := "txt/173.txt", sha256 := "73de90040697e254a569cc09596a44227133f4a0c7cd05d9f0c96f8667c04d97", trechoExato := "Esta Lei entra em vigor em 1º de maio de 2023.", inicio := 2103, fim := 2149, linhaInicio := 14, linhaFim := 14, ponteiroJson := "" }
def vig_ant_b7be6af656d52b0f_evidencia_assinatura : BrLaw.Evidencia.FonteTrecho := { papel := "data_assinatura_texto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2023-06-01;2284", sourceId := 173, snapshot := "txt/173.txt", sha256 := "73de90040697e254a569cc09596a44227133f4a0c7cd05d9f0c96f8667c04d97", trechoExato := "Gabinete do Prefeito Municipal de Guaíra, Estado do Paraná, em 1º de junho de 2023.", inicio := 2150, fim := 2233, linhaInicio := 15, linhaFim := 15, ponteiroJson := "" }
def vig_ant_b7be6af656d52b0f_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "data_sancao_catalogo", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2023-06-01;2284", sourceId := 173, snapshot := "catalog.json?source_id=173", sha256 := "bfb5338d087d610c7eca4b3df6c4023aad41b124d65de716676080f3d954e032", trechoExato := "\"data\":\"2023-06-01\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vig_ant_b7be6af656d52b0f : BrLaw.Evidencia.VigenciaAnteriorSancaoExtraidaConfere vig_ant_b7be6af656d52b0f_evidencia_vigencia vig_ant_b7be6af656d52b0f_evidencia_assinatura vig_ant_b7be6af656d52b0f_evidencia_sancao ⟨20230501, 20230601, 20230601, false⟩ := by decide +kernel

-- LO 975/1992 | verificada_no_kernel | Vigência fixa (19920101) anterior à sanção no catálogo (19921228) e à assinatura no texto (19921228), sem retroatividade expressa
def vig_ant_c30fac6148a66905_evidencia_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1992-12-28;975", sourceId := 1837, snapshot := "txt/1837.txt", sha256 := "049cc27c0e29ef2218f61f459371dd34ef7a1b67f3d68c6f3a38add0be2646ed", trechoExato := "Esta lei entrará em vigor no dia 1º de janeiro de 1992.", inicio := 709, fim := 764, linhaInicio := 6, linhaFim := 6, ponteiroJson := "" }
def vig_ant_c30fac6148a66905_evidencia_assinatura : BrLaw.Evidencia.FonteTrecho := { papel := "data_assinatura_texto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1992-12-28;975", sourceId := 1837, snapshot := "txt/1837.txt", sha256 := "049cc27c0e29ef2218f61f459371dd34ef7a1b67f3d68c6f3a38add0be2646ed", trechoExato := "Paço Municipal de Guaíra, em 28 de dezembro de 1992.", inicio := 765, fim := 817, linhaInicio := 7, linhaFim := 7, ponteiroJson := "" }
def vig_ant_c30fac6148a66905_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "data_sancao_catalogo", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:1992-12-28;975", sourceId := 1837, snapshot := "catalog.json?source_id=1837", sha256 := "c618cb3ef5c3b0049879b8fd14181c9642c55226d409516f69fccb48cb1e5e0a", trechoExato := "\"data\":\"1992-12-28\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vig_ant_c30fac6148a66905 : BrLaw.Evidencia.VigenciaAnteriorSancaoExtraidaConfere vig_ant_c30fac6148a66905_evidencia_vigencia vig_ant_c30fac6148a66905_evidencia_assinatura vig_ant_c30fac6148a66905_evidencia_sancao ⟨19920101, 19921228, 19921228, false⟩ := by decide +kernel

end BrLaw.Achados.Gua
