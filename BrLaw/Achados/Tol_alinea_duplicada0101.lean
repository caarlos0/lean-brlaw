import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2344/2021 | verificada_no_kernel | Alínea duplicada em Art. 3, inciso VI: a), b)
def ali_dup_0e131c6a018d51b1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-15;2344", sourceId := 1748, snapshot := "txt/1748.txt", sha256 := "a40058af727834f42cabe77578b5cbdc01bb0a3ed12f6ac7fae0f297ca4f29b2", trechoExato := "a) Gabinete;\n\nb) Departamento de Cultura.\n\nVII -— SECRETARIA DO DESENVOLVIMENTO AMBIENTAL E\nSANEAMENTO:\n\na) Gabinete;\n\nb) Departamento Administrativo;", inicio := 2888, fim := 3038, linhaInicio := 125, linhaFim := 134, ponteiroJson := "" }
theorem ali_dup_0e131c6a018d51b1 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_0e131c6a018d51b1_evidencia .alinea [100, 200] := by decide +kernel

-- LO 7/2019 | nao_verificada | Alínea duplicada em Art. 3, inciso I: a), b), c), d), e)
def ali_dup_3ff7ea8e8c597b64_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2019-02-21;7", sourceId := 1341, snapshot := "txt/1341.txt", sha256 := "fdeee1f239919874b78e28f5d83b7d568aa2b5a953fdd4390071f8c7536c514b", trechoExato := "a) Fonte 000 - Recursos Ordinários (Livres), no valor de R$ 792.447,18", inicio := 26776, fim := 26846, linhaInicio := 341, linhaFim := 341, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2019-02-21;7", sourceId := 1341, snapshot := "txt/1341.txt", sha256 := "fdeee1f239919874b78e28f5d83b7d568aa2b5a953fdd4390071f8c7536c514b", trechoExato := "a) Fonte 10166 - Convênio SEMA - Construção de dois Ecopontos, no valor", inicio := 32782, fim := 32853, linhaInicio := 477, linhaFim := 477, ponteiroJson := "" }]
theorem ali_dup_3ff7ea8e8c597b64 : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_3ff7ea8e8c597b64_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1100, 1300, 1400, 1600, 1700, 1900, 2000, 2200, 2300, 2400, 2500, 2600, 100, 200, 300, 400, 500] [100, 200, 300, 400, 500] = true) := by decide +kernel

