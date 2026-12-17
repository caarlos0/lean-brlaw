import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 137/2021 | verificada_no_kernel | Valor numérico (R$ 32.504,48) diverge do valor por extenso (R$ 133.000,00)
def num_extenso_02efb770e63e8c4f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-07-26;137", sourceId := 3193934, snapshot := "txt/3193934.txt", sha256 := "167f13391b4aecff1e28f5ddb1e87d8f6c0239841926807762a00899f90a21d9", trechoExato := "R$ 32.504,48 (cento e trinta e três mil reais)", inicio := 3747, fim := 3793, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }
theorem num_extenso_02efb770e63e8c4f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_02efb770e63e8c4f_evidencia none (.centavos .brl) 3250448 13300000 := by decide +kernel

-- DEC 223/2023 | verificada_no_kernel | Valor numérico (R$ 7.557,55) diverge do valor por extenso (R$ 7.550,55)
def num_extenso_045fc27cf9b6fd89_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-10-30;223", sourceId := 5270673, snapshot := "txt/5270673.txt", sha256 := "1103d0c82b798d31140f835bc3ff4508ea839053c8852ce82c87a956723305fb", trechoExato := "R$ 7.557,55 (sete mil e quinhentos e cinquenta reais e cinquenta e cinco centavos)", inicio := 1286, fim := 1368, linhaInicio := 26, linhaFim := 26, ponteiroJson := "" }
theorem num_extenso_045fc27cf9b6fd89 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_045fc27cf9b6fd89_evidencia none (.centavos .brl) 755755 755055 := by decide +kernel

-- DEC 64/2019 | verificada_no_kernel | Valor numérico (R$ 112.500,00) diverge do valor por extenso (R$ 100.000,00)
def num_extenso_06801b7c20392fd2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-05-10;64", sourceId := 2041067, snapshot := "txt/2041067.txt", sha256 := "76118dd5a0a8e66f11cfa8b6579f803e8f5aae3b2da9ccf66698fcc24029227a", trechoExato := "R$ 112.500,00 (cem mil reais)", inicio := 1636, fim := 1665, linhaInicio := 7, linhaFim := 7, ponteiroJson := "" }
theorem num_extenso_06801b7c20392fd2 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_06801b7c20392fd2_evidencia none (.centavos .brl) 11250000 10000000 := by decide +kernel

-- DEC 198/2022 | verificada_no_kernel | Valor numérico (R$ 240.000,00) diverge do valor por extenso (R$ 140.000,00)
def num_extenso_0714b1dcffff3321_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-09-21;198", sourceId := 4198357, snapshot := "txt/4198357.txt", sha256 := "7140d81f1ac49633eca2093cb61ec6159a182f264a72419183cff0d03ab48e5b", trechoExato := "R$ 240.000,00 (cento e quarenta mil reais)", inicio := 543, fim := 585, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_0714b1dcffff3321 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_0714b1dcffff3321_evidencia none (.centavos .brl) 24000000 14000000 := by decide +kernel

-- DEC 284/2023 | verificada_no_kernel | Valor numérico (R$ 20.000,00) diverge do valor por extenso (R$ 16.123,40)
def num_extenso_07f5dae4d5aff5fd_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-12-18;284", sourceId := 5439704, snapshot := "txt/5439704.txt", sha256 := "b1f56e588319cea086b3a19ec9a37be7338f00e0a72207767e0f4a213c136dc7", trechoExato := "R$ 20.000,00 (dezesseis mil, cento e vinte e três reais e quarenta centavos)", inicio := 1676, fim := 1752, linhaInicio := 44, linhaFim := 44, ponteiroJson := "" }
theorem num_extenso_07f5dae4d5aff5fd : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_07f5dae4d5aff5fd_evidencia none (.centavos .brl) 2000000 1612340 := by decide +kernel

-- DEC 234/2021 | verificada_no_kernel | Valor numérico (R$ 42.000,00) diverge do valor por extenso (R$ 40.000,00)
def num_extenso_0b7914ca941a55b0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-11-17;234", sourceId := 3450552, snapshot := "txt/3450552.txt", sha256 := "e2ad4b6c110f50abfca9689e9b25d3b8227f5d07a559d51240e15dc89340ad7c", trechoExato := "R$ 42.000,00 (quarenta mil reais)", inicio := 495, fim := 528, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_0b7914ca941a55b0 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_0b7914ca941a55b0_evidencia none (.centavos .brl) 4200000 4000000 := by decide +kernel

-- DEC 110/2018 | verificada_no_kernel | Valor numérico (R$ 160.000,00) diverge do valor por extenso (R$ 156.800,00)
def num_extenso_0d7232952dfa81d5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2018-06-20;110", sourceId := 1664823, snapshot := "txt/1664823.txt", sha256 := "7acd82ba06c1aaae129c18489cbdf95bb8f32d6f9c26376bddc0a66822d600e2", trechoExato := "R$ 160.000,00 (cento e cinquenta e seis mil e oitocentos reais)", inicio := 2373, fim := 2436, linhaInicio := 8, linhaFim := 8, ponteiroJson := "" }
theorem num_extenso_0d7232952dfa81d5 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_0d7232952dfa81d5_evidencia none (.centavos .brl) 16000000 15680000 := by decide +kernel

