import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 2282/2025 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_03dfefa2054c1dad_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-09-16;2282", sourceId := 1155259776, snapshot := "txt/1155259776.txt", sha256 := "588016f18f5677ceaec52d6a24648f1bd9955f766285ef26f3f652a6453aac75", trechoExato := "70% (sessenta por cento)", inicio := 24709, fim := 24733, linhaInicio := 477, linhaFim := 477, ponteiroJson := "" }
theorem num_extenso_03dfefa2054c1dad : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_03dfefa2054c1dad_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 1048/2007 | verificada_no_kernel | Valor numérico (R$ 14.790,50) diverge do valor por extenso (R$ 14.490,50)
def num_extenso_110719504382be71_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-05-09;1048", sourceId := 81339357, snapshot := "txt/81339357.txt", sha256 := "1f8a792ec9b8730ef03d0032e302cebf62b1a5a7fe981ebc17bbf225f849b5ca", trechoExato := "R$ 14.790,50 (Quatorze mil e\n                           quatrocentos e noventa reais e cinqüenta centavos)", inicio := 1381, fim := 1487, linhaInicio := 30, linhaFim := 31, ponteiroJson := "" }
theorem num_extenso_110719504382be71 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_110719504382be71_evidencia none (.centavos .brl) 1479050 1449050 := by decide +kernel

-- LO 1128/2008 | verificada_no_kernel | Valor numérico (R$ 24.720,00) diverge do valor por extenso (R$ 24.704,00)
def num_extenso_17619e9b8d9d2e7c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2008-03-05;1128", sourceId := 1514291944, snapshot := "txt/1514291944.txt", sha256 := "0a9847638185b90efe3d168617f3e88d4dd572e1d567014104ab8fa1678d7b7f", trechoExato := "R$ 24.720,00 (Vinte e quatro mil,\nsetecentos e quatro reais )", inicio := 571, fim := 632, linhaInicio := 13, linhaFim := 14, ponteiroJson := "" }
theorem num_extenso_17619e9b8d9d2e7c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_17619e9b8d9d2e7c_evidencia none (.centavos .brl) 2472000 2470400 := by decide +kernel

-- LO 387/1991 | verificada_no_kernel | Valor numérico (Cr$ 1.940.204,00) diverge do valor por extenso (Cr$ 1.000.004,00)
def num_extenso_17e8b57118114b6c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-04;387", sourceId := 2090726594, snapshot := "txt/2090726594.txt", sha256 := "fe40d2feea11d3200dbfa70e5b75b368200f6af64324c16c2257ff8add66bae3", trechoExato := "Cr$ 1.940.204,00 ( Hum Milhão,\nquatro cruzeiros)", inicio := 682, fim := 730, linhaInicio := 39, linhaFim := 40, ponteiroJson := "" }
def num_extenso_17e8b57118114b6c_evidencia_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-04;387", sourceId := 2090726594, snapshot := "catalog.json?source_id=2090726594", sha256 := "05489ba926af0eadd250a8792a0df3efe4062ea9abfa99f15075ce39371fae09", trechoExato := "\"data\":\"1991-12-04\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem num_extenso_17e8b57118114b6c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_17e8b57118114b6c_evidencia (some num_extenso_17e8b57118114b6c_evidencia_data) (.centavos .cr) 194020400 100000400 := by decide +kernel

-- LO 392/1991 | verificada_no_kernel | Valor numérico (109,00%) diverge do valor por extenso (100,00%)
def num_extenso_1e8ab7ffc3f3d8dc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-20;392", sourceId := 1206894734, snapshot := "txt/1206894734.txt", sha256 := "a3de1c862750d76912e2c1b863edf06ae7dddd0db9a3d464028c0f24adfac0cd", trechoExato := "109% (cem por cento)", inicio := 12868, fim := 12888, linhaInicio := 650, linhaFim := 650, ponteiroJson := "" }
theorem num_extenso_1e8ab7ffc3f3d8dc : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_1e8ab7ffc3f3d8dc_evidencia none .centesimosPercentuais 10900 10000 := by decide +kernel

-- LO 2191/2023 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_25b4b0d8b6e37181_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-09-26;2191", sourceId := 97544685, snapshot := "txt/97544685.txt", sha256 := "bc37aa3a23a268e75733baee0a9933f6789fb93ffdad326981997f40adc76aaf", trechoExato := "70% (sessenta por cento)", inicio := 25205, fim := 25229, linhaInicio := 467, linhaFim := 467, ponteiroJson := "" }
theorem num_extenso_25b4b0d8b6e37181 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_25b4b0d8b6e37181_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 2140/2022 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_32e375adaafec380_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-08-27;2140", sourceId := 780943568, snapshot := "txt/780943568.txt", sha256 := "6331171130aaa096ec02cc6a62ea4447779742a2ffb309ebcfbe2f55811e4459", trechoExato := "70% (sessenta por cento)", inicio := 25319, fim := 25343, linhaInicio := 474, linhaFim := 474, ponteiroJson := "" }
theorem num_extenso_32e375adaafec380 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_32e375adaafec380_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 392/1991 | verificada_no_kernel | Valor numérico (29,00%) diverge do valor por extenso (20,00%)
def num_extenso_3dd81496824a002f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-20;392", sourceId := 1206894734, snapshot := "txt/1206894734.txt", sha256 := "a3de1c862750d76912e2c1b863edf06ae7dddd0db9a3d464028c0f24adfac0cd", trechoExato := "29% (vinte por cento)", inicio := 11813, fim := 11834, linhaInicio := 612, linhaFim := 612, ponteiroJson := "" }
theorem num_extenso_3dd81496824a002f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_3dd81496824a002f_evidencia none .centesimosPercentuais 2900 2000 := by decide +kernel

