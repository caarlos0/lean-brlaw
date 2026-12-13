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

-- LO 1169/2012 | verificada_no_kernel | Salto na numeração de alíneas em Art. 3, inciso I: e) seguida de g)
private def salto_ali_8b9632746b3909a8_c0 : String := "e) administra\x1fo, opera\x1fo, manuten\x1fo, recupera\x1fo e expansao dos sistemas de\nagua e esgoto;\nn treinamento e aperfe*\",mento de pessoal;\n"
private def salto_ali_8b9632746b3909a8_c1 : String := "g) fonnula\x1fo da polilica tarifaria dos serv*,\" de agua e esgoto;"
def salto_ali_8b9632746b3909a8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2012-07-23;1169", sourceId := 292176650318, snapshot := "txt/292176650318.txt", sha256 := "729d4e7910ae8770d64ee7f540602414d1bee23bb3a34e006a3af86d40d5f453", trechoExato := "", inicio := 2718, fim := 2915, linhaInicio := 50, linhaFim := 53, ponteiroJson := "", trechoPartes := [salto_ali_8b9632746b3909a8_c0, salto_ali_8b9632746b3909a8_c1] }
private def salto_ali_8b9632746b3909a8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 133, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_8b9632746b3909a8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_8b9632746b3909a8_c0 = some (salto_ali_8b9632746b3909a8_s0, [(.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_8b9632746b3909a8_f1 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 116, Char.ofNat 111, Char.ofNat 103, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 103, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 34, Char.ofNat 44, Char.ofNat 42, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 102, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 108, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 31, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 110, Char.ofNat 110, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 41, Char.ofNat 103]
private def salto_ali_8b9632746b3909a8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_ali_8b9632746b3909a8_f1 :: salto_ali_8b9632746b3909a8_s0.curFragsRev, charCount := 197, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_8b9632746b3909a8_p1 : BrLaw.Evidencia.escanearParte salto_ali_8b9632746b3909a8_s0 salto_ali_8b9632746b3909a8_c1 = some (salto_ali_8b9632746b3909a8_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_ali_8b9632746b3909a8_s0) (p := salto_ali_8b9632746b3909a8_c1) (frag := salto_ali_8b9632746b3909a8_f1) (n := 64) (by decide +kernel) rfl (by decide)
private theorem salto_ali_8b9632746b3909a8_fim : BrLaw.Evidencia.finalizarScan salto_ali_8b9632746b3909a8_s1 = some (.cabecalho .alinea 700 false, false) := by decide +kernel
theorem salto_ali_8b9632746b3909a8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_8b9632746b3909a8_evidencia .alinea 500 700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_8b9632746b3909a8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_8b9632746b3909a8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_8b9632746b3909a8_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_8b9632746b3909a8_fim (by decide +kernel)

-- LO 1169/2012 | verificada_no_kernel | Salto na numeração de alíneas em Art. 3, inciso I: h) seguida de j)
private def salto_ali_c16e69e778cd842d_c0 : String := "h) intercambio com entidades afins, participa\x1fo em cursos, seminarios e eventos\ncorrelatos;\nQ implementa\x1fo de programas de saneamento rural, constru\x1fo de melhorias\n"
private def salto_ali_c16e69e778cd842d_c1 : String := "sanitflrias e proposi9ilo de 5Olu\"oes conjuntas agua\x1foto-m6dulo sanitflrio;\nj) desenvolvimento de planos, programas e projetos conjuntos destinados a"
def salto_ali_c16e69e778cd842d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2012-07-23;1169", sourceId := 292176650318, snapshot := "txt/292176650318.txt", sha256 := "729d4e7910ae8770d64ee7f540602414d1bee23bb3a34e006a3af86d40d5f453", trechoExato := "", inicio := 2916, fim := 3229, linhaInicio := 54, linhaFim := 58, ponteiroJson := "", trechoPartes := [salto_ali_c16e69e778cd842d_c0, salto_ali_c16e69e778cd842d_c1] }
private def salto_ali_c16e69e778cd842d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 164, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_c16e69e778cd842d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_c16e69e778cd842d_c0 = some (salto_ali_c16e69e778cd842d_s0, [(.cabecalho .alinea 800 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_c16e69e778cd842d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 117, Char.ofNat 106, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 118, Char.ofNat 108, Char.ofNat 111, Char.ofNat 118, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 106]], charCount := 313, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_c16e69e778cd842d_p1 : BrLaw.Evidencia.escanearParte salto_ali_c16e69e778cd842d_s0 salto_ali_c16e69e778cd842d_c1 = some (salto_ali_c16e69e778cd842d_s1, [(.texto, false)]) := by decide +kernel
private theorem salto_ali_c16e69e778cd842d_fim : BrLaw.Evidencia.finalizarScan salto_ali_c16e69e778cd842d_s1 = some (.cabecalho .alinea 1000 false, false) := by decide +kernel
theorem salto_ali_c16e69e778cd842d : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_c16e69e778cd842d_evidencia .alinea 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_c16e69e778cd842d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_c16e69e778cd842d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_c16e69e778cd842d_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_c16e69e778cd842d_fim (by decide +kernel)

end BrLaw.Achados.Mer
