import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LC 139/2021 | verificada_no_kernel | Salto na numeração de artigos: Art. 139 seguido de Art. 141
private def salto_art_7b01b8750421c403_c0 : String := "Art. 139. À propaganda eleitoral seguirá o disposto na legislação eleitoral e\nseus regulamentos.\n\nAm. 140. É proibido afixar cartazes, faixas, ou outras formas de anúncio,\n"
private def salto_art_7b01b8750421c403_c1 : String := "inclusive por meio de cabos ou fios, em postes e árvores localizados nos logradouros\npúblicos, salvo em datas festivas OU ocasiões especiais e desde que não prejudiquem o\n"
private def salto_art_7b01b8750421c403_c2 : String := "trânsito, a depender do expresso consentimento do Município.\n\nArt. 141. Não será permitida a instalação de totens em vias e logradouros"
def salto_art_7b01b8750421c403_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2021-12-09;139", sourceId := 10486, snapshot := "txt/10486.txt", sha256 := "4b8086e29d3a70a8a6c050904711d866cd35dc2475f0953dacdfaba07f1773a6", trechoExato := "", inicio := 59558, fim := 60036, linhaInicio := 1455, linhaFim := 1463, ponteiroJson := "", trechoPartes := [salto_art_7b01b8750421c403_c0, salto_art_7b01b8750421c403_c1, salto_art_7b01b8750421c403_c2] }
private def salto_art_7b01b8750421c403_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 172, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem salto_art_7b01b8750421c403_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_7b01b8750421c403_c0 = some (salto_art_7b01b8750421c403_s0, [(.cabecalho .artigo 13900 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_7b01b8750421c403_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 343, lineCount := 6, prevRefArt := true, prevRefSub := false }
private theorem salto_art_7b01b8750421c403_p1 : BrLaw.Evidencia.escanearParte salto_art_7b01b8750421c403_s0 salto_art_7b01b8750421c403_c1 = some (salto_art_7b01b8750421c403_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_7b01b8750421c403_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 117, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 78, Char.ofNat 32, Char.ofNat 46, Char.ofNat 49, Char.ofNat 52, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 478, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_7b01b8750421c403_p2 : BrLaw.Evidencia.escanearParte salto_art_7b01b8750421c403_s1 salto_art_7b01b8750421c403_c2 = some (salto_art_7b01b8750421c403_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_7b01b8750421c403_fim : BrLaw.Evidencia.finalizarScan salto_art_7b01b8750421c403_s2 = some (.cabecalho .artigo 14100 false, false) := by decide +kernel
theorem salto_art_7b01b8750421c403 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_7b01b8750421c403_evidencia .artigo 13900 14100 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_7b01b8750421c403_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_7b01b8750421c403_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_7b01b8750421c403_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_7b01b8750421c403_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_7b01b8750421c403_fim (by decide +kernel)

-- LO 5701/2026 | verificada_no_kernel | Salto na numeração de artigos: Art. 8 seguido de Art. 11
private def salto_art_e5b81caa493af390_c0 : String := "Art. 8° O Município poderá promover ações de incentivo ao turismo\ncaravanista, tais como:\n(Segue/FIs. 03)\n\nMUNICÍPIO DE MARECHAL CÂNDIDO RONDON  ESTADO DO PARANÁ\n"
private def salto_art_e5b81caa493af390_c1 : String := "(Lei n° 5.701, de 07/07/2026 / Fis. 03)\n1 - divulgação do espaço em roteiros turísticos e plataformas especializadas;\nII - apoio institucional a encontros de motorhomes e trailers;\n"
private def salto_art_e5b81caa493af390_c2 : String := "turísticos do município.  III - integração com o comércio local, rede gastronômica e atrativos\n"
private def salto_art_e5b81caa493af390_c3 : String := "normas complementares de utilização da área e de gestão do espaço destinado aos  Art. 9° O Poder Executivo regulamentará esta Lei no que couber, definindo\nveículos de recreação.\n"
private def salto_art_e5b81caa493af390_c4 : String := "de dotações orçamentárias da Secretaria Municipal de Desenvolvimento Econômico e  Art. 10. As despesas decorrentes da execução desta Lei correrão por conta\n"
private def salto_art_e5b81caa493af390_c5 : String := "Turismo, suplementadas se necessário.\nArt. 11. Esta Lei entra em vigor na data de sua publicação."
def salto_art_e5b81caa493af390_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-07-07;5701", sourceId := 12465, snapshot := "txt/12465.txt", sha256 := "cd9956b32c23e2dd9b49cfb261e5482297b305855152dbfcfa59aa1a434f473f", trechoExato := "", inicio := 4165, fim := 5034, linhaInicio := 77, linhaFim := 90, ponteiroJson := "", trechoPartes := [salto_art_e5b81caa493af390_c0, salto_art_e5b81caa493af390_c1, salto_art_e5b81caa493af390_c2, salto_art_e5b81caa493af390_c3, salto_art_e5b81caa493af390_c4, salto_art_e5b81caa493af390_c5] }
private def salto_art_e5b81caa493af390_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e5b81caa493af390_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_e5b81caa493af390_c0 = some (salto_art_e5b81caa493af390_s0, [(.cabecalho .artigo 800 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e5b81caa493af390_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 343, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e5b81caa493af390_p1 : BrLaw.Evidencia.escanearParte salto_art_e5b81caa493af390_s0 salto_art_e5b81caa493af390_c1 = some (salto_art_e5b81caa493af390_s1, [(.texto, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def salto_art_e5b81caa493af390_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 438, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e5b81caa493af390_p2 : BrLaw.Evidencia.escanearParte salto_art_e5b81caa493af390_s1 salto_art_e5b81caa493af390_c2 = some (salto_art_e5b81caa493af390_s2, [(.texto, false)]) := by decide +kernel
private def salto_art_e5b81caa493af390_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 616, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e5b81caa493af390_p3 : BrLaw.Evidencia.escanearParte salto_art_e5b81caa493af390_s2 salto_art_e5b81caa493af390_c3 = some (salto_art_e5b81caa493af390_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e5b81caa493af390_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 772, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e5b81caa493af390_p4 : BrLaw.Evidencia.escanearParte salto_art_e5b81caa493af390_s3 salto_art_e5b81caa493af390_c4 = some (salto_art_e5b81caa493af390_s4, [(.texto, false)]) := by decide +kernel
private def salto_art_e5b81caa493af390_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 46, Char.ofNat 49, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 869, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e5b81caa493af390_p5 : BrLaw.Evidencia.escanearParte salto_art_e5b81caa493af390_s4 salto_art_e5b81caa493af390_c5 = some (salto_art_e5b81caa493af390_s5, [(.texto, false)]) := by decide +kernel
private theorem salto_art_e5b81caa493af390_fim : BrLaw.Evidencia.finalizarScan salto_art_e5b81caa493af390_s5 = some (.cabecalho .artigo 1100 false, false) := by decide +kernel
theorem salto_art_e5b81caa493af390 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_e5b81caa493af390_evidencia .artigo 800 1100 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e5b81caa493af390_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e5b81caa493af390_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e5b81caa493af390_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e5b81caa493af390_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e5b81caa493af390_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e5b81caa493af390_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_e5b81caa493af390_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_e5b81caa493af390_fim (by decide +kernel)

end BrLaw.Achados.Mcr
