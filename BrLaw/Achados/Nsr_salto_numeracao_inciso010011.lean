import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1902/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: III seguido de V
private def salto_inc_1ed10275b89b5a81_c0 : String := "III - subsidiar a elaboração e acompanhar a execução do Plano\nMunicipal de Desenvolvimento Rural Sustentável;\n\n"
private def salto_inc_1ed10275b89b5a81_c1 : String := "        Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_1ed10275b89b5a81_c2 : String := "      www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n\x0c                  IV - pronunciar-se sobre planos, programas e projetos relacionados\n"
private def salto_inc_1ed10275b89b5a81_c3 : String := "ao desenvolvimento rural sustentável e solidário;\n                  V - articular ações com Municípios contíguos, objetivando o"
def salto_inc_1ed10275b89b5a81_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-05-31;1902", sourceId := 841234893, snapshot := "txt/841234893.txt", sha256 := "3ed53a6f52df77018652d6e9426ca349555fa5d3bfb3d1084d55152ae221e26f", trechoExato := "", inicio := 2205, fim := 2725, linhaInicio := 45, linhaFim := 52, ponteiroJson := "", trechoPartes := [salto_inc_1ed10275b89b5a81_c0, salto_inc_1ed10275b89b5a81_c1, salto_inc_1ed10275b89b5a81_c2, salto_inc_1ed10275b89b5a81_c3] }
private def salto_inc_1ed10275b89b5a81_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 111, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ed10275b89b5a81_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_1ed10275b89b5a81_c0 = some (salto_inc_1ed10275b89b5a81_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1ed10275b89b5a81_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 208, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ed10275b89b5a81_p1 : BrLaw.Evidencia.escanearParte salto_inc_1ed10275b89b5a81_s0 salto_inc_1ed10275b89b5a81_c1 = some (salto_inc_1ed10275b89b5a81_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_1ed10275b89b5a81_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 393, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ed10275b89b5a81_p2 : BrLaw.Evidencia.escanearParte salto_inc_1ed10275b89b5a81_s1 salto_inc_1ed10275b89b5a81_c2 = some (salto_inc_1ed10275b89b5a81_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1ed10275b89b5a81_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 117, Char.ofNat 103, Char.ofNat 237, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 520, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ed10275b89b5a81_p3 : BrLaw.Evidencia.escanearParte salto_inc_1ed10275b89b5a81_s2 salto_inc_1ed10275b89b5a81_c3 = some (salto_inc_1ed10275b89b5a81_s3, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_1ed10275b89b5a81_fim : BrLaw.Evidencia.finalizarScan salto_inc_1ed10275b89b5a81_s3 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_1ed10275b89b5a81 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1ed10275b89b5a81_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ed10275b89b5a81_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ed10275b89b5a81_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ed10275b89b5a81_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ed10275b89b5a81_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_1ed10275b89b5a81_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_1ed10275b89b5a81_fim (by decide +kernel)

-- LO 1655/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 66: XII seguido de XIV
private def salto_inc_336f12564e6377b5_c0 : String := "XII - controlar e fiscalizar procedimentos, produtos e substâncias de\ninteresse da saúde;\n\n\n"
private def salto_inc_336f12564e6377b5_c1 : String := "       Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_336f12564e6377b5_c2 : String := "     www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n\x0c                XIII - controlar os bens de consumo que, direta ou indiretamente, se\n"
private def salto_inc_336f12564e6377b5_c3 : String := "relacionam com a saúde, nas suas diferentes etapas, da produção ao consumo;\n                XIV - fiscalizar o cumprimento das posturas referentes ao poder de"
def salto_inc_336f12564e6377b5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-07-15;1655", sourceId := 1047519151, snapshot := "txt/1047519151.txt", sha256 := "4b48b0b21274ed363dfa6283cd94e847841056dd3a4e96505e942c9ec5d4f9b8", trechoExato := "", inicio := 114281, fim := 114814, linhaInicio := 1855, linhaFim := 1863, ponteiroJson := "", trechoPartes := [salto_inc_336f12564e6377b5_c0, salto_inc_336f12564e6377b5_c1, salto_inc_336f12564e6377b5_c2, salto_inc_336f12564e6377b5_c3] }
private def salto_inc_336f12564e6377b5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 92, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_336f12564e6377b5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_336f12564e6377b5_c0 = some (salto_inc_336f12564e6377b5_s0, [(.cabecalho .inciso 1200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_336f12564e6377b5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 189, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_336f12564e6377b5_p1 : BrLaw.Evidencia.escanearParte salto_inc_336f12564e6377b5_s0 salto_inc_336f12564e6377b5_c1 = some (salto_inc_336f12564e6377b5_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_336f12564e6377b5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 375, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_336f12564e6377b5_p2 : BrLaw.Evidencia.escanearParte salto_inc_336f12564e6377b5_s1 salto_inc_336f12564e6377b5_c2 = some (salto_inc_336f12564e6377b5_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_336f12564e6377b5_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 533, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_336f12564e6377b5_p3 : BrLaw.Evidencia.escanearParte salto_inc_336f12564e6377b5_s2 salto_inc_336f12564e6377b5_c3 = some (salto_inc_336f12564e6377b5_s3, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_336f12564e6377b5_fim : BrLaw.Evidencia.finalizarScan salto_inc_336f12564e6377b5_s3 = some (.cabecalho .inciso 1400 false, false) := by decide +kernel
theorem salto_inc_336f12564e6377b5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_336f12564e6377b5_evidencia .inciso 1200 1400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_336f12564e6377b5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_336f12564e6377b5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_336f12564e6377b5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_336f12564e6377b5_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_336f12564e6377b5_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_336f12564e6377b5_fim (by decide +kernel)

end BrLaw.Achados.Nsr