-- DEC 128/2019 | verificada_no_kernel | Valor numérico (R$ 40.000,00) diverge do valor por extenso (R$ 25.000,00)
def num_extenso_101837440407d004_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-09-03;128", sourceId := 2180168, snapshot := "txt/2180168.txt", sha256 := "b435962e297f9258c5318ee80ab86f3b00557de014a1f19cbbdfe4e46488527e", trechoExato := "R$ 40.000,00 (vinte e cinco mil reais)", inicio := 2481, fim := 2519, linhaInicio := 10, linhaFim := 10, ponteiroJson := "" }
theorem num_extenso_101837440407d004 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_101837440407d004_evidencia none (.centavos .brl) 4000000 2500000 := by decide +kernel

-- DEC 234/2021 | verificada_no_kernel | Valor numérico (R$ 42.000,00) diverge do valor por extenso (R$ 40.000,00)
def num_extenso_107c3e2434cb4eed_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-11-17;234", sourceId := 3450552, snapshot := "txt/3450552.txt", sha256 := "e2ad4b6c110f50abfca9689e9b25d3b8227f5d07a559d51240e15dc89340ad7c", trechoExato := "R$ 42.000,00 (quarenta mil reais)", inicio := 1847, fim := 1880, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }
theorem num_extenso_107c3e2434cb4eed : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_107c3e2434cb4eed_evidencia none (.centavos .brl) 4200000 4000000 := by decide +kernel

-- DEC 234/2020 | verificada_no_kernel | Valor numérico (R$ 40.000,00) diverge do valor por extenso (R$ 35.000,00)
def num_extenso_15393a23d4ffbd95_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2020-12-04;234", sourceId := 2777065, snapshot := "txt/2777065.txt", sha256 := "5fe57fabeac295fdaefa658ddbf1690a2cdd72feda026b8efdf5d2bd78ac7a1a", trechoExato := "R$ 40.000,00 (trinta e cinco mil reais)", inicio := 1901, fim := 1940, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }
theorem num_extenso_15393a23d4ffbd95 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_15393a23d4ffbd95_evidencia none (.centavos .brl) 4000000 3500000 := by decide +kernel

-- DEC 111/2026 | verificada_no_kernel | Valor numérico (R$ 98.000,00) diverge do valor por extenso (R$ 90.000,00)
def num_extenso_15e129996b55c8ec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-08-25;111", sourceId := 8648394, snapshot := "txt/8648394.txt", sha256 := "2aed3f67cde9781afa0ee70e555272d15f3d5f6b3e09749d280b4751faa1b6aa", trechoExato := "R$ 98.000,00 (noventa mil reais)", inicio := 2367, fim := 2399, linhaInicio := 39, linhaFim := 39, ponteiroJson := "" }
theorem num_extenso_15e129996b55c8ec : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_15e129996b55c8ec_evidencia none (.centavos .brl) 9800000 9000000 := by decide +kernel

-- DEC 144/2021 | verificada_no_kernel | Valor numérico (R$ 12.501,90) diverge do valor por extenso (R$ 10.000,00)
def num_extenso_15f0c1ced594a03f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-08-10;144", sourceId := 3227799, snapshot := "txt/3227799.txt", sha256 := "f077a0406ea38bbaef94b1703467f790afa57ab707cb5d46ba846f3ac16c9477", trechoExato := "R$ 12.501,90 (dez mil reais)", inicio := 1782, fim := 1810, linhaInicio := 14, linhaFim := 14, ponteiroJson := "" }
theorem num_extenso_15f0c1ced594a03f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_15f0c1ced594a03f_evidencia none (.centavos .brl) 1250190 1000000 := by decide +kernel

-- DEC 183/2025 | verificada_no_kernel | Valor numérico (R$ 10.000,00) diverge do valor por extenso (R$ 10,00)
def num_extenso_255b0cf1cd55ca3c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-12-11;183", sourceId := 7825513, snapshot := "txt/7825513.txt", sha256 := "583544db54d46a79f77dad513ad79f479b720520dc13d98e344712fe0d544652", trechoExato := "R$ 10.000,00 (dez reais)", inicio := 1466, fim := 1490, linhaInicio := 37, linhaFim := 37, ponteiroJson := "" }
theorem num_extenso_255b0cf1cd55ca3c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_255b0cf1cd55ca3c_evidencia none (.centavos .brl) 1000000 1000 := by decide +kernel

-- DEC 130/2024 | verificada_no_kernel | Valor numérico (R$ 10.000,00) diverge do valor por extenso (R$ 10.500,00)
def num_extenso_2679d01df380a9de_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2024-07-10;130", sourceId := 6179328, snapshot := "txt/6179328.txt", sha256 := "3478c541622a33a350889534d7d40de7dfe44704daecf666d4b4e58cb032ada7", trechoExato := "R$ 10.000,00 (dez mil e quinhentos reais)", inicio := 1138, fim := 1179, linhaInicio := 26, linhaFim := 26, ponteiroJson := "" }
theorem num_extenso_2679d01df380a9de : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_2679d01df380a9de_evidencia none (.centavos .brl) 1000000 1050000 := by decide +kernel

-- DEC 65/2022 | verificada_no_kernel | Valor numérico (R$ 1.125,35) diverge do valor por extenso (R$ 1.135,35)
def num_extenso_27b5e762b8632185_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-03-16;65", sourceId := 3698825, snapshot := "txt/3698825.txt", sha256 := "a50a4d06620b25215b00860b19660da1bf6174805a4ffd941dee3df2fd867152", trechoExato := "R$ 1.125,35 (um mil cento e trinta e cinco reais e trinta e cinco centavos)", inicio := 1024, fim := 1099, linhaInicio := 22, linhaFim := 22, ponteiroJson := "" }
theorem num_extenso_27b5e762b8632185 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_27b5e762b8632185_evidencia none (.centavos .brl) 112535 113535 := by decide +kernel

