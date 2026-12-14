import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tecnica

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2247/2017 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20171110)
def rev_gen_19d7e9d0e7d4a45d_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-11-10;2247", sourceId := 1112, snapshot := "txt/1112.txt", sha256 := "27ecd185869b68d706f6548e258251dca985fdd00ba677f34b44d2df77133199", trechoExato := "revogadas as\n\ndisposições em contrário", inicio := 3036, fim := 3074, linhaInicio := 79, linhaFim := 81, ponteiroJson := "" }
def rev_gen_19d7e9d0e7d4a45d_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-11-10;2247", sourceId := 1112, snapshot := "catalog.json?source_id=1112", sha256 := "7a0df93337b364e1e0ed20dd96ba9155e28e553ca90cfaabf2083482773cc220", trechoExato := "\"data\":\"2017-11-10\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_19d7e9d0e7d4a45d : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_19d7e9d0e7d4a45d_clausula rev_gen_19d7e9d0e7d4a45d_data 20171110 := by decide +kernel

-- LO 3/2016 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20160115)
def rev_gen_216954ddcf0c48c4_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-01-15;3", sourceId := 827, snapshot := "txt/827.txt", sha256 := "e7eaf0582e2dfe4a09b86fde919d0aac2e5c9763436a0f8c239243f1845ad189", trechoExato := "revogadas as disposições em contrário", inicio := 1128, fim := 1165, linhaInicio := 28, linhaFim := 28, ponteiroJson := "" }
def rev_gen_216954ddcf0c48c4_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-01-15;3", sourceId := 827, snapshot := "catalog.json?source_id=827", sha256 := "a19396396605dc994309e0c0be7435d8f9f0789be0082a05f1b06a151f4f443f", trechoExato := "\"data\":\"2016-01-15\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_216954ddcf0c48c4 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_216954ddcf0c48c4_clausula rev_gen_216954ddcf0c48c4_data 20160115 := by decide +kernel

-- LO 2187/2014 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20141229)
def rev_gen_31dafed24447637f_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-12-29;2187", sourceId := 375, snapshot := "txt/375.txt", sha256 := "579dec19dd7ae47290450e615da9d45f0a0bb92ecf3d79c4eb480aac6b6ce22b", trechoExato := "revogadas as disposições em contrário", inicio := 43830, fim := 43867, linhaInicio := 764, linhaFim := 764, ponteiroJson := "" }
def rev_gen_31dafed24447637f_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-12-29;2187", sourceId := 375, snapshot := "catalog.json?source_id=375", sha256 := "646ae1274f30d52d537ed8ea0b68ad451b03132eb96a3ba53b7ab28b6daa5577", trechoExato := "\"data\":\"2014-12-29\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_31dafed24447637f : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_31dafed24447637f_clausula rev_gen_31dafed24447637f_data 20141229 := by decide +kernel

-- LO 2210/2015 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20150916)
def rev_gen_3e98863d839117b2_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2015-09-16;2210", sourceId := 700, snapshot := "txt/700.txt", sha256 := "96b778a516707c26705e8535dccf32b72abe9d8976edb3f7ad536d42f41e3dcd", trechoExato := "revogadas as disposições em contrário", inicio := 13061, fim := 13098, linhaInicio := 252, linhaFim := 252, ponteiroJson := "" }
def rev_gen_3e98863d839117b2_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2015-09-16;2210", sourceId := 700, snapshot := "catalog.json?source_id=700", sha256 := "3ad1fc3590cdd9944b6405e270a955ec06954eec36265d340430e6606e58cfe3", trechoExato := "\"data\":\"2015-09-16\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_3e98863d839117b2 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_3e98863d839117b2_clausula rev_gen_3e98863d839117b2_data 20150916 := by decide +kernel

-- LO 1/2010 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20100107)
def rev_gen_44e27d9f2396e15d_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2010-01-07;1", sourceId := 1329, snapshot := "txt/1329.txt", sha256 := "be2eeecbb1892e2355407197d2a0981b0c0b4928605948f10706680a2a1008a5", trechoExato := "revogadas as disposições em contrário", inicio := 9541, fim := 9578, linhaInicio := 165, linhaFim := 165, ponteiroJson := "" }
def rev_gen_44e27d9f2396e15d_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2010-01-07;1", sourceId := 1329, snapshot := "catalog.json?source_id=1329", sha256 := "e515d07459bc4860cb0cebc5ee36d1935c2ab526a5bf04204e353254212c387e", trechoExato := "\"data\":\"2010-01-07\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_44e27d9f2396e15d : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_44e27d9f2396e15d_clausula rev_gen_44e27d9f2396e15d_data 20100107 := by decide +kernel

-- LO 2190/2015 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20150317)
def rev_gen_60124361154ca1fc_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2015-03-17;2190", sourceId := 543, snapshot := "txt/543.txt", sha256 := "235db8cd66934b08eede0321b0538da78d21d84816e4536a9bbd8deb8958f7b9", trechoExato := "revogadas as\ndisposições em contrário", inicio := 1443, fim := 1480, linhaInicio := 30, linhaFim := 31, ponteiroJson := "" }
def rev_gen_60124361154ca1fc_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2015-03-17;2190", sourceId := 543, snapshot := "catalog.json?source_id=543", sha256 := "d24836f14a82798f6055186202dfbc0f9886203cf9da6fb0329d53b9de58f0d7", trechoExato := "\"data\":\"2015-03-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_60124361154ca1fc : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_60124361154ca1fc_clausula rev_gen_60124361154ca1fc_data 20150317 := by decide +kernel

-- LO 147/2016 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20161215)
def rev_gen_7302ba9854c8dff4_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-12-15;147", sourceId := 972, snapshot := "txt/972.txt", sha256 := "564992df019f8466015b06e3d3a1695beb0d421e630cb5f8802bcf637a5e19d6", trechoExato := "revogadas as\ndisposições em contrário", inicio := 6626, fim := 6663, linhaInicio := 114, linhaFim := 115, ponteiroJson := "" }
def rev_gen_7302ba9854c8dff4_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-12-15;147", sourceId := 972, snapshot := "catalog.json?source_id=972", sha256 := "078f32331bd29ed6509603e86baac50e448ea8981d2604bcafd1f22f93298a35", trechoExato := "\"data\":\"2016-12-15\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_7302ba9854c8dff4 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_7302ba9854c8dff4_clausula rev_gen_7302ba9854c8dff4_data 20161215 := by decide +kernel

-- LC 18/2016 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20160308)
def rev_gen_cde1679cbe4bec15_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-03-08;18", sourceId := 784, snapshot := "txt/784.txt", sha256 := "60f8dd99fb5f761c3adc5351bcb10ad4669766ba9a850e8e6172a7fb21ce5152", trechoExato := "revogadas as disposições em contrário", inicio := 2977, fim := 3014, linhaInicio := 65, linhaFim := 65, ponteiroJson := "" }
def rev_gen_cde1679cbe4bec15_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-03-08;18", sourceId := 784, snapshot := "catalog.json?source_id=784", sha256 := "f72b2440a1de4488b4f7b33da0671a6e3d871cddc831bdc6fb2601a11553dfcd", trechoExato := "\"data\":\"2016-03-08\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_cde1679cbe4bec15 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_cde1679cbe4bec15_clausula rev_gen_cde1679cbe4bec15_data 20160308 := by decide +kernel

end BrLaw.Achados.Tol
