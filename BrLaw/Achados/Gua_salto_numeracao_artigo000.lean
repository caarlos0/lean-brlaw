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

-- LO 1601/2008 | verificada_no_kernel | Salto na numeração de artigos: Art. 10 seguido de Art. 14
private def salto_art_260e65f29277f44d_c0 : String := "Art. 10. Considerando o Crédito Adicional Especial porgexcesso de arrecadação,\n"
private def salto_art_260e65f29277f44d_c1 : String := "cuja criação fora autorizada no artigo anterior, fica suplementada a seguinte rubrica e programação orçamentária no\n\nvalor de R$ 450,00 (quatrocentos e cinquenta reais).\n"
private def salto_art_260e65f29277f44d_c2 : String := "Jabiaa Persi Umbro +\n\nPREFEITO MUNICIPAL\n“ AV. CEL, OTÁVIO TOSTA, 126 - CENTRO - CEP 85,980-000 - TELEFAX: (44) 3642-9900 - www.guaira,pr.gov.br - GUAÍRA - PARANÁ - ia:\n\ntugas Menumental\n"
private def salto_art_260e65f29277f44d_c3 : String := "\nEstado do Paraná\nPrefeitura Municipal de Guaíra\n\nseguintes rubricas e programação orçamentária:\n\nÓRGÃO 9 —|SECRETARIA MUNICIPAL DE AÇÃO SOCIAL\n\n"
private def salto_art_260e65f29277f44d_c4 : String := "UNIDADE 2 DEPARTAMENTO DE ASSISTÊNCIA SOCIAL\n\nFUNÇÃO 8 — |ASSISTÊNCIA SOCIAL\n\nSUB-FUNÇÃO 243 |ASSISTÊNCIA A CRIANÇA E AO ADOLESCENTE\n\n"
private def salto_art_260e65f29277f44d_c5 : String := "PROGRAMA 40 [INVESTIMENTO SOCIAL NO CONSELHO TUTELAR\n\npipe ea 2056 |Manutenção do Conselho Tutelar\n\nFonte 1000 |Recursos Ordinários (livres)\n\nELEMENTO DE DESPESAS\n\n"
private def salto_art_260e65f29277f44d_c6 : String := "33.90.30.00 Material de Consumo 1.050,00\n\n44.90.52.00 Equipamentos e Material Permanente 520,00\nTOTAL 1.570,00\n\n"
private def salto_art_260e65f29277f44d_c7 : String := "Art. 14. Os recursos necessários à suplementação da rubrica prevista no artigo"
def salto_art_260e65f29277f44d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-11-04;1601", sourceId := 2522, snapshot := "txt/2522.txt", sha256 := "c64426fb8c75b57497129c45fc479a910980c3084e3f2fcc1aa27db00d220e37", trechoExato := "", inicio := 7099, fim := 8168, linhaInicio := 216, linhaFim := 253, ponteiroJson := "", trechoPartes := [salto_art_260e65f29277f44d_c0, salto_art_260e65f29277f44d_c1, salto_art_260e65f29277f44d_c2, salto_art_260e65f29277f44d_c3, salto_art_260e65f29277f44d_c4, salto_art_260e65f29277f44d_c5, salto_art_260e65f29277f44d_c6, salto_art_260e65f29277f44d_c7] }
private def salto_art_260e65f29277f44d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 79, lineCount := 1, prevRefArt := true, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_260e65f29277f44d_c0 = some (salto_art_260e65f29277f44d_s0, [(.cabecalho .artigo 1000 false, false)]) := by decide +kernel
private def salto_art_260e65f29277f44d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 249, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p1 : BrLaw.Evidencia.escanearParte salto_art_260e65f29277f44d_s0 salto_art_260e65f29277f44d_c1 = some (salto_art_260e65f29277f44d_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_260e65f29277f44d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 436, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p2 : BrLaw.Evidencia.escanearParte salto_art_260e65f29277f44d_s1 salto_art_260e65f29277f44d_c2 = some (salto_art_260e65f29277f44d_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_260e65f29277f44d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 581, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p3 : BrLaw.Evidencia.escanearParte salto_art_260e65f29277f44d_s2 salto_art_260e65f29277f44d_c3 = some (salto_art_260e65f29277f44d_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_260e65f29277f44d_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 715, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p4 : BrLaw.Evidencia.escanearParte salto_art_260e65f29277f44d_s3 salto_art_260e65f29277f44d_c4 = some (salto_art_260e65f29277f44d_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_260e65f29277f44d_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 879, lineCount := 32, prevRefArt := false, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p5 : BrLaw.Evidencia.escanearParte salto_art_260e65f29277f44d_s4 salto_art_260e65f29277f44d_c5 = some (salto_art_260e65f29277f44d_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_260e65f29277f44d_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 991, lineCount := 37, prevRefArt := false, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p6 : BrLaw.Evidencia.escanearParte salto_art_260e65f29277f44d_s5 salto_art_260e65f29277f44d_c6 = some (salto_art_260e65f29277f44d_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_260e65f29277f44d_f7 : List Char := [Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 114, Char.ofNat 98, Char.ofNat 117, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 46, Char.ofNat 52, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_260e65f29277f44d_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_260e65f29277f44d_f7 :: salto_art_260e65f29277f44d_s6.curFragsRev, charCount := 1069, lineCount := 37, prevRefArt := false, prevRefSub := false }
private theorem salto_art_260e65f29277f44d_p7 : BrLaw.Evidencia.escanearParte salto_art_260e65f29277f44d_s6 salto_art_260e65f29277f44d_c7 = some (salto_art_260e65f29277f44d_s7, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_260e65f29277f44d_s6) (p := salto_art_260e65f29277f44d_c7) (frag := salto_art_260e65f29277f44d_f7) (n := 78) (by decide +kernel) rfl (by decide)
private theorem salto_art_260e65f29277f44d_fim : BrLaw.Evidencia.finalizarScan salto_art_260e65f29277f44d_s7 = some (.cabecalho .artigo 1400 false, false) := by decide +kernel
theorem salto_art_260e65f29277f44d : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_260e65f29277f44d_evidencia .artigo 1000 1400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_260e65f29277f44d_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_260e65f29277f44d_s7)))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_260e65f29277f44d_fim (by decide +kernel)

-- LO 2087/2019 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_6e5f43b5cd72bffb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-04-11;2087", sourceId := 339, snapshot := "txt/339.txt", sha256 := "2bee076c054276f896045f3c0ea626a873c2462cb51577b4792b54b84ff099a3", trechoExato := "Art. 1º. O artigo 150 da Lei Municipal nº 2.024/2017 passa a vigorar com as seguintes alterações:\nArt. 3º. Esta Lei entra em vigor na data de sua publicação.", inicio := 291, fim := 448, linhaInicio := 3, linhaFim := 4, ponteiroJson := "" }
theorem salto_art_6e5f43b5cd72bffb : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_6e5f43b5cd72bffb_evidencia .artigo 100 300 := by decide +kernel

end BrLaw.Achados.Gua