-- DEC 62/2026 | verificada_no_kernel | Valor numérico (R$ 15.000,00) diverge do valor por extenso (R$ 211.000,00)
def num_extenso_2996e774f44779d3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-04-30;62", sourceId := 8271682, snapshot := "txt/8271682.txt", sha256 := "3715849705a149262fc3348dfcb3dd4031b988c08e731ba6ea51f732c95cb9b6", trechoExato := "R$ 15.000,00 (duzentos e onze mil reais)", inicio := 3065, fim := 3105, linhaInicio := 47, linhaFim := 47, ponteiroJson := "" }
theorem num_extenso_2996e774f44779d3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_2996e774f44779d3_evidencia none (.centavos .brl) 1500000 21100000 := by decide +kernel

-- DEC 16/2024 | verificada_no_kernel | Valor numérico (R$ 500.000,00) diverge do valor por extenso (R$ 200.000,00)
def num_extenso_2a5a34760ccccf49_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2024-01-29;16", sourceId := 5555755, snapshot := "txt/5555755.txt", sha256 := "bdd4e278eaa1101d0e5e408d1f60ba40fab71a3a151bbeedb7a067cdec4b97c6", trechoExato := "R$ 500.000,00 (duzentos mil reais)", inicio := 1073, fim := 1107, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }
theorem num_extenso_2a5a34760ccccf49 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_2a5a34760ccccf49_evidencia none (.centavos .brl) 50000000 20000000 := by decide +kernel

-- DEC 260/2021 | verificada_no_kernel | Valor numérico (R$ 50.000,00) diverge do valor por extenso (R$ 50.100,00)
def num_extenso_2fbd1e7717afdae7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-12-01;260", sourceId := 3484872, snapshot := "txt/3484872.txt", sha256 := "297f2e0ceef39d47175cebe7fdd300cc3f7f00b1b13c4f0cc5b566d1198b4c92", trechoExato := "R$ 50.000,00 (cinquenta mil e cem reais)", inicio := 494, fim := 534, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_2fbd1e7717afdae7 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_2fbd1e7717afdae7_evidencia none (.centavos .brl) 5000000 5010000 := by decide +kernel

-- DEC 156/2023 | verificada_no_kernel | Valor numérico (R$ 18.000,00) diverge do valor por extenso (R$ 3.000,00)
def num_extenso_33a69fb81845ff11_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-08-28;156", sourceId := 5098789, snapshot := "txt/5098789.txt", sha256 := "a449fc92e2a527e5322ca49d99e83d3fd7767cd642cf0e686ae95ef4f7b7c138", trechoExato := "R$ 18.000,00 (três mil reais)", inicio := 1476, fim := 1505, linhaInicio := 24, linhaFim := 24, ponteiroJson := "" }
theorem num_extenso_33a69fb81845ff11 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_33a69fb81845ff11_evidencia none (.centavos .brl) 1800000 300000 := by decide +kernel

-- DEC 123/2022 | verificada_no_kernel | Valor numérico (R$ 10.000,00) diverge do valor por extenso (R$ 195.000,00)
def num_extenso_3427133f3c3129ce_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-05-31;123", sourceId := 3949270, snapshot := "txt/3949270.txt", sha256 := "7e6fbadd63cf9df35fdbeeb7969e26095a2f849bccb39c43d300edbe9d6524ed", trechoExato := "R$ 10.000,00 (cento e noventa e cinco mil reais)", inicio := 1005, fim := 1053, linhaInicio := 22, linhaFim := 22, ponteiroJson := "" }
theorem num_extenso_3427133f3c3129ce : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_3427133f3c3129ce_evidencia none (.centavos .brl) 1000000 19500000 := by decide +kernel

-- DEC 170/2020 | verificada_no_kernel | Valor numérico (R$ 4.000,00) diverge do valor por extenso (R$ 3.800,00)
def num_extenso_3b5f745c37ad91f8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2020-09-22;170", sourceId := 2668411, snapshot := "txt/2668411.txt", sha256 := "ff5321d2b108f2fd3a46075265adefe363478946a68c90a6ea16e589c180cd28", trechoExato := "R$ 4.000,00 (três mil e oitocentos reais)", inicio := 2147, fim := 2188, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }
theorem num_extenso_3b5f745c37ad91f8 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_3b5f745c37ad91f8_evidencia none (.centavos .brl) 400000 380000 := by decide +kernel

-- DEC 160/2019 | verificada_no_kernel | Valor numérico (R$ 31.200,00) diverge do valor por extenso (R$ 11.200,00)
def num_extenso_4553a2d461fa8b3b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-10-24;160", sourceId := 2218927, snapshot := "txt/2218927.txt", sha256 := "0541e37a37c612d4d743cd1bd2fa357876f40814e69f16d0111ef6de0cdaf886", trechoExato := "R$ 31.200,00 (onze mil e duzentos reais)", inicio := 2829, fim := 2869, linhaInicio := 7, linhaFim := 7, ponteiroJson := "" }
theorem num_extenso_4553a2d461fa8b3b : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4553a2d461fa8b3b_evidencia none (.centavos .brl) 3120000 1120000 := by decide +kernel

-- DEC 151/2020 | verificada_no_kernel | Valor numérico (R$ 125.000,00) diverge do valor por extenso (R$ 125,00)
def num_extenso_49b916cc0d7a67e5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2020-08-17;151", sourceId := 2614942, snapshot := "txt/2614942.txt", sha256 := "8083c33d787b1270640cceba3117194e5e732a547fa8a45e3b12172e4a598dc3", trechoExato := "R$ 125.000,00 (cento e vinte e cinco reais)", inicio := 1620, fim := 1663, linhaInicio := 8, linhaFim := 8, ponteiroJson := "" }
theorem num_extenso_49b916cc0d7a67e5 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_49b916cc0d7a67e5_evidencia none (.centavos .brl) 12500000 12500 := by decide +kernel