-- LC 15/2010 | verificada_no_kernel | Valor numérico (R$ 102,00) diverge do valor por extenso (R$ 102,26)
def num_extenso_4c86ee8d504017d7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2010-12-28;15", sourceId := 1073945844, snapshot := "txt/1073945844.txt", sha256 := "47b253a779a45e1f286fb4c731a9388fc6c00a4771e0d1ccb8d3f1720cde84f9", trechoExato := "R$ 102,00 (Cento e dois reais e vinte e seis centavos)", inicio := 270936, fim := 270990, linhaInicio := 4972, linhaFim := 4972, ponteiroJson := "" }
theorem num_extenso_4c86ee8d504017d7 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4c86ee8d504017d7_evidencia none (.centavos .brl) 10200 10226 := by decide +kernel

-- LO 2237/2024 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_5bed2c2fb07b0dde_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2024-09-24;2237", sourceId := 1618557989, snapshot := "txt/1618557989.txt", sha256 := "6647b10819a59a50020f9e08b4c7d05ec36ad3f6c5e44e303a7ee5bb472d6d86", trechoExato := "70% (sessenta por cento)", inicio := 25263, fim := 25287, linhaInicio := 473, linhaFim := 473, ponteiroJson := "" }
theorem num_extenso_5bed2c2fb07b0dde : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5bed2c2fb07b0dde_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 778/2002 | verificada_no_kernel | Valor numérico (R$ 447,92) diverge do valor por extenso (R$ 497,92)
def num_extenso_5f36c81fbd3f8d37_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2002-11-20;778", sourceId := 249405665, snapshot := "txt/249405665.txt", sha256 := "4b51e7ae2cf85a4d979c94493ca459eb2ecae421a37d16145600dea51fbcf510", trechoExato := "R$ 447,92 (quatrocentos e noventa\ne sete reais e noventa e dois centavos)", inicio := 1421, fim := 1494, linhaInicio := 42, linhaFim := 43, ponteiroJson := "" }
theorem num_extenso_5f36c81fbd3f8d37 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5f36c81fbd3f8d37_evidencia none (.centavos .brl) 44792 49792 := by decide +kernel

-- LO 2107/2021 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_633a35c1d52ff8da_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2021-09-29;2107", sourceId := 1252794176, snapshot := "txt/1252794176.txt", sha256 := "4c1584d78507f52d219924662b967c06297682376e2b883a8c3fb7ec3721487b", trechoExato := "70% (sessenta por cento)", inicio := 26164, fim := 26188, linhaInicio := 460, linhaFim := 460, ponteiroJson := "" }
theorem num_extenso_633a35c1d52ff8da : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_633a35c1d52ff8da_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 429/1992 | verificada_no_kernel | Valor numérico (Cr$ 15.200.000,00) diverge do valor por extenso (Cr$ 15.000.200,00)
def num_extenso_64cf6815b7405c9d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1992-06-24;429", sourceId := 1838635508, snapshot := "txt/1838635508.txt", sha256 := "3594709bde46e97c06d4494cbda2db151792a74c98004b569741114a3e8c2939", trechoExato := "CR$ 15.200.000,00 (Quinze milhoes e duzentos\nCruzeiros)", inicio := 1439, fim := 1494, linhaInicio := 39, linhaFim := 40, ponteiroJson := "" }
def num_extenso_64cf6815b7405c9d_evidencia_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1992-06-24;429", sourceId := 1838635508, snapshot := "catalog.json?source_id=1838635508", sha256 := "9ba16c01be2a881cb49d838ffe46df9c8cd263ffcd23fc3199a71bd1446992e9", trechoExato := "\"data\":\"1992-06-24\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem num_extenso_64cf6815b7405c9d : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_64cf6815b7405c9d_evidencia (some num_extenso_64cf6815b7405c9d_evidencia_data) (.centavos .cr) 1520000000 1500020000 := by decide +kernel

-- LO 1899/2017 | verificada_no_kernel | Valor numérico (R$ 130.203,17) diverge do valor por extenso (R$ 130.213,17)
def num_extenso_a05c99cbad507eeb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-05-25;1899", sourceId := 1007906622, snapshot := "txt/1007906622.txt", sha256 := "135777f7df564d4e0c101a9e6b8b8b7a9e2cb2f70e2e5a7170ed7f68d4737f08", trechoExato := "R$ 130.203,17 (cento e trinta mil, duzentos e treze reais e dezessete centavos)", inicio := 604, fim := 683, linhaInicio := 16, linhaFim := 16, ponteiroJson := "" }
theorem num_extenso_a05c99cbad507eeb : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a05c99cbad507eeb_evidencia none (.centavos .brl) 13020317 13021317 := by decide +kernel

