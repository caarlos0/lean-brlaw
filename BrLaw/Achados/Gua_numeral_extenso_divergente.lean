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

-- LO 1567/2008 | verificada_no_kernel | Valor numérico (R$ 15.500,00) diverge do valor por extenso (R$ 200.000,00)
def num_extenso_18422421608a2fad_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-04-02;1567", sourceId := 2491, snapshot := "txt/2491.txt", sha256 := "1cd32d3e3d14cf1eda2f08c51b0be4b824806de2473a270c2e26996b2990fe34", trechoExato := "R$ 15.500,00 (duzentos mil reais)", inicio := 5716, fim := 5749, linhaInicio := 134, linhaFim := 134, ponteiroJson := "" }
theorem num_extenso_18422421608a2fad : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_18422421608a2fad_evidencia none (.centavos .brl) 1550000 20000000 := by decide +kernel

-- LO 1894/2014 | verificada_no_kernel | Valor numérico (R$ 431.942,25) diverge do valor por extenso (R$ 431.942,00)
def num_extenso_1b9c1a8a11d5ac23_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-07-07;1894", sourceId := 128, snapshot := "txt/128.txt", sha256 := "a565dded414b4ff180ec8cf1ce9c1e2d3b6992c03f5df3eec869bff006bbcd71", trechoExato := "R$ 431.942,25 (Quatrocentos e Trinta e Um Mil, Novecentos e\nQuarenta e Dois Reais)", inicio := 704, fim := 786, linhaInicio := 22, linhaFim := 23, ponteiroJson := "" }
theorem num_extenso_1b9c1a8a11d5ac23 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_1b9c1a8a11d5ac23_evidencia none (.centavos .brl) 43194225 43194200 := by decide +kernel

-- LO 231/1965 | verificada_no_kernel | Valor numérico (Cr$ 100,00) diverge do valor por extenso (Cr$ 400,00)
def num_extenso_2808739b7d733221_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1965-10-14;231", sourceId := 952, snapshot := "txt/952.txt", sha256 := "32c55079f0a508c449fa3e792afafe9ba85efabc25f1211ae40098de7341e257", trechoExato := "Cr$ 100 (quatrocentos cruzeiros)", inicio := 517, fim := 549, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }
def num_extenso_2808739b7d733221_evidencia_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:1965-10-14;231", sourceId := 952, snapshot := "catalog.json?source_id=952", sha256 := "66ea66d07c48dda428fe8214b7626eeb72953cb1c462ffd21c98c1f8f849189e", trechoExato := "\"data\":\"1965-10-14\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem num_extenso_2808739b7d733221 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_2808739b7d733221_evidencia (some num_extenso_2808739b7d733221_evidencia_data) (.centavos .cr) 10000 40000 := by decide +kernel

-- LO 1994/2016 | verificada_no_kernel | Valor numérico (R$ 2.295.000,00) diverge do valor por extenso (R$ 2.000.295,00)
def num_extenso_327997ef00f84a3c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2016-09-16;1994", sourceId := 246, snapshot := "txt/246.txt", sha256 := "e2630796fd816f5f8a854420f5df078c456c336381e8fd1925853f5b77159c87", trechoExato := "R$ 2.295.000,00 (dois milhões, duzentos e noventa e cinco reais)", inicio := 24405, fim := 24469, linhaInicio := 615, linhaFim := 615, ponteiroJson := "" }
theorem num_extenso_327997ef00f84a3c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_327997ef00f84a3c_evidencia none (.centavos .brl) 229500000 200029500 := by decide +kernel

-- LO 1894/2014 | verificada_no_kernel | Valor numérico (R$ 431.942,25) diverge do valor por extenso (R$ 431.942,00)
def num_extenso_4c28c378712c67e0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-07-07;1894", sourceId := 128, snapshot := "txt/128.txt", sha256 := "a565dded414b4ff180ec8cf1ce9c1e2d3b6992c03f5df3eec869bff006bbcd71", trechoExato := "R$ 431.942,25 (Quatrocentos e Trinta e Um Mil,\nNovecentos e Quarenta e Dois Reais)", inicio := 402, fim := 484, linhaInicio := 15, linhaFim := 16, ponteiroJson := "" }
theorem num_extenso_4c28c378712c67e0 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4c28c378712c67e0_evidencia none (.centavos .brl) 43194225 43194200 := by decide +kernel