-- DEC 133/2022 | verificada_no_kernel | Valor numérico (R$ 100.000,00) diverge do valor por extenso (R$ 43.000,00)
def num_extenso_4f6c4831b6bbd7b3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-06-08;133", sourceId := 3977232, snapshot := "txt/3977232.txt", sha256 := "5ad5577e2fbd80e06580d71450167e86995e542ed623ed3c2abdfd611cd3152c", trechoExato := "R$ 100.000,00 (quarenta e três mil reais)", inicio := 1075, fim := 1116, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }
theorem num_extenso_4f6c4831b6bbd7b3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4f6c4831b6bbd7b3_evidencia none (.centavos .brl) 10000000 4300000 := by decide +kernel

-- DEC 118/2019 | verificada_no_kernel | Valor numérico (R$ 17.000,00) diverge do valor por extenso (R$ 17,00)
def num_extenso_5341d2d609a2df8c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-08-21;118", sourceId := 2139037, snapshot := "txt/2139037.txt", sha256 := "938404062ad6cfe071b8b9085176eddba9882ec22665923565add14f5aae990d", trechoExato := "R$ 17.000,00 (dezessete reais)", inicio := 2110, fim := 2140, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }
theorem num_extenso_5341d2d609a2df8c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5341d2d609a2df8c_evidencia none (.centavos .brl) 1700000 1700 := by decide +kernel

-- DEC 170/2025 | verificada_no_kernel | Valor numérico (R$ 14.149,92) diverge do valor por extenso (R$ 4.552,56)
def num_extenso_5897fb12f5d380a9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-11-24;170", sourceId := 7768206, snapshot := "txt/7768206.txt", sha256 := "7692a24f8dc6bcc6b57091be837a1fc3ba98e1519f62ac3d093a2163a58b484a", trechoExato := "R$ 14.149,92 (quatro mil, quinhentos e cinquenta e dois reais e cinquenta e seis centavos)", inicio := 6899, fim := 6989, linhaInicio := 127, linhaFim := 127, ponteiroJson := "" }
theorem num_extenso_5897fb12f5d380a9 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5897fb12f5d380a9_evidencia none (.centavos .brl) 1414992 455256 := by decide +kernel

-- DEC 65/2022 | verificada_no_kernel | Valor numérico (R$ 1.125,35) diverge do valor por extenso (R$ 1.135,35)
def num_extenso_5caf76d56c4c9bac_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-03-16;65", sourceId := 3698825, snapshot := "txt/3698825.txt", sha256 := "a50a4d06620b25215b00860b19660da1bf6174805a4ffd941dee3df2fd867152", trechoExato := "R$ 1.125,35 (um mil cento e trinta e cinco reais e trinta e cinco centavos)", inicio := 1720, fim := 1795, linhaInicio := 24, linhaFim := 24, ponteiroJson := "" }
theorem num_extenso_5caf76d56c4c9bac : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5caf76d56c4c9bac_evidencia none (.centavos .brl) 112535 113535 := by decide +kernel

-- DEC 115/2022 | verificada_no_kernel | Valor numérico (R$ 1.700,00) diverge do valor por extenso (R$ 30.000,00)
def num_extenso_5f4153e42ae45f69_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-05-24;115", sourceId := 3933573, snapshot := "txt/3933573.txt", sha256 := "0576466db3e1bd8e7cd3ec6df1234b893eb314f06caba575b1f3333539e64e95", trechoExato := "R$ 1.700,00 (trinta mil reais)", inicio := 494, fim := 524, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_5f4153e42ae45f69 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5f4153e42ae45f69_evidencia none (.centavos .brl) 170000 3000000 := by decide +kernel

-- DEC 176/2021 | verificada_no_kernel | Valor numérico (R$ 25.000,00) diverge do valor por extenso (R$ 160.000,00)
def num_extenso_658c4b6bcc206d14_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-09-21;176", sourceId := 3307713, snapshot := "txt/3307713.txt", sha256 := "9221fb6dc7af92f0e4cd3447b9a057344397cce84e7f029f9da81a5174590bcb", trechoExato := "R$ 25.000,00 (cento e sessenta mil reais)", inicio := 495, fim := 536, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_658c4b6bcc206d14 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_658c4b6bcc206d14_evidencia none (.centavos .brl) 2500000 16000000 := by decide +kernel

-- DEC 106/2023 | verificada_no_kernel | Valor numérico (R$ 75.000,00) diverge do valor por extenso (R$ 25.000,00)
def num_extenso_6b9dbc1f479694e8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-06-27;106", sourceId := 4917148, snapshot := "txt/4917148.txt", sha256 := "55c9eaf213792ef1fa2511e960a733ca890e4999ed1ca907db6b4eb71ed0d535", trechoExato := "R$ 75.000,00 (vinte e cinco mil reais)", inicio := 1216, fim := 1254, linhaInicio := 31, linhaFim := 31, ponteiroJson := "" }
theorem num_extenso_6b9dbc1f479694e8 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_6b9dbc1f479694e8_evidencia none (.centavos .brl) 7500000 2500000 := by decide +kernel

