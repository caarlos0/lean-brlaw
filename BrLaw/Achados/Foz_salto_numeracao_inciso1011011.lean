import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 2817/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 2, parágrafo único: II seguido de IV
private def salto_inc_5e29bc5b8a7bb849_c0 : String := "II — no ambiente do trabalho, os mobiliários e equipamentos que obrigam a adoção de\nposturas incorretas durante a jornada;\n\n"
private def salto_inc_5e29bc5b8a7bb849_c1 : String := "NI — as condições ambientais de trabalho impróprias, de má iluminação, temperatura\ninadequada, ruídos e vibrações;\n\n"
private def salto_inc_5e29bc5b8a7bb849_c2 : String := "IV — o estresse no ambiente de trabalho, decorrente de condições inade"
def salto_inc_5e29bc5b8a7bb849_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-10-02;2817", sourceId := 5027, snapshot := "txt/5027.txt", sha256 := "4720d6c3cdd948a6060b4b630f2ba67881762fc4d88b005b0829eeaa823daf0e", trechoExato := "", inicio := 1812, fim := 2122, linhaInicio := 46, linhaFim := 52, ponteiroJson := "", trechoPartes := [salto_inc_5e29bc5b8a7bb849_c0, salto_inc_5e29bc5b8a7bb849_c1, salto_inc_5e29bc5b8a7bb849_c2] }
private def salto_inc_5e29bc5b8a7bb849_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 124, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5e29bc5b8a7bb849_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5e29bc5b8a7bb849_c0 = some (salto_inc_5e29bc5b8a7bb849_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5e29bc5b8a7bb849_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 240, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5e29bc5b8a7bb849_p1 : BrLaw.Evidencia.escanearParte salto_inc_5e29bc5b8a7bb849_s0 salto_inc_5e29bc5b8a7bb849_c1 = some (salto_inc_5e29bc5b8a7bb849_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5e29bc5b8a7bb849_f2 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 104, Char.ofNat 108, Char.ofNat 97, Char.ofNat 98, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 98, Char.ofNat 109, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_5e29bc5b8a7bb849_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_5e29bc5b8a7bb849_f2 :: salto_inc_5e29bc5b8a7bb849_s1.curFragsRev, charCount := 310, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5e29bc5b8a7bb849_p2 : BrLaw.Evidencia.escanearParte salto_inc_5e29bc5b8a7bb849_s1 salto_inc_5e29bc5b8a7bb849_c2 = some (salto_inc_5e29bc5b8a7bb849_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_5e29bc5b8a7bb849_s1) (p := salto_inc_5e29bc5b8a7bb849_c2) (frag := salto_inc_5e29bc5b8a7bb849_f2) (n := 70) (by decide +kernel) rfl (by decide)
private theorem salto_inc_5e29bc5b8a7bb849_fim : BrLaw.Evidencia.finalizarScan salto_inc_5e29bc5b8a7bb849_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_5e29bc5b8a7bb849 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5e29bc5b8a7bb849_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5e29bc5b8a7bb849_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5e29bc5b8a7bb849_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5e29bc5b8a7bb849_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5e29bc5b8a7bb849_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5e29bc5b8a7bb849_fim (by decide +kernel)

-- LO 3419/2007 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: II seguido de IV
private def salto_inc_d4bd3f76b8006933_c0 : String := "II - acompanhar o planejamento e avaliar a execução das políticas municipais da acessibilidade à\n"
private def salto_inc_d4bd3f76b8006933_c1 : String := "educação, saúde, trabalho, assistência social, transporte, cultura, turismo, desporto, lazer, urbanismo €\noutras relativas à pessoa com deficiência;\n\n"
private def salto_inc_d4bd3f76b8006933_c2 : String := "IV - acompanhar a elaboração e a execução da proposta orçamentária do Município. sugerindo as"
def salto_inc_d4bd3f76b8006933_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2007-12-19;3419", sourceId := 4327, snapshot := "txt/4327.txt", sha256 := "38bf1fca79b099d9e626eb19b9a185a57c71f4b5e17ad33e512f4e2eca3fadb6", trechoExato := "", inicio := 3587, fim := 3927, linhaInicio := 85, linhaFim := 89, ponteiroJson := "", trechoPartes := [salto_inc_d4bd3f76b8006933_c0, salto_inc_d4bd3f76b8006933_c1, salto_inc_d4bd3f76b8006933_c2] }
private def salto_inc_d4bd3f76b8006933_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 97, lineCount := 1, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_d4bd3f76b8006933_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_d4bd3f76b8006933_c0 = some (salto_inc_d4bd3f76b8006933_s0, [(.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def salto_inc_d4bd3f76b8006933_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 247, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d4bd3f76b8006933_p1 : BrLaw.Evidencia.escanearParte salto_inc_d4bd3f76b8006933_s0 salto_inc_d4bd3f76b8006933_c1 = some (salto_inc_d4bd3f76b8006933_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d4bd3f76b8006933_f2 : List Char := [Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 46, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_d4bd3f76b8006933_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_d4bd3f76b8006933_f2 :: salto_inc_d4bd3f76b8006933_s1.curFragsRev, charCount := 340, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d4bd3f76b8006933_p2 : BrLaw.Evidencia.escanearParte salto_inc_d4bd3f76b8006933_s1 salto_inc_d4bd3f76b8006933_c2 = some (salto_inc_d4bd3f76b8006933_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_d4bd3f76b8006933_s1) (p := salto_inc_d4bd3f76b8006933_c2) (frag := salto_inc_d4bd3f76b8006933_f2) (n := 93) (by decide +kernel) rfl (by decide)
private theorem salto_inc_d4bd3f76b8006933_fim : BrLaw.Evidencia.finalizarScan salto_inc_d4bd3f76b8006933_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_d4bd3f76b8006933 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_d4bd3f76b8006933_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d4bd3f76b8006933_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d4bd3f76b8006933_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d4bd3f76b8006933_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_d4bd3f76b8006933_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_d4bd3f76b8006933_fim (by decide +kernel)

end BrLaw.Achados.Foz
