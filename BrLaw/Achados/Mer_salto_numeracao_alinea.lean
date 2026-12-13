import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1169/2012 | verificada_no_kernel | Salto na numeração de alíneas em Art. 3, inciso I: h) seguida de j)
private def salto_ali_688497d49d2258d5_c0 : String := "h) intercambio com entidades afins, participa\x1fo em cursos, seminarios e eventos\ncorrelatos;\n\n\n       Q implementa\x1fo de programas de saneamento rural, constru\x1fo de melhorias\n"
private def salto_ali_688497d49d2258d5_c1 : String := "sanitflrias e proposi9ilo de 5Olu\"oes conjuntas agua\x1foto-m6dulo sanitflrio;\n\n       j) desenvolvimento    de   planos,    programas        e    projetos    conjuntos   destinados   a"
def salto_ali_688497d49d2258d5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2012-07-23;1169", sourceId := 292176650318, snapshot := "txt/292176650318.txt", sha256 := "f5198db9696c461ae8ef85d169bbc5cd224b0590e12537716e29975fda630d0b", trechoExato := "", inicio := 3774, fim := 4129, linhaInicio := 81, linhaFim := 88, ponteiroJson := "", trechoPartes := [salto_ali_688497d49d2258d5_c0, salto_ali_688497d49d2258d5_c1] }
private def salto_ali_688497d49d2258d5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 173, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_688497d49d2258d5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_688497d49d2258d5_c0 = some (salto_ali_688497d49d2258d5_s0, [(.cabecalho .alinea 800 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_688497d49d2258d5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 117, Char.ofNat 106, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 118, Char.ofNat 108, Char.ofNat 111, Char.ofNat 118, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 106, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 355, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_688497d49d2258d5_p1 : BrLaw.Evidencia.escanearParte salto_ali_688497d49d2258d5_s0 salto_ali_688497d49d2258d5_c1 = some (salto_ali_688497d49d2258d5_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_ali_688497d49d2258d5_fim : BrLaw.Evidencia.finalizarScan salto_ali_688497d49d2258d5_s1 = some (.cabecalho .alinea 1000 false, false) := by decide +kernel
theorem salto_ali_688497d49d2258d5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_688497d49d2258d5_evidencia .alinea 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_688497d49d2258d5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_688497d49d2258d5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_688497d49d2258d5_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_688497d49d2258d5_fim (by decide +kernel)

-- LO 1169/2012 | verificada_no_kernel | Salto na numeração de alíneas em Art. 3, inciso I: e) seguida de g)
private def salto_ali_826444d3688254d2_c0 : String := "e) administra\x1fo, opera\x1fo, manuten\x1fo, recupera\x1fo e expansao dos sistemas de\nagua e esgoto;\n\n\n        n treinamento e aperfe*\",mento de pessoal;\n\n\n"
private def salto_ali_826444d3688254d2_c1 : String := "       g) fonnula\x1fo da polilica tarifaria dos serv*,\" de agua e esgoto;"
def salto_ali_826444d3688254d2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2012-07-23;1169", sourceId := 292176650318, snapshot := "txt/292176650318.txt", sha256 := "f5198db9696c461ae8ef85d169bbc5cd224b0590e12537716e29975fda630d0b", trechoExato := "", inicio := 3548, fim := 3764, linhaInicio := 72, linhaFim := 79, ponteiroJson := "", trechoPartes := [salto_ali_826444d3688254d2_c0, salto_ali_826444d3688254d2_c1] }
private def salto_ali_826444d3688254d2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 145, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_826444d3688254d2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_826444d3688254d2_c0 = some (salto_ali_826444d3688254d2_s0, [(.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_826444d3688254d2_f1 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 116, Char.ofNat 111, Char.ofNat 103, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 103, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 34, Char.ofNat 44, Char.ofNat 42, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 102, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 108, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 31, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 110, Char.ofNat 110, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 41, Char.ofNat 103, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_ali_826444d3688254d2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_ali_826444d3688254d2_f1 :: salto_ali_826444d3688254d2_s0.curFragsRev, charCount := 216, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_826444d3688254d2_p1 : BrLaw.Evidencia.escanearParte salto_ali_826444d3688254d2_s0 salto_ali_826444d3688254d2_c1 = some (salto_ali_826444d3688254d2_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_ali_826444d3688254d2_s0) (p := salto_ali_826444d3688254d2_c1) (frag := salto_ali_826444d3688254d2_f1) (n := 71) (by decide +kernel) rfl (by decide)
private theorem salto_ali_826444d3688254d2_fim : BrLaw.Evidencia.finalizarScan salto_ali_826444d3688254d2_s1 = some (.cabecalho .alinea 700 false, false) := by decide +kernel
theorem salto_ali_826444d3688254d2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_826444d3688254d2_evidencia .alinea 500 700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_826444d3688254d2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_826444d3688254d2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_826444d3688254d2_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_826444d3688254d2_fim (by decide +kernel)

end BrLaw.Achados.Mer