-- DEC 184/2020 | verificada_no_kernel | Valor numérico (R$ 15.350,00) diverge do valor por extenso (R$ 15.360,00)
def num_extenso_6c653015c1612d00_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-12-02;184", sourceId := 2300130, snapshot := "txt/2300130.txt", sha256 := "02c8b5a7678a0c8583845916310f2a8ceadbd9753360c34eb7bdf8259b0231f2", trechoExato := "R$ 15.350,00 (quinze mil trezentos e sessenta reais)", inicio := 3359, fim := 3411, linhaInicio := 7, linhaFim := 7, ponteiroJson := "" }
theorem num_extenso_6c653015c1612d00 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_6c653015c1612d00_evidencia none (.centavos .brl) 1535000 1536000 := by decide +kernel

-- DEC 136/2020 | verificada_no_kernel | Valor numérico (R$ 5.000,00) diverge do valor por extenso (R$ 2.000,00)
def num_extenso_73cbcff87c3ac3d3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2020-08-12;136", sourceId := 2610510, snapshot := "txt/2610510.txt", sha256 := "26529045cdb4596953705ef5746e16e26c491cf5555df821346c2c210ce46d76", trechoExato := "R$ 5.000,00 (dois mil reais)", inicio := 1420, fim := 1448, linhaInicio := 7, linhaFim := 7, ponteiroJson := "" }
theorem num_extenso_73cbcff87c3ac3d3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_73cbcff87c3ac3d3_evidencia none (.centavos .brl) 500000 200000 := by decide +kernel

-- DEC 26/2024 | verificada_no_kernel | Valor numérico (R$ 157.500.000,00) diverge do valor por extenso (R$ 157.500,00)
def num_extenso_831eca49c9d72e76_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2024-02-15;26", sourceId := 5622613, snapshot := "txt/5622613.txt", sha256 := "28c1c789240a5fa81e9709272021aab781c09a5c1ff44b31065d505cadffad24", trechoExato := "R$ 157.500.000,00 (cento e cinquenta e sete mil e quinhentos reais)", inicio := 2145, fim := 2212, linhaInicio := 56, linhaFim := 56, ponteiroJson := "" }
theorem num_extenso_831eca49c9d72e76 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_831eca49c9d72e76_evidencia none (.centavos .brl) 15750000000 15750000 := by decide +kernel

-- LO 1841/2018 | verificada_no_kernel | Valor numérico (R$ 1.092.864,00) diverge do valor por extenso (R$ 1.864.000,00)
def num_extenso_8602f6144f9a3777_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2018-11-20;1841", sourceId := 1806038, snapshot := "txt/1806038.txt", sha256 := "57902068b1694d6dc02386327ec42344287fb063552685f78b1215ecd475ef8c", trechoExato := "R$ 1.092.864,00 (um milhão e oitocentos e sessenta e quatro mil reais)", inicio := 778, fim := 848, linhaInicio := 8, linhaFim := 8, ponteiroJson := "" }
theorem num_extenso_8602f6144f9a3777 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_8602f6144f9a3777_evidencia none (.centavos .brl) 109286400 186400000 := by decide +kernel

-- LO 1865/2019 | verificada_no_kernel | Valor numérico (R$ 17.000,00) diverge do valor por extenso (R$ 17,00)
def num_extenso_87a2cc5ce73bfb2a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2019-08-21;1865", sourceId := 2131377, snapshot := "txt/2131377.txt", sha256 := "7f1898d19675c5f95aa00c7f5c438cd610caf1e6d53aff10aebae9bb5dcbf783", trechoExato := "R$ 17.000,00 (dezessete reais)", inicio := 3992, fim := 4022, linhaInicio := 73, linhaFim := 73, ponteiroJson := "" }
theorem num_extenso_87a2cc5ce73bfb2a : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_87a2cc5ce73bfb2a_evidencia none (.centavos .brl) 1700000 1700 := by decide +kernel

-- DEC 166/2025 | verificada_no_kernel | Valor numérico (R$ 4.000,00) diverge do valor por extenso (R$ 10.000,00)
def num_extenso_8e848973cb500c78_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-11-11;166", sourceId := 7740147, snapshot := "txt/7740147.txt", sha256 := "9eb4aebf9e73aef5233bc7bd65e3967f4c4b58b2ba430ddc6142ceedb76be897", trechoExato := "R$ 4.000,00 (dez mil reais)", inicio := 2384, fim := 2411, linhaInicio := 63, linhaFim := 63, ponteiroJson := "" }
theorem num_extenso_8e848973cb500c78 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_8e848973cb500c78_evidencia none (.centavos .brl) 400000 1000000 := by decide +kernel

-- DEC 194/2020 | verificada_no_kernel | Valor numérico (R$ 805.000,00) diverge do valor por extenso (R$ 795,00)
def num_extenso_9aa223d43866a9fe_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2020-10-16;194", sourceId := 2705960, snapshot := "txt/2705960.txt", sha256 := "dff43fcece4aa487b8eba7dc662579749c60234d3a80fd498f534c6763db09bc", trechoExato := "R$ 805.000,00 (setecentos e noventa e cinco reais)", inicio := 533, fim := 583, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_9aa223d43866a9fe : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_9aa223d43866a9fe_evidencia none (.centavos .brl) 80500000 79500 := by decide +kernel

-- DEC 150/2019 | verificada_no_kernel | Valor numérico (R$ 120.000,00) diverge do valor por extenso (R$ 120,00)
def num_extenso_9e3a2b01c3fe66b2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-10-03;150", sourceId := 2197266, snapshot := "txt/2197266.txt", sha256 := "a4e7733cf411172b2731de6e4526657031291d6ec7e9e22322d58fb5825e017c", trechoExato := "R$ 120.000,00 (cento e vinte reais)", inicio := 547, fim := 582, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_9e3a2b01c3fe66b2 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_9e3a2b01c3fe66b2_evidencia none (.centavos .brl) 12000000 12000 := by decide +kernel