-- LO 1108/1997 | verificada_no_kernel | Valor numérico (R$ 185.000,00) diverge do valor por extenso (R$ 1.850,00)
def num_extenso_4daf19c446125550_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1997-10-06;1108", sourceId := 1951, snapshot := "txt/1951.txt", sha256 := "fdce285536ddbe433a6d630481ba5e2c67300685825e03b96f9826f7e80a9faa", trechoExato := "R$ 185000 (um mil oitocentos e cinqüenta reais)", inicio := 3357, fim := 3404, linhaInicio := 20, linhaFim := 20, ponteiroJson := "" }
theorem num_extenso_4daf19c446125550 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4daf19c446125550_evidencia none (.centavos .brl) 18500000 185000 := by decide +kernel

-- LO 1894/2014 | verificada_no_kernel | Valor numérico (R$ 431.942,25) diverge do valor por extenso (R$ 431.942,00)
def num_extenso_50691603aa05ab5a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-07-07;1894", sourceId := 128, snapshot := "txt/128.txt", sha256 := "a565dded414b4ff180ec8cf1ce9c1e2d3b6992c03f5df3eec869bff006bbcd71", trechoExato := "R$ 431.942,25 (Quatrocentos e Trinta e Um Mil, Novecentos\ne Quarenta e Dois Reais)", inicio := 5001, fim := 5083, linhaInicio := 183, linhaFim := 184, ponteiroJson := "" }
theorem num_extenso_50691603aa05ab5a : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_50691603aa05ab5a_evidencia none (.centavos .brl) 43194225 43194200 := by decide +kernel

-- LO 1994/2016 | verificada_no_kernel | Valor numérico (R$ 2.295.000,00) diverge do valor por extenso (R$ 2.000.295,00)
def num_extenso_77ff429de27564b3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2016-09-16;1994", sourceId := 246, snapshot := "txt/246.txt", sha256 := "e2630796fd816f5f8a854420f5df078c456c336381e8fd1925853f5b77159c87", trechoExato := "R$ 2.295.000,00 (dois milhões, duzentos e noventa e cinco\nreais)", inicio := 66729, fim := 66793, linhaInicio := 1664, linhaFim := 1665, ponteiroJson := "" }
theorem num_extenso_77ff429de27564b3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_77ff429de27564b3_evidencia none (.centavos .brl) 229500000 200029500 := by decide +kernel

-- LO 1647/2009 | verificada_no_kernel | Valor numérico (9,00%) diverge do valor por extenso (80,00%)
def num_extenso_7937d6199fc338e0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2009-07-31;1647", sourceId := 2567, snapshot := "txt/2567.txt", sha256 := "54ad48e7779aeeac04bdc6b582606ff53113b3881148adc52fde7bad90fe37e4", trechoExato := "09%\n(oitenta por cento)", inicio := 2565, fim := 2588, linhaInicio := 60, linhaFim := 61, ponteiroJson := "" }
theorem num_extenso_7937d6199fc338e0 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_7937d6199fc338e0_evidencia none .centesimosPercentuais 900 8000 := by decide +kernel

-- LO 1750/2011 | verificada_no_kernel | Valor numérico (R$ 33.000,00) diverge do valor por extenso (R$ 33.006,00)
def num_extenso_9489237959e7bc39_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2011-11-23;1750", sourceId := 2666, snapshot := "txt/2666.txt", sha256 := "623f06b008f963f6b7252fc2036689eee50dc4f274ac18bc5f4d7201e87bb610", trechoExato := "R$ 33.000,00 (Trinta e três mil seis reais)", inicio := 7598, fim := 7641, linhaInicio := 104, linhaFim := 104, ponteiroJson := "" }
theorem num_extenso_9489237959e7bc39 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_9489237959e7bc39_evidencia none (.centavos .brl) 3300000 3300600 := by decide +kernel

