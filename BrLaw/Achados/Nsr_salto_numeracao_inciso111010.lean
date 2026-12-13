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

-- LO 2340/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 25: II seguido de IV
private def salto_inc_a50a91e3c904ddea_c0 : String := "II – Redução dos serviços extras (horas extras), executados pelos\nservidores públicos;\n\n"
private def salto_inc_a50a91e3c904ddea_c1 : String := "        Avenida Tucunduva, 833 • CEP: 85930-503 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_a50a91e3c904ddea_c2 : String := "      www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ:   77.116.663/0001-09\n\x0c                           III – Redução do número de estagiários contratados;\n"
private def salto_inc_a50a91e3c904ddea_c3 : String := "                           IV – Redução das despesas com serviços de energia, telefone e"
def salto_inc_a50a91e3c904ddea_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2026-09-30;2340", sourceId := 653592583, snapshot := "txt/653592583.txt", sha256 := "935b716f4acc7425d81c343e0bec7f9b6e6d466533625c82fe901d92879065cc", trechoExato := "", inicio := 20356, fim := 20810, linhaInicio := 390, linhaFim := 396, ponteiroJson := "", trechoPartes := [salto_inc_a50a91e3c904ddea_c0, salto_inc_a50a91e3c904ddea_c1, salto_inc_a50a91e3c904ddea_c2, salto_inc_a50a91e3c904ddea_c3] }
private def salto_inc_a50a91e3c904ddea_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 88, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_a50a91e3c904ddea_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_a50a91e3c904ddea_c0 = some (salto_inc_a50a91e3c904ddea_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_a50a91e3c904ddea_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 185, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_a50a91e3c904ddea_p1 : BrLaw.Evidencia.escanearParte salto_inc_a50a91e3c904ddea_s0 salto_inc_a50a91e3c904ddea_c1 = some (salto_inc_a50a91e3c904ddea_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_a50a91e3c904ddea_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 366, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_a50a91e3c904ddea_p2 : BrLaw.Evidencia.escanearParte salto_inc_a50a91e3c904ddea_s1 salto_inc_a50a91e3c904ddea_c2 = some (salto_inc_a50a91e3c904ddea_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_a50a91e3c904ddea_f3 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 110, Char.ofNat 111, Char.ofNat 102, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 105, Char.ofNat 103, Char.ofNat 114, Char.ofNat 101, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 231, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 100, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_a50a91e3c904ddea_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_a50a91e3c904ddea_f3 :: salto_inc_a50a91e3c904ddea_s2.curFragsRev, charCount := 454, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_a50a91e3c904ddea_p3 : BrLaw.Evidencia.escanearParte salto_inc_a50a91e3c904ddea_s2 salto_inc_a50a91e3c904ddea_c3 = some (salto_inc_a50a91e3c904ddea_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_a50a91e3c904ddea_s2) (p := salto_inc_a50a91e3c904ddea_c3) (frag := salto_inc_a50a91e3c904ddea_f3) (n := 88) (by decide +kernel) rfl (by decide)
private theorem salto_inc_a50a91e3c904ddea_fim : BrLaw.Evidencia.finalizarScan salto_inc_a50a91e3c904ddea_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_a50a91e3c904ddea : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_a50a91e3c904ddea_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_a50a91e3c904ddea_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_a50a91e3c904ddea_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_a50a91e3c904ddea_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_a50a91e3c904ddea_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_a50a91e3c904ddea_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_a50a91e3c904ddea_fim (by decide +kernel)

-- LO 2208/2024 | verificada_no_kernel | Salto na numeração de incisos em Art. 16: III seguido de V
private def salto_inc_b77f20a645bf1b33_c0 : String := "III - Recursos provenientes de empréstimos externos e internos para programas\nde habitação;\n\n\n"
private def salto_inc_b77f20a645bf1b33_c1 : String := "            Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_b77f20a645bf1b33_c2 : String := "          www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n"
private def salto_inc_b77f20a645bf1b33_c3 : String := "\x0c             IV - Contribuições e doações de pessoas físicas ou jurídicas, entidades e\norganismos de cooperação nacionais ou internacionais;\n\n"
private def salto_inc_b77f20a645bf1b33_c4 : String := "               V - Receitas operacionais e patrimoniais de operações realizadas com recursos"
def salto_inc_b77f20a645bf1b33_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2024-02-27;2208", sourceId := 793946075, snapshot := "txt/793946075.txt", sha256 := "ba588540f4ad1b62d7dc2005b9907b4ac1faeb3b4fc985c90600c8d18afc0b93", trechoExato := "", inicio := 16295, fim := 16828, linhaInicio := 346, linhaFim := 355, ponteiroJson := "", trechoPartes := [salto_inc_b77f20a645bf1b33_c0, salto_inc_b77f20a645bf1b33_c1, salto_inc_b77f20a645bf1b33_c2, salto_inc_b77f20a645bf1b33_c3, salto_inc_b77f20a645bf1b33_c4] }
private def salto_inc_b77f20a645bf1b33_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 94, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b77f20a645bf1b33_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_b77f20a645bf1b33_c0 = some (salto_inc_b77f20a645bf1b33_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_b77f20a645bf1b33_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 195, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b77f20a645bf1b33_p1 : BrLaw.Evidencia.escanearParte salto_inc_b77f20a645bf1b33_s0 salto_inc_b77f20a645bf1b33_c1 = some (salto_inc_b77f20a645bf1b33_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_b77f20a645bf1b33_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 298, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b77f20a645bf1b33_p2 : BrLaw.Evidencia.escanearParte salto_inc_b77f20a645bf1b33_s1 salto_inc_b77f20a645bf1b33_c2 = some (salto_inc_b77f20a645bf1b33_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_b77f20a645bf1b33_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 441, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b77f20a645bf1b33_p3 : BrLaw.Evidencia.escanearParte salto_inc_b77f20a645bf1b33_s2 salto_inc_b77f20a645bf1b33_c3 = some (salto_inc_b77f20a645bf1b33_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_b77f20a645bf1b33_f4 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_b77f20a645bf1b33_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_b77f20a645bf1b33_f4 :: salto_inc_b77f20a645bf1b33_s3.curFragsRev, charCount := 533, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b77f20a645bf1b33_p4 : BrLaw.Evidencia.escanearParte salto_inc_b77f20a645bf1b33_s3 salto_inc_b77f20a645bf1b33_c4 = some (salto_inc_b77f20a645bf1b33_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_b77f20a645bf1b33_s3) (p := salto_inc_b77f20a645bf1b33_c4) (frag := salto_inc_b77f20a645bf1b33_f4) (n := 92) (by decide +kernel) rfl (by decide)
private theorem salto_inc_b77f20a645bf1b33_fim : BrLaw.Evidencia.finalizarScan salto_inc_b77f20a645bf1b33_s4 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_b77f20a645bf1b33 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_b77f20a645bf1b33_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b77f20a645bf1b33_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b77f20a645bf1b33_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b77f20a645bf1b33_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b77f20a645bf1b33_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b77f20a645bf1b33_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_b77f20a645bf1b33_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_b77f20a645bf1b33_fim (by decide +kernel)

end BrLaw.Achados.Nsr