-- DEC 270/2023 | verificada_no_kernel | Valor numérico (R$ 3.502,81) diverge do valor por extenso (R$ 158.704,02)
def num_extenso_9edd71749807ce86_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-12-05;270", sourceId := 5397755, snapshot := "txt/5397755.txt", sha256 := "c01090e1a2a56e2a923441bac72420a3bc82900bfe78fe767409ca18409fd251", trechoExato := "R$ 3.502,81 (cento e cinquenta e oito mil e setecentos e quatro reais e dois centavos)", inicio := 589, fim := 675, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_9edd71749807ce86 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_9edd71749807ce86_evidencia none (.centavos .brl) 350281 15870402 := by decide +kernel

-- DEC 73/2023 | verificada_no_kernel | Valor numérico (R$ 10.820,00) diverge do valor por extenso (R$ 16.000,00)
def num_extenso_a0d080a77e830ba5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-05-04;73", sourceId := 4764972, snapshot := "txt/4764972.txt", sha256 := "7bfc700628dab6d0d2a611efbf36e8aa5b8c2453e0bf95513913eab12e705045", trechoExato := "R$ 10.820,00 (dezesseis mil reais)", inicio := 463, fim := 497, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_a0d080a77e830ba5 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a0d080a77e830ba5_evidencia none (.centavos .brl) 1082000 1600000 := by decide +kernel

-- DEC 200/2022 | verificada_no_kernel | Valor numérico (R$ 203.616,00) diverge do valor por extenso (R$ 69.920,00)
def num_extenso_a1b21ec883c855f5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-09-26;200", sourceId := 4210136, snapshot := "txt/4210136.txt", sha256 := "ab3328fcfc5dfb8f0eca1852b2e5a163c96bbe7c8e0e0c1fdfd5f262284e6b11", trechoExato := "R$ 203.616,00 (sessenta e nove mil novecentos e vinte reais)", inicio := 1395, fim := 1455, linhaInicio := 31, linhaFim := 31, ponteiroJson := "" }
theorem num_extenso_a1b21ec883c855f5 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a1b21ec883c855f5_evidencia none (.centavos .brl) 20361600 6992000 := by decide +kernel

-- DEC 64/2024 | verificada_no_kernel | Valor numérico (R$ 555.300,00) diverge do valor por extenso (R$ 553.600,00)
def num_extenso_a42eb41c7ebf2bc2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2024-04-04;64", sourceId := 5830052, snapshot := "txt/5830052.txt", sha256 := "4042bfb70789d888b43aaef51d5c8c1e1f163acfaf864e4acc43b36d042dd410", trechoExato := "R$ 555.300,00 (quinhentos e cinquenta e três mil e seiscentos reais)", inicio := 677, fim := 745, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_a42eb41c7ebf2bc2 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a42eb41c7ebf2bc2_evidencia none (.centavos .brl) 55530000 55360000 := by decide +kernel

-- DEC 160/2021 | verificada_no_kernel | Valor numérico (R$ 50.000,00) diverge do valor por extenso (R$ 40.000,00)
def num_extenso_a671a4a674031ce4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-08-27;160", sourceId := 3260592, snapshot := "txt/3260592.txt", sha256 := "c25ebbbb23f19be08fcb7fe3bcb79125b8925ac5166a2eb31a90f133d64dc2ff", trechoExato := "R$ 50.000,00 (quarenta mil reais)", inicio := 1271, fim := 1304, linhaInicio := 8, linhaFim := 8, ponteiroJson := "" }
theorem num_extenso_a671a4a674031ce4 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a671a4a674031ce4_evidencia none (.centavos .brl) 5000000 4000000 := by decide +kernel

-- DEC 184/2020 | verificada_no_kernel | Valor numérico (R$ 77.950,00) diverge do valor por extenso (R$ 77.050,00)
def num_extenso_ab20e317596604f7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-12-02;184", sourceId := 2300130, snapshot := "txt/2300130.txt", sha256 := "02c8b5a7678a0c8583845916310f2a8ceadbd9753360c34eb7bdf8259b0231f2", trechoExato := "R$ 77.950,00 (setenta e sete mil e cinquenta reais)", inicio := 3489, fim := 3540, linhaInicio := 7, linhaFim := 7, ponteiroJson := "" }
theorem num_extenso_ab20e317596604f7 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_ab20e317596604f7_evidencia none (.centavos .brl) 7795000 7705000 := by decide +kernel

-- DEC 110/2025 | verificada_no_kernel | Valor numérico (R$ 345.000,00) diverge do valor por extenso (R$ 344.000,00)
def num_extenso_af44c96acf7d97df_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-07-31;110", sourceId := 7455451, snapshot := "txt/7455451.txt", sha256 := "4b7e92f3205d50ffa5f19d82381ee784a42e05545330faed1edb468fae00e733", trechoExato := "R$ 345.000,00 (trezentos e quarenta e quatro mil reais)", inicio := 508, fim := 563, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_af44c96acf7d97df : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_af44c96acf7d97df_evidencia none (.centavos .brl) 34500000 34400000 := by decide +kernel

-- DEC 1808/2018 | verificada_no_kernel | Valor numérico (R$ 250.000,00) diverge do valor por extenso (R$ 250,00)
def num_extenso_b0493e93cb3f14ea_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2018-09-05;1808", sourceId := 1748800, snapshot := "txt/1748800.txt", sha256 := "ff5bd6090505e85da1a510d5105a4802a9a84724274c432afb422e4c99e93f62", trechoExato := "R$ 250.000,00 (duzentos e cinquenta reais)", inicio := 1435, fim := 1477, linhaInicio := 8, linhaFim := 8, ponteiroJson := "" }
theorem num_extenso_b0493e93cb3f14ea : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_b0493e93cb3f14ea_evidencia none (.centavos .brl) 25000000 25000 := by decide +kernel