-- LO 2357/2024 | verificada_no_kernel | Valor numérico (R$ 238.000,00) diverge do valor por extenso (R$ 200.000,00)
def num_extenso_bd4e104b6d1bf092_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2024-06-05;2357", sourceId := 607, snapshot := "txt/607.txt", sha256 := "cceac5aa776532214ff01f8edeb76018cab315ea21d3fb6d7089e50369f4e351", trechoExato := "R$ 238.000,00 (duzentos mil reais)", inicio := 447, fim := 481, linhaInicio := 13, linhaFim := 13, ponteiroJson := "" }
theorem num_extenso_bd4e104b6d1bf092 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_bd4e104b6d1bf092_evidencia none (.centavos .brl) 23800000 20000000 := by decide +kernel

-- LO 1750/2011 | verificada_no_kernel | Valor numérico (R$ 33.000,00) diverge do valor por extenso (R$ 33.006,00)
def num_extenso_c87627cee027a214_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2011-11-23;1750", sourceId := 2666, snapshot := "txt/2666.txt", sha256 := "623f06b008f963f6b7252fc2036689eee50dc4f274ac18bc5f4d7201e87bb610", trechoExato := "R$ 33.000,00 (Trinta e três mil seis reais)", inicio := 4259, fim := 4302, linhaInicio := 54, linhaFim := 54, ponteiroJson := "" }
theorem num_extenso_c87627cee027a214 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_c87627cee027a214_evidencia none (.centavos .brl) 3300000 3300600 := by decide +kernel

-- LO 352/1969 | verificada_no_kernel | Valor numérico (NCr$ 45.000,00) diverge do valor por extenso (NCr$ 45,00)
def num_extenso_d1dc30bdd5100ff3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1969-04-16;352", sourceId := 1069, snapshot := "txt/1069.txt", sha256 := "d5a4070688d6d259b9fe81a678e0e13fafe81264c075459e6a786d6628f46186", trechoExato := "NCr$45.000,00 (quarenta e cinco cruzeiros\nnovos)", inicio := 1187, fim := 1235, linhaInicio := 34, linhaFim := 35, ponteiroJson := "" }
theorem num_extenso_d1dc30bdd5100ff3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d1dc30bdd5100ff3_evidencia none (.centavos .ncr) 4500000 4500 := by decide +kernel

-- LO 2094/2019 | verificada_no_kernel | Valor numérico (R$ 77.572,00) diverge do valor por extenso (R$ 7.572,00)
def num_extenso_d2b409c00acb4721_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-05-23;2094", sourceId := 346, snapshot := "txt/346.txt", sha256 := "485adc84fa9bc2b01c8220a0f4bd7bd5504228238e93e8ca6c06abc3d972eed4", trechoExato := "R$ 77.572,00 (sete mil, quinhentos e setenta e dois reais)", inicio := 1437, fim := 1495, linhaInicio := 34, linhaFim := 34, ponteiroJson := "" }
theorem num_extenso_d2b409c00acb4721 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d2b409c00acb4721_evidencia none (.centavos .brl) 7757200 757200 := by decide +kernel

-- LO 23/1957 | verificada_no_kernel | Valor numérico (0,00%) diverge do valor por extenso (40,00%)
def num_extenso_dc7d74205ceeacb1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1957-10-26;23", sourceId := 742, snapshot := "txt/742.txt", sha256 := "eeab434c9d3a005f04d3ed441268c05bd3019ed3a337a058255c84a0b4b288d1", trechoExato := "0%\n(quarenta por cento)", inicio := 125, fim := 148, linhaInicio := 9, linhaFim := 10, ponteiroJson := "" }
theorem num_extenso_dc7d74205ceeacb1 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_dc7d74205ceeacb1_evidencia none .centesimosPercentuais 0 4000 := by decide +kernel

-- LO 1994/2016 | verificada_no_kernel | Valor numérico (R$ 2.295.000,00) diverge do valor por extenso (R$ 2.000.295,00)
def num_extenso_e7294e9924208c8a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2016-09-16;1994", sourceId := 246, snapshot := "txt/246.txt", sha256 := "e2630796fd816f5f8a854420f5df078c456c336381e8fd1925853f5b77159c87", trechoExato := "R$ 2.295.000,00 (dois milhões, duzentos e noventa e cinco reais)", inicio := 45451, fim := 45515, linhaInicio := 1135, linhaFim := 1135, ponteiroJson := "" }
theorem num_extenso_e7294e9924208c8a : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_e7294e9924208c8a_evidencia none (.centavos .brl) 229500000 200029500 := by decide +kernel

