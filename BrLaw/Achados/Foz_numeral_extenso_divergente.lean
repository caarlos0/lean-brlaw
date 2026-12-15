import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- ELO 44/2016 | verificada_no_kernel | Valor numérico (0,50%) diverge do valor por extenso (0,60%)
def num_extenso_91a4c4d3a913ee7f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:emenda.lei.organica:2016-02-15;44", sourceId := 3855, snapshot := "txt/3855.txt", sha256 := "db538543653679dfc59335af5920a7c5312a4c40bd5dd743a09255a3652f3b57", trechoExato := "0,5%\n(seis décimos por cento)", inicio := 3691, fim := 3720, linhaInicio := 84, linhaFim := 85, ponteiroJson := "" }
theorem num_extenso_91a4c4d3a913ee7f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_91a4c4d3a913ee7f_evidencia none .centesimosPercentuais 50 60 := by decide +kernel

-- LO 4630/2018 | verificada_no_kernel | Valor numérico (0,03%) diverge do valor por extenso (0,30%)
def num_extenso_92fda59181798367_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-07-16;4630", sourceId := 11, snapshot := "txt/11.txt", sha256 := "d1ebd37d19e264a19ac8cab600a8e8c87f0912ba248454977b5cc089488c9938", trechoExato := "0,03%\n      (zero vírgula três por cento)", inicio := 15690, fim := 15731, linhaInicio := 300, linhaFim := 301, ponteiroJson := "" }
theorem num_extenso_92fda59181798367 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_92fda59181798367_evidencia none .centesimosPercentuais 3 30 := by decide +kernel

-- LC 310/2019 | verificada_no_kernel | Valor numérico (80,00%) diverge do valor por extenso (90,00%)
def num_extenso_cbf2de9fc464669e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2019-07-12;310", sourceId := 361, snapshot := "txt/361.txt", sha256 := "ca46cc73e52b24b197d5325b61decf74ae707a9264f7f354d3756ba4447607ab", trechoExato := "80% (noventa por cento)", inicio := 1573, fim := 1596, linhaInicio := 42, linhaFim := 42, ponteiroJson := "" }
theorem num_extenso_cbf2de9fc464669e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_cbf2de9fc464669e_evidencia none .centesimosPercentuais 8000 9000 := by decide +kernel

-- LC 156/2010 | verificada_no_kernel | Valor numérico (19,00%) diverge do valor por extenso (1,00%)
def num_extenso_ff6e8e77ce521146_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2010-09-27;156", sourceId := 3713, snapshot := "txt/3713.txt", sha256 := "340963f52183859f9d4d74b7369e896fe2aa6d58ee8e10fbea2f0be7240ba3ec", trechoExato := "19% (um por\ncento)", inicio := 2224, fim := 2242, linhaInicio := 53, linhaFim := 54, ponteiroJson := "" }
theorem num_extenso_ff6e8e77ce521146 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_ff6e8e77ce521146_evidencia none .centesimosPercentuais 1900 100 := by decide +kernel

end BrLaw.Achados.Foz