-- DEC 65/2022 | verificada_no_kernel | Valor numérico (R$ 1.125,35) diverge do valor por extenso (R$ 1.135,35)
def num_extenso_b5e733401f91e235_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-03-16;65", sourceId := 3698825, snapshot := "txt/3698825.txt", sha256 := "a50a4d06620b25215b00860b19660da1bf6174805a4ffd941dee3df2fd867152", trechoExato := "R$ 1.125,35 (um mil cento e trinta e cinco reais e trinta e cinco centavos)", inicio := 490, fim := 565, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_b5e733401f91e235 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_b5e733401f91e235_evidencia none (.centavos .brl) 112535 113535 := by decide +kernel

-- DEC 108/2023 | verificada_no_kernel | Valor numérico (R$ 132.000,00) diverge do valor por extenso (R$ 32.000,00)
def num_extenso_babcd4731fdac56f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-07-04;108", sourceId := 4933017, snapshot := "txt/4933017.txt", sha256 := "a49ce971251c2e87c0b50d680da9bd4f4a0c9fa093fac3596493b86abd955e31", trechoExato := "R$ 132.000,00 (trinta e dois mil reais)", inicio := 1607, fim := 1646, linhaInicio := 10, linhaFim := 10, ponteiroJson := "" }
theorem num_extenso_babcd4731fdac56f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_babcd4731fdac56f_evidencia none (.centavos .brl) 13200000 3200000 := by decide +kernel

-- DEC 220/2018 | verificada_no_kernel | Valor numérico (R$ 155.000,00) diverge do valor por extenso (R$ 150.000,00)
def num_extenso_c04becfd71f0067f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2018-11-26;220", sourceId := 1820352, snapshot := "txt/1820352.txt", sha256 := "cbbdae7bb9ef34a2752c8c12e37d563b7bba4f803930d1f3a721100016d5a13d", trechoExato := "R$ 155.000,00 (cento e cinquenta mil reais)", inicio := 4070, fim := 4113, linhaInicio := 9, linhaFim := 9, ponteiroJson := "" }
theorem num_extenso_c04becfd71f0067f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_c04becfd71f0067f_evidencia none (.centavos .brl) 15500000 15000000 := by decide +kernel

-- DEC 177/2022 | verificada_no_kernel | Valor numérico (R$ 25.000,00) diverge do valor por extenso (R$ 20.000,00)
def num_extenso_c6d5b1391af4c864_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-08-24;177", sourceId := 4131414, snapshot := "txt/4131414.txt", sha256 := "2396a9144e127d4eb01c1ab2e34995745ac476325f4fe51d54555847d434649a", trechoExato := "R$ 25.000,00 (vinte mil reais)", inicio := 496, fim := 526, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_c6d5b1391af4c864 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_c6d5b1391af4c864_evidencia none (.centavos .brl) 2500000 2000000 := by decide +kernel

-- LO 1911/2020 | verificada_no_kernel | Valor numérico (60,00%) diverge do valor por extenso (50,00%)
def num_extenso_c7486e70f84a4bee_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2020-12-08;1911", sourceId := 2750098, snapshot := "txt/2750098.txt", sha256 := "fa3690768bc33330646cc2c79e7c471f556db581913fc3dabf6a6b5029d01ab8", trechoExato := "60% (cinquenta por cento)", inicio := 12756, fim := 12781, linhaInicio := 143, linhaFim := 143, ponteiroJson := "" }
theorem num_extenso_c7486e70f84a4bee : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_c7486e70f84a4bee_evidencia none .centesimosPercentuais 6000 5000 := by decide +kernel

-- DEC 166/2025 | verificada_no_kernel | Valor numérico (R$ 35.669,00) diverge do valor por extenso (R$ 30.669,00)
def num_extenso_cfdd0ab692b82c09_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-11-11;166", sourceId := 7740147, snapshot := "txt/7740147.txt", sha256 := "9eb4aebf9e73aef5233bc7bd65e3967f4c4b58b2ba430ddc6142ceedb76be897", trechoExato := "R$ 35.669,00 (trinta mil, seiscentos e sessenta e nove reais)", inicio := 2057, fim := 2118, linhaInicio := 61, linhaFim := 61, ponteiroJson := "" }
theorem num_extenso_cfdd0ab692b82c09 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_cfdd0ab692b82c09_evidencia none (.centavos .brl) 3566900 3066900 := by decide +kernel

-- DEC 12/2023 | verificada_no_kernel | Valor numérico (R$ 77.000,00) diverge do valor por extenso (R$ 77.993,64)
def num_extenso_d1a1f9fa84cd52cb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-01-20;12", sourceId := 4494925, snapshot := "txt/4494925.txt", sha256 := "d365465b19999fefda8fa879655f1c262d14babb77ab77c648e28428b2a1c579", trechoExato := "R$ 77.000,00 (setenta e sete mil novecentos e noventa e três reais e sessenta e quatro centavos)", inicio := 503, fim := 599, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_d1a1f9fa84cd52cb : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d1a1f9fa84cd52cb_evidencia none (.centavos .brl) 7700000 7799364 := by decide +kernel

