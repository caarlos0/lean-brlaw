import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3302/2025 | verificada_no_kernel | Valor numérico (R$ 68.310,00) diverge do valor por extenso (R$ 88.310,00)
def num_extenso_174ffde3b8fa49c6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-05-05;3302", sourceId := 57, snapshot := "txt/57.txt", sha256 := "cf2f568e351d9c8eceb52c46188b05477ddb16da14e39dcc9c05329cb9b2077c", trechoExato := "R$ 68.310,00 (oitenta e oito mil trezentos e dez reais)", inicio := 5396, fim := 5451, linhaInicio := 113, linhaFim := 113, ponteiroJson := "" }
theorem num_extenso_174ffde3b8fa49c6 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_174ffde3b8fa49c6_evidencia none (.centavos .brl) 6831000 8831000 := by decide +kernel

-- LO 3099/2023 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_26bde787216db486_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-06-11;3099", sourceId := 786, snapshot := "txt/786.txt", sha256 := "5357312ab995ec2324d381a411756f58c80994026f4fea3a0f7481a1ad9162e8", trechoExato := "70%\n(sessenta por cento)", inicio := 23677, fim := 23701, linhaInicio := 631, linhaFim := 632, ponteiroJson := "" }
theorem num_extenso_26bde787216db486 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_26bde787216db486_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 3097/2023 | verificada_no_kernel | Valor numérico (R$ 108.573,19) diverge do valor por extenso (R$ 106.573,19)
def num_extenso_3dbf74e061f7559f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-06-22;3097", sourceId := 784, snapshot := "txt/784.txt", sha256 := "f4419e3fe06d19045fa681aa464fdfdd752994b22e0e7714240e84aa0f637fd1", trechoExato := "R$ 108.573,19 (cento e seis mil e quinhentos e setenta\ne três reais e dezenove centavos)", inicio := 7522, fim := 7610, linhaInicio := 134, linhaFim := 135, ponteiroJson := "" }
theorem num_extenso_3dbf74e061f7559f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_3dbf74e061f7559f_evidencia none (.centavos .brl) 10857319 10657319 := by decide +kernel

-- LO 3212/2024 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_72098e232c66d8b7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2024-06-18;3212", sourceId := 426, snapshot := "txt/426.txt", sha256 := "4c1a4aebfbf9af2489a10e639e09e25f9d6238d0c10d460d7f6cc8867aa44d71", trechoExato := "70%\n(sessenta por cento)", inicio := 24780, fim := 24804, linhaInicio := 706, linhaFim := 707, ponteiroJson := "" }
theorem num_extenso_72098e232c66d8b7 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_72098e232c66d8b7_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 3217/2024 | verificada_no_kernel | Valor numérico (R$ 144.432,68) diverge do valor por extenso (R$ 144.132,68)
def num_extenso_a452ec3ac140f203_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2024-07-12;3217", sourceId := 430, snapshot := "txt/430.txt", sha256 := "56b9b4f2943eeb5cbf7efba5729b4ce140d8dcd14bb5737fd7648ff8fd34a641", trechoExato := "R$ 144.432,68 (cento e\nquarenta e quatro mil cento e trinta e dois reais e sessenta e oito centavos)", inicio := 3026, fim := 3126, linhaInicio := 71, linhaFim := 72, ponteiroJson := "" }
theorem num_extenso_a452ec3ac140f203 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a452ec3ac140f203_evidencia none (.centavos .brl) 14443268 14413268 := by decide +kernel

-- LO 2861/2021 | verificada_no_kernel | Valor numérico (R$ 2.600.000,00) diverge do valor por extenso (R$ 9.600.000,00)
def num_extenso_b45df58a37ae854c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2021-05-12;2861", sourceId := 2094, snapshot := "txt/2094.txt", sha256 := "cb0f9b5469012c19d250ba705cef0169e819ac286e29e8b19a7f828f31608654", trechoExato := "R$ 2.600.000,00 (nove milhões e seiscentos mil reais)", inicio := 9359, fim := 9412, linhaInicio := 225, linhaFim := 225, ponteiroJson := "" }
theorem num_extenso_b45df58a37ae854c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_b45df58a37ae854c_evidencia none (.centavos .brl) 260000000 960000000 := by decide +kernel

-- LO 3222/2024 | verificada_no_kernel | Valor numérico (R$ 92.649,16) diverge do valor por extenso (R$ 9.649,16)
def num_extenso_d032c1011139a1ab_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2024-07-14;3222", sourceId := 435, snapshot := "txt/435.txt", sha256 := "1794c4bf7a922e4f4cd21c5a6f020049cfdfd062059ff10484049c0bbb85938a", trechoExato := "R$ 92.649,16 (nove mil seiscentos e quarenta e nove reais e dezesseis\ncentavos)", inicio := 1589, fim := 1668, linhaInicio := 40, linhaFim := 41, ponteiroJson := "" }
theorem num_extenso_d032c1011139a1ab : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d032c1011139a1ab_evidencia none (.centavos .brl) 9264916 964916 := by decide +kernel

-- LO 2933/2022 | verificada_no_kernel | Valor numérico (16,00%) diverge do valor por extenso (10,16%)
def num_extenso_e8efde80861d119f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-01-25;2933", sourceId := 1928, snapshot := "txt/1928.txt", sha256 := "968980a7b8a474f9048d9da65cc4428ef5ab4dbda6da22d696e0019335323bdc", trechoExato := "16% (dez vírgula dezesseis por cento)", inicio := 515, fim := 552, linhaInicio := 4, linhaFim := 4, ponteiroJson := "" }
theorem num_extenso_e8efde80861d119f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_e8efde80861d119f_evidencia none .centesimosPercentuais 1600 1016 := by decide +kernel

end BrLaw.Achados.Sth