-- LO 1894/2014 | verificada_no_kernel | Valor numérico (R$ 431.942,25) diverge do valor por extenso (R$ 431.942,00)
def num_extenso_e927d059f33d4639_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-07-07;1894", sourceId := 128, snapshot := "txt/128.txt", sha256 := "a565dded414b4ff180ec8cf1ce9c1e2d3b6992c03f5df3eec869bff006bbcd71", trechoExato := "R$ 431.942,25 (Quatrocentos e Trinta e Um Mil, Novecentos e Quarenta e\nDois Reais)", inicio := 7226, fim := 7308, linhaInicio := 245, linhaFim := 246, ponteiroJson := "" }
theorem num_extenso_e927d059f33d4639 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_e927d059f33d4639_evidencia none (.centavos .brl) 43194225 43194200 := by decide +kernel

-- LC 1/2014 | verificada_no_kernel | Valor numérico (80,00%) diverge do valor por extenso (85,00%)
def num_extenso_edabb1fbd90fb96d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2014-12-30;1", sourceId := 1968, snapshot := "txt/1968.txt", sha256 := "03cd7396d844f745a9f233b80b777b9e1618c0f172e4c9c0fd27f60fdfff552a", trechoExato := "80% (oitenta e cinco por cento)", inicio := 1268, fim := 1299, linhaInicio := 6, linhaFim := 6, ponteiroJson := "" }
theorem num_extenso_edabb1fbd90fb96d : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_edabb1fbd90fb96d_evidencia none .centesimosPercentuais 8000 8500 := by decide +kernel

-- LO 476/1973 | verificada_no_kernel | Valor numérico (Cr$ 10.000,00) diverge do valor por extenso (Cr$ 40.000,00)
def num_extenso_edd2d5c7b1fe6543_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1973-04-09;476", sourceId := 1198, snapshot := "txt/1198.txt", sha256 := "38264e3af04211c5584910a1166e205f884d48be962aa12d5688fc7f56d73171", trechoExato := "Cr$10.000,00 (quarenta mil cruzeiros)", inicio := 1606, fim := 1643, linhaInicio := 52, linhaFim := 52, ponteiroJson := "" }
def num_extenso_edd2d5c7b1fe6543_evidencia_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:1973-04-09;476", sourceId := 1198, snapshot := "catalog.json?source_id=1198", sha256 := "cd7b2b44012935a65a8fb6cad894f80876bcda44d69ee7d14c54252994650c29", trechoExato := "\"data\":\"1973-04-09\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem num_extenso_edd2d5c7b1fe6543 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_edd2d5c7b1fe6543_evidencia (some num_extenso_edd2d5c7b1fe6543_evidencia_data) (.centavos .cr) 1000000 4000000 := by decide +kernel

-- LO 1061/1995 | verificada_no_kernel | Valor numérico (R$ 5.257,93) diverge do valor por extenso (R$ 5.257,90)
def num_extenso_ee421d02a6916a92_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1995-08-10;1061", sourceId := 1901, snapshot := "txt/1901.txt", sha256 := "5f16d9add1703b7330d46c113b6526f9e9238967aa9f66b00766d395aac19dc1", trechoExato := "R$ 5.257,93 (cinco mil, duzentos e cinqüenta e sete reais e noventa centavos)", inicio := 374, fim := 451, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }
theorem num_extenso_ee421d02a6916a92 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_ee421d02a6916a92_evidencia none (.centavos .brl) 525793 525790 := by decide +kernel

-- LO 1750/2011 | verificada_no_kernel | Valor numérico (R$ 33.000,00) diverge do valor por extenso (R$ 33.006,00)
def num_extenso_f6da67b04d35a80e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2011-11-23;1750", sourceId := 2666, snapshot := "txt/2666.txt", sha256 := "623f06b008f963f6b7252fc2036689eee50dc4f274ac18bc5f4d7201e87bb610", trechoExato := "R$ 33.000,00 (Trinta e três mil seis reais)", inicio := 1571, fim := 1614, linhaInicio := 13, linhaFim := 13, ponteiroJson := "" }
theorem num_extenso_f6da67b04d35a80e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f6da67b04d35a80e_evidencia none (.centavos .brl) 3300000 3300600 := by decide +kernel

end BrLaw.Achados.Gua
