import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mis

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mis

-- RES 6/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 20: II seguido de IV
def salto_inc_065451fb8ab0900e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-09-28;6", sourceId := 866, snapshot := "txt/866.txt", sha256 := "19d9a709a12ec7e142ae6edc39c9173bfd456e00244c3f3ef0735961375e02a9", trechoExato := "II - cronograma;\nIV - metas;", inicio := 5173, fim := 5201, linhaInicio := 165, linhaFim := 166, ponteiroJson := "" }
theorem salto_inc_065451fb8ab0900e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_065451fb8ab0900e_evidencia .inciso 200 400 := by decide +kernel

-- DL 12/2024 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: IV seguido de VI
private def salto_inc_091a817b500d2711_c0 : String := "IV – Noite Natalina do dia 26/11/2024 em Dom Armando: R$ 5.897,66\n(cinco mil oitocentos e noventa e sete reais e sessenta e seis centavos) de som e\niluminação;\n"
private def salto_inc_091a817b500d2711_c1 : String := "\x0c      V – Noite Natalina do dia 27/11/2024 em Portão do Ocoy: R$ 5.897,66\n(cinco mil oitocentos e noventa e sete reais e sessenta e seis centavos) de som e\niluminação;\n"
private def salto_inc_091a817b500d2711_c2 : String := "      VI – Espetáculo Cia Municipal de Dança do dia 01/12/2024 na Praça"
def salto_inc_091a817b500d2711_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:decreto.legislativo:2024-10-15;12", sourceId := 686, snapshot := "txt/686.txt", sha256 := "eaa59c3b35ef1be88fd2460755a953402e675bb05712c6592aceacd0a17a2778", trechoExato := "", inicio := 1534, fim := 1934, linhaInicio := 30, linhaFim := 36, ponteiroJson := "", trechoPartes := [salto_inc_091a817b500d2711_c0, salto_inc_091a817b500d2711_c1, salto_inc_091a817b500d2711_c2] }
private def salto_inc_091a817b500d2711_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_091a817b500d2711_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_091a817b500d2711_c0 = some (salto_inc_091a817b500d2711_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_091a817b500d2711_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 329, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_091a817b500d2711_p1 : BrLaw.Evidencia.escanearParte salto_inc_091a817b500d2711_s0 salto_inc_091a817b500d2711_c1 = some (salto_inc_091a817b500d2711_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_091a817b500d2711_f2 : List Char := [Char.ofNat 97, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 52, Char.ofNat 50, Char.ofNat 48, Char.ofNat 50, Char.ofNat 47, Char.ofNat 50, Char.ofNat 49, Char.ofNat 47, Char.ofNat 49, Char.ofNat 48, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 68, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 67, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 225, Char.ofNat 116, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_091a817b500d2711_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_091a817b500d2711_f2 :: salto_inc_091a817b500d2711_s1.curFragsRev, charCount := 400, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_091a817b500d2711_p2 : BrLaw.Evidencia.escanearParte salto_inc_091a817b500d2711_s1 salto_inc_091a817b500d2711_c2 = some (salto_inc_091a817b500d2711_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_091a817b500d2711_s1) (p := salto_inc_091a817b500d2711_c2) (frag := salto_inc_091a817b500d2711_f2) (n := 71) (by decide +kernel) rfl (by decide)
private theorem salto_inc_091a817b500d2711_fim : BrLaw.Evidencia.finalizarScan salto_inc_091a817b500d2711_s2 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_091a817b500d2711 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_091a817b500d2711_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_091a817b500d2711_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_091a817b500d2711_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_091a817b500d2711_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_091a817b500d2711_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_091a817b500d2711_fim (by decide +kernel)

-- RES 7/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_2a7ade2d8fc10cc8_c0 : String := "II — a atualização permanente quanto à legislação, aos processos legislativos, à\ngestão pública, ao controle interno, à transparência e à ética;\n"
private def salto_inc_2a7ade2d8fc10cc8_c1 : String := "HI — o aprimoramento da eficiência administrativa e da qualidade da atividade\nlegislativa;\nIV — a prevenção de falhas administrativas e o fortalecimento da governança"
def salto_inc_2a7ade2d8fc10cc8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-10-26;7", sourceId := 876, snapshot := "txt/876.txt", sha256 := "b1cfcffa0c42df1479953e76621ab3a8d12227416096eb52a43db5e4b5402d61", trechoExato := "", inicio := 877, fim := 1188, linhaInicio := 18, linhaFim := 22, ponteiroJson := "", trechoPartes := [salto_inc_2a7ade2d8fc10cc8_c0, salto_inc_2a7ade2d8fc10cc8_c1] }
private def salto_inc_2a7ade2d8fc10cc8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 145, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2a7ade2d8fc10cc8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_2a7ade2d8fc10cc8_c0 = some (salto_inc_2a7ade2d8fc10cc8_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2a7ade2d8fc10cc8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 110, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 103, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 104, Char.ofNat 108, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 311, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2a7ade2d8fc10cc8_p1 : BrLaw.Evidencia.escanearParte salto_inc_2a7ade2d8fc10cc8_s0 salto_inc_2a7ade2d8fc10cc8_c1 = some (salto_inc_2a7ade2d8fc10cc8_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_2a7ade2d8fc10cc8_fim : BrLaw.Evidencia.finalizarScan salto_inc_2a7ade2d8fc10cc8_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_2a7ade2d8fc10cc8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2a7ade2d8fc10cc8_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2a7ade2d8fc10cc8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2a7ade2d8fc10cc8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_2a7ade2d8fc10cc8_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_2a7ade2d8fc10cc8_fim (by decide +kernel)

-- RES 11/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 23: II seguido de IV
def salto_inc_50ed886d34e602ea_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;11", sourceId := 886, snapshot := "txt/886.txt", sha256 := "33fc48233652b4d9e0471ebfe2271239b9898bddb47a3a16673583b3cdbb52e5", trechoExato := "II — encaminhar as informações ao SIC dentro dos prazos estabelecidos;\nIV — informar a inexistência da informação ou a impossibilidade de seu", inicio := 9661, fim := 9802, linhaInicio := 196, linhaFim := 197, ponteiroJson := "" }
theorem salto_inc_50ed886d34e602ea : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_50ed886d34e602ea_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Mis