-- LO 388/1991 | verificada_no_kernel | Valor numérico (Cr$ 4.500.000,00) diverge do valor por extenso (Cr$ 4.500.000.000,00)
def num_extenso_a1220226966c7190_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-06;388", sourceId := 1117433489, snapshot := "txt/1117433489.txt", sha256 := "55c015e57350735ba7137583ce0589fb01f8cb9968fbed92c45c8d34066d26f1", trechoExato := "CR$ 4.500.000,00 (Quatro Bilhões e\nQuinhentos Milhões de Cruzeiros)", inicio := 589, fim := 656, linhaInicio := 29, linhaFim := 30, ponteiroJson := "" }
def num_extenso_a1220226966c7190_evidencia_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-06;388", sourceId := 1117433489, snapshot := "catalog.json?source_id=1117433489", sha256 := "7d580adaa7467cf5c3969a152a0450988875e03c25d2eca8957e81a281a03731", trechoExato := "\"data\":\"1991-12-06\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem num_extenso_a1220226966c7190 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a1220226966c7190_evidencia (some num_extenso_a1220226966c7190_evidencia_data) (.centavos .cr) 450000000 450000000000 := by decide +kernel

-- LO 617/1995 | verificada_no_kernel | Valor numérico (30,00%) diverge do valor por extenso (50,00%)
def num_extenso_ab917f65b9e4ea1e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1995-12-21;617", sourceId := 1383918629, snapshot := "txt/1383918629.txt", sha256 := "36a1f37edb526e2e72fb6755bf33e988a9af7d88e82384f3bf114d97f115cba3", trechoExato := "30% (cinquenta por\ncento)", inicio := 6548, fim := 6573, linhaInicio := 217, linhaFim := 218, ponteiroJson := "" }
theorem num_extenso_ab917f65b9e4ea1e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_ab917f65b9e4ea1e_evidencia none .centesimosPercentuais 3000 5000 := by decide +kernel

-- LO 879/2005 | verificada_no_kernel | Valor numérico (R$ 550,00) diverge do valor por extenso (R$ 500,00)
def num_extenso_d7a0debe2cdf0a65_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2005-02-04;879", sourceId := 1271798119, snapshot := "txt/1271798119.txt", sha256 := "f5386eb369bc78e0302c0f016d707386ee111babe71536c2d3ff95443850baaa", trechoExato := "R$ 550,00 (quinhentos reais)", inicio := 774, fim := 802, linhaInicio := 24, linhaFim := 24, ponteiroJson := "" }
theorem num_extenso_d7a0debe2cdf0a65 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d7a0debe2cdf0a65_evidencia none (.centavos .brl) 55000 50000 := by decide +kernel

-- LO 2340/2026 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_e568fedea583b58b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2026-09-30;2340", sourceId := 653592583, snapshot := "txt/653592583.txt", sha256 := "935b716f4acc7425d81c343e0bec7f9b6e6d466533625c82fe901d92879065cc", trechoExato := "70% (sessenta por cento)", inicio := 24754, fim := 24778, linhaInicio := 475, linhaFim := 475, ponteiroJson := "" }
theorem num_extenso_e568fedea583b58b : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_e568fedea583b58b_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 630/1996 | verificada_no_kernel | Valor numérico (R$ 377.000,00) diverge do valor por extenso (R$ 379.000,00)
def num_extenso_eecbe6dde6653a6b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1996-08-28;630", sourceId := 1954550933, snapshot := "txt/1954550933.txt", sha256 := "434121565971f2db5b9fbad3e856a66508272117ff1ad84115aa841199025569", trechoExato := "R$ 377.000,00 (Trezentos e setenta e nove mil reais)", inicio := 2442, fim := 2494, linhaInicio := 113, linhaFim := 113, ponteiroJson := "" }
theorem num_extenso_eecbe6dde6653a6b : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_eecbe6dde6653a6b_evidencia none (.centavos .brl) 37700000 37900000 := by decide +kernel

-- LO 1906/2017 | verificada_no_kernel | Valor numérico (R$ 40.107,19) diverge do valor por extenso (R$ 40.170,19)
def num_extenso_efcdb59be577e64e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-06-28;1906", sourceId := 1588171980, snapshot := "txt/1588171980.txt", sha256 := "7abded39454c79ba8e0a6ba6383d508d17f2ac53c49a634048cd9a2fc26e7f24", trechoExato := "R$ 40.107,19 (quarenta mil, cento e setenta reais e dezenove centavos)", inicio := 611, fim := 681, linhaInicio := 18, linhaFim := 18, ponteiroJson := "" }
theorem num_extenso_efcdb59be577e64e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_efcdb59be577e64e_evidencia none (.centavos .brl) 4010719 4017019 := by decide +kernel

end BrLaw.Achados.Nsr
