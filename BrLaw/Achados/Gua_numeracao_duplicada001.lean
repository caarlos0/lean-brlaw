import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1651/2009 | verificada_no_kernel | Artigo duplicado: Art. 5
def dup_cf543917dc544197_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2009-08-21;1651", sourceId := 2570, snapshot := "txt/2570.txt", sha256 := "32992f390493802169d6ad745b3438af8607ca7f932d5af26f813ba44088e0ac", trechoExato := "Art. 5º, Esta Lei entrará em vigor na data de sua publicação.\n\nArt. 5º. Revogam-se as disposições em contrário.", inicio := 3764, fim := 3875, linhaInicio := 129, linhaFim := 131, ponteiroJson := "" }
theorem dup_cf543917dc544197 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_cf543917dc544197_evidencia .artigo [500] := by decide +kernel

-- LO 1534/2007 | verificada_no_kernel | Artigo duplicado: Art. 3
private def dup_e4d31794357145e5_c0 : String := "Art. 3º, Fica autorizado o Executivo Municipal a receber em permuta,\npela área descrita no artigo 2º desta Lei, nos termos da avaliação efetuada pela Comissão de\n"
private def dup_e4d31794357145e5_c1 : String := "Avaliação nomeada pela Portaria 306/2007, as seguintes áreas de propriedade da Cerâmica Lex\n"
private def dup_e4d31794357145e5_c2 : String := "Comércio e Exportações Ltda, inscrita no CNPJ sob n.0. 76.475.912/0001-81, perfazendo uma área\ntotal igualmente de 14.049,42 m2:\n\n"
private def dup_e4d31794357145e5_c3 : String := "I - lotes fundos (11, 12 e 13) - Rem 02 com área de 1029,67 m2, sub-divisão do lote\ndenominado fundos dos lotes (11, 12 e 13) - Rem 01 da 1.2 Gleba da Cia. Mate Laranjeira,\n"
private def dup_e4d31794357145e5_c4 : String := "parte da matrícula n.o 3222, sem benfeitorias, nos termos dos limites e confrontações\ndescritas no memorial descritivo em anexo;\n\n"
private def dup_e4d31794357145e5_c5 : String := "II - lote (83-A-R-1-A)-2 com área de 830,95 m2, sub-divisão do lote 83-A-R-1-A da 1.3 Gleba da\nCia Mate Laranjeira, parte da matrícula 2464, sem benfeitorias, nos termos dos limites e\n"
private def dup_e4d31794357145e5_c6 : String := "confrontações descritas no memorial descritivo em anexo;\n\nPREFEITO MUNICIPAL l\n"
private def dup_e4d31794357145e5_c7 : String := "No AV. CEL. OTÁVIO TOSTA, 126 - CENTRO - CEP 85.980-000 -TELEFAX: (44) 3642-9900- www.guaira.pr.gov.br - GUAÍRA - PARANÁ - BRASIL. 4\n\nEstado do Paraná ao Es\n"
private def dup_e4d31794357145e5_c8 : String := "Prefeitura Municipal de Guaíra a caminhos\n\nHI — lote (11-Rem)-2 com área de 4.888,93 m2, sub-divisão do lote 11-Rem da 1.3 Gleba da Cia.\n"
private def dup_e4d31794357145e5_c9 : String := "Mate Laranjeira, parte da matrícula 2464, sem benfeitorias, nos termos dos limites e\nconfrontações descritas no memorial descritivo em anexo;\n\n"
private def dup_e4d31794357145e5_c10 : String := "IV - parte dos lotes (12-Rem e 13-Rem)-A com área de 7.299,87 m2, sub-divisão do lote 12-Rem\ne 13-Rem da 1.2 Gleba da Cia Mate Laranjeira, parte da matrícula 9250, sem benfeitorias,\n"
private def dup_e4d31794357145e5_c11 : String := "nos termos dos limites e confrontações descritas no memorial descritivo em anexo;\n\nArt. 3º, Fica autorizado o Executivo Municipal a receber em doação"
def dup_e4d31794357145e5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2007-12-21;1534", sourceId := 2459, snapshot := "txt/2459.txt", sha256 := "b2aa9c0e6c550552b613ae3273637d78106c65378e1bea8afc826e79fd46d0be", trechoExato := "", inicio := 1344, fim := 3062, linhaInicio := 26, linhaFim := 55, ponteiroJson := "", trechoPartes := [dup_e4d31794357145e5_c0, dup_e4d31794357145e5_c1, dup_e4d31794357145e5_c2, dup_e4d31794357145e5_c3, dup_e4d31794357145e5_c4, dup_e4d31794357145e5_c5, dup_e4d31794357145e5_c6, dup_e4d31794357145e5_c7, dup_e4d31794357145e5_c8, dup_e4d31794357145e5_c9, dup_e4d31794357145e5_c10, dup_e4d31794357145e5_c11] }
private def dup_e4d31794357145e5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_e4d31794357145e5_c0 = some (dup_e4d31794357145e5_s0, [(.cabecalho .artigo 300 false, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 254, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p1 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s0 dup_e4d31794357145e5_c1 = some (dup_e4d31794357145e5_s1, [(.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 384, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p2 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s1 dup_e4d31794357145e5_c2 = some (dup_e4d31794357145e5_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 557, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem dup_e4d31794357145e5_p3 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s2 dup_e4d31794357145e5_c3 = some (dup_e4d31794357145e5_s3, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 687, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p4 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s3 dup_e4d31794357145e5_c4 = some (dup_e4d31794357145e5_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 871, lineCount := 13, prevRefArt := true, prevRefSub := false }
private theorem dup_e4d31794357145e5_p5 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s4 dup_e4d31794357145e5_c5 = some (dup_e4d31794357145e5_s5, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 950, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p6 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s5 dup_e4d31794357145e5_c6 = some (dup_e4d31794357145e5_s6, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1107, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p7 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s6 dup_e4d31794357145e5_c7 = some (dup_e4d31794357145e5_s7, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1244, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p8 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s7 dup_e4d31794357145e5_c8 = some (dup_e4d31794357145e5_s8, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1387, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p9 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s8 dup_e4d31794357145e5_c9 = some (dup_e4d31794357145e5_s9, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1569, lineCount := 27, prevRefArt := true, prevRefSub := false }
private theorem dup_e4d31794357145e5_p10 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s9 dup_e4d31794357145e5_c10 = some (dup_e4d31794357145e5_s10, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def dup_e4d31794357145e5_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 98, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 44, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 1718, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem dup_e4d31794357145e5_p11 : BrLaw.Evidencia.escanearParte dup_e4d31794357145e5_s10 dup_e4d31794357145e5_c11 = some (dup_e4d31794357145e5_s11, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem dup_e4d31794357145e5_fim : BrLaw.Evidencia.finalizarScan dup_e4d31794357145e5_s11 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem dup_e4d31794357145e5 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_e4d31794357145e5_evidencia .artigo [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_e4d31794357145e5_p11 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_e4d31794357145e5_s11)))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_e4d31794357145e5_fim (by decide +kernel)

end BrLaw.Achados.Gua