-- DEC 152/2025 | verificada_no_kernel | Valor numérico (R$ 3.396,77) diverge do valor por extenso (R$ 39.798,91)
def num_extenso_d322355da5e480b8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-10-15;152", sourceId := 7667642, snapshot := "txt/7667642.txt", sha256 := "651a381bf0778552b88b63e027d46213fc0ff74e04ba66c42f572593fff73393", trechoExato := "R$ 3.396,77 (trinta e nove mil, setecentos e noventa e oito reais e noventa e um centavos)", inicio := 12592, fim := 12682, linhaInicio := 213, linhaFim := 213, ponteiroJson := "" }
theorem num_extenso_d322355da5e480b8 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d322355da5e480b8_evidencia none (.centavos .brl) 339677 3979891 := by decide +kernel

-- LO 1970/2022 | verificada_no_kernel | Valor numérico (10,80%) diverge do valor por extenso (5,00%)
def num_extenso_d558d425674788ba_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2022-03-24;1970", sourceId := 3717730, snapshot := "txt/3717730.txt", sha256 := "8498b771266ab324aef0dbd21c1b2fb1ddbeee9b65d46aab921085090f07844c", trechoExato := "10,80% (cinco por cento)", inicio := 625, fim := 649, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_d558d425674788ba : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d558d425674788ba_evidencia none .centesimosPercentuais 1080 500 := by decide +kernel

-- DEC 231/2022 | verificada_no_kernel | Valor numérico (R$ 5.000,00) diverge do valor por extenso (R$ 1.220.000,00)
def num_extenso_dc207d1a5cec2252_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2022-11-04;231", sourceId := 4294589, snapshot := "txt/4294589.txt", sha256 := "bbbc848b61a8ea7c939968ecc39d5e5e94973ed4c39f6c6267f86d2b4864d263", trechoExato := "R$ 5.000,00 (um milhão duzentos e vinte mil reais)", inicio := 498, fim := 548, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_dc207d1a5cec2252 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_dc207d1a5cec2252_evidencia none (.centavos .brl) 500000 122000000 := by decide +kernel

-- DEC 50/2026 | verificada_no_kernel | Valor numérico (R$ 404.000,00) diverge do valor por extenso (R$ 120.000,00)
def num_extenso_e3d85782670ff2a2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-04-13;50", sourceId := 8214881, snapshot := "txt/8214881.txt", sha256 := "c50cb01a3e9ba52cadead4cfe7dadfae28080b6ce70168cc8056251a1cc3a60a", trechoExato := "R$ 404.000,00 (cento e vinte mil reais)", inicio := 500, fim := 539, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_e3d85782670ff2a2 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_e3d85782670ff2a2_evidencia none (.centavos .brl) 40400000 12000000 := by decide +kernel

-- DEC 164/2023 | verificada_no_kernel | Valor numérico (R$ 73.243,00) diverge do valor por extenso (R$ 2.520,00)
def num_extenso_eb270b3143ee20e4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2023-09-01;164", sourceId := 5115274, snapshot := "txt/5115274.txt", sha256 := "abd19c94762a779efc954d1f73205ac1f4c389e5d74b05b0bdfd6ee152de17b3", trechoExato := "R$ 73.243,00 (dois mil e quinhentos e vinte reais)", inicio := 2012, fim := 2062, linhaInicio := 49, linhaFim := 49, ponteiroJson := "" }
theorem num_extenso_eb270b3143ee20e4 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_eb270b3143ee20e4_evidencia none (.centavos .brl) 7324300 252000 := by decide +kernel

-- DEC 141/2019 | verificada_no_kernel | Valor numérico (R$ 133.000,00) diverge do valor por extenso (R$ 132.000,00)
def num_extenso_f99009ca14ccba8a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2019-09-19;141", sourceId := 2180294, snapshot := "txt/2180294.txt", sha256 := "217e71dc77f7951f7298dc1f020fad61eb29df21cf409cb2ab6dfaea12c09184", trechoExato := "R$ 133.000,00 (cento e trinta e dois mil reais)", inicio := 469, fim := 516, linhaInicio := 5, linhaFim := 5, ponteiroJson := "" }
theorem num_extenso_f99009ca14ccba8a : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f99009ca14ccba8a_evidencia none (.centavos .brl) 13300000 13200000 := by decide +kernel

-- DEC 170/2025 | verificada_no_kernel | Valor numérico (R$ 5.569,70) diverge do valor por extenso (R$ 5.669,70)
def num_extenso_f9eb60d640b575d4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-11-24;170", sourceId := 7768206, snapshot := "txt/7768206.txt", sha256 := "7692a24f8dc6bcc6b57091be837a1fc3ba98e1519f62ac3d093a2163a58b484a", trechoExato := "R$ 5.569,70 (cinco mil, seiscentos e sessenta e nove reais e setenta centavos)", inicio := 5303, fim := 5381, linhaInicio := 109, linhaFim := 109, ponteiroJson := "" }
theorem num_extenso_f9eb60d640b575d4 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f9eb60d640b575d4_evidencia none (.centavos .brl) 556970 566970 := by decide +kernel

-- DEC 254/2021 | verificada_no_kernel | Valor numérico (R$ 50.484,83) diverge do valor por extenso (R$ 2.000,00)
def num_extenso_fef9f785cb6e703e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2021-12-01;254", sourceId := 3470970, snapshot := "txt/3470970.txt", sha256 := "d8c3cff451eeaa8c9076dd75b8bae1716b3d1e1802c5718d9edb6185f29614a9", trechoExato := "R$ 50.484,83 (dois mil reais)", inicio := 1027, fim := 1056, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }
theorem num_extenso_fef9f785cb6e703e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_fef9f785cb6e703e_evidencia none (.centavos .brl) 5048483 200000 := by decide +kernel

end BrLaw.Achados.Ido