-- LO 6/2017 | verificada_no_kernel | Alínea duplicada em Art. 3, inciso II: e)
private def ali_dup_4d1876c867ee48c8_c0 : String := "e) fonte 500 - Bloco de Investimentos na Rede de Serv. de Saúde - Portaria\n\n“o 204-GM de 2007, no valor de R$ 1.420.698,05 (um milhão quatrocentos e vinte mil\n"
private def ali_dup_4d1876c867ee48c8_c1 : String := "seiscentos e noventa e oito reais e cinco centavos);\n\nf) fonte 501 - Receitas de Alienações de Ativos, no valor de R$ 517.300,00\n(quinhentos e dezessete mil e trezentos reais);\n\n"
private def ali_dup_4d1876c867ee48c8_c2 : String := "g) fonte 504 - Outros Royalties e Compensações Financeiras e Patrimoniais\nnão Previdenciárias, no valor de R$ 11.833,23 (onze mil oitocentos e trinta e três reais e\n"
private def ali_dup_4d1876c867ee48c8_c3 : String := "vinte e três centavos);\n\nh) fonte 512 - CIDE (Lei 10866/04, art. 1ºB), no valor de R$ 210.990,21\n(duzentos e dez mil novecentos e noventa reais e vinte e um centavos):\n\n"
private def ali_dup_4d1876c867ee48c8_c4 : String := "i) fonte 10005 - OPER CRÉDITO AGÊNCIA FRANCESA DE DESENV\n(AFD), no valor de R$ 4.567.741,02 (quatro milhões quinhentos e sessenta e sete mil\n"
private def ali_dup_4d1876c867ee48c8_c5 : String := "setecentos e quarenta e um reais e dois centavos);\n\nj) fonte 10025 - TRANSF ESTADO PROGR VIGIASUS - INCENTIVO\n"
private def ali_dup_4d1876c867ee48c8_c6 : String := "DENGUE, no valor de R$ 362.636,66 (trezentos e sessenta e dois mil seiscentos e trinta e\nseis reais e sessenta e seis centavos);\n\n. k) fonte 10029 - TERMO COOPERAÇÃO CAIXA PARCERIA\n"
private def ali_dup_4d1876c867ee48c8_c7 : String := "PRESTAÇÃO DE SERVIÇOS, no valor de R$ 26.944,27 (vinte e seis mil novecentos e o\nquarenta e quatro reais e vinte e sete centavos); )\n\ne)"
def ali_dup_4d1876c867ee48c8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-02-14;6", sourceId := 1011, snapshot := "txt/1011.txt", sha256 := "7ad7932f602f43bb92fe8509b4edf49abb843f51af75e7c235cdc7558fd02146", trechoExato := "", inicio := 14820, fim := 16059, linhaInicio := 208, linhaFim := 235, ponteiroJson := "", trechoPartes := [ali_dup_4d1876c867ee48c8_c0, ali_dup_4d1876c867ee48c8_c1, ali_dup_4d1876c867ee48c8_c2, ali_dup_4d1876c867ee48c8_c3, ali_dup_4d1876c867ee48c8_c4, ali_dup_4d1876c867ee48c8_c5, ali_dup_4d1876c867ee48c8_c6, ali_dup_4d1876c867ee48c8_c7] }
private def ali_dup_4d1876c867ee48c8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_4d1876c867ee48c8_c0 = some (ali_dup_4d1876c867ee48c8_s0, [(.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4d1876c867ee48c8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 337, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p1 : BrLaw.Evidencia.escanearParte ali_dup_4d1876c867ee48c8_s0 ali_dup_4d1876c867ee48c8_c1 = some (ali_dup_4d1876c867ee48c8_s1, [(.texto, false), (.texto, false), (.cabecalho .alinea 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4d1876c867ee48c8_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 502, lineCount := 10, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p2 : BrLaw.Evidencia.escanearParte ali_dup_4d1876c867ee48c8_s1 ali_dup_4d1876c867ee48c8_c2 = some (ali_dup_4d1876c867ee48c8_s2, [(.cabecalho .alinea 700 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4d1876c867ee48c8_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 671, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p3 : BrLaw.Evidencia.escanearParte ali_dup_4d1876c867ee48c8_s2 ali_dup_4d1876c867ee48c8_c3 = some (ali_dup_4d1876c867ee48c8_s3, [(.texto, false), (.texto, false), (.cabecalho .alinea 800 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4d1876c867ee48c8_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 812, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p4 : BrLaw.Evidencia.escanearParte ali_dup_4d1876c867ee48c8_s3 ali_dup_4d1876c867ee48c8_c4 = some (ali_dup_4d1876c867ee48c8_s4, [(.cabecalho .alinea 900 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4d1876c867ee48c8_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 922, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p5 : BrLaw.Evidencia.escanearParte ali_dup_4d1876c867ee48c8_s4 ali_dup_4d1876c867ee48c8_c5 = some (ali_dup_4d1876c867ee48c8_s5, [(.texto, false), (.texto, false), (.cabecalho .alinea 1000 false, false)]) := by decide +kernel
private def ali_dup_4d1876c867ee48c8_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1103, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p6 : BrLaw.Evidencia.escanearParte ali_dup_4d1876c867ee48c8_s5 ali_dup_4d1876c867ee48c8_c6 = some (ali_dup_4d1876c867ee48c8_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4d1876c867ee48c8_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 41, Char.ofNat 101]], charCount := 1239, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4d1876c867ee48c8_p7 : BrLaw.Evidencia.escanearParte ali_dup_4d1876c867ee48c8_s6 ali_dup_4d1876c867ee48c8_c7 = some (ali_dup_4d1876c867ee48c8_s7, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_4d1876c867ee48c8_fim : BrLaw.Evidencia.finalizarScan ali_dup_4d1876c867ee48c8_s7 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_4d1876c867ee48c8 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_4d1876c867ee48c8_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4d1876c867ee48c8_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_4d1876c867ee48c8_s7)))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_4d1876c867ee48c8_fim (by decide +kernel)

end BrLaw.Achados.Tol
