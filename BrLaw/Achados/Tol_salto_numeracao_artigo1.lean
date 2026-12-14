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

-- LO 2651/2023 | verificada_no_kernel | Salto na numeração de artigos: Art. 57 seguido de Art. 61
private def salto_art_2bb87b0378f138b8_c0 : String := "Art. 57-..\n\nParágrafo único - Caberá à COMURB sugerir ao Chefe do Poder Executivo\najustes, atualizações e alterações na regulamentação da legislação de uso e ocupação\n"
private def salto_art_2bb87b0378f138b8_c1 : String := "do solo urbano e rural.\n\nArt. 61-.."
def salto_art_2bb87b0378f138b8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-09-05;2651", sourceId := 2524, snapshot := "txt/2524.txt", sha256 := "8c0f2597344b256d9698ea6e9338e4216a8c2d42adca70cfbdcfab5b798bd437", trechoExato := "", inicio := 1450, fim := 1652, linhaInicio := 30, linhaFim := 36, ponteiroJson := "", trechoPartes := [salto_art_2bb87b0378f138b8_c0, salto_art_2bb87b0378f138b8_c1] }
private def salto_art_2bb87b0378f138b8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 167, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_2bb87b0378f138b8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_2bb87b0378f138b8_c0 = some (salto_art_2bb87b0378f138b8_s0, [(.cabecalho .artigo 5700 false, false), (.texto, false), (.cabecalho .paragrafo 1 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_2bb87b0378f138b8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 46, Char.ofNat 45, Char.ofNat 49, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 202, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_2bb87b0378f138b8_p1 : BrLaw.Evidencia.escanearParte salto_art_2bb87b0378f138b8_s0 salto_art_2bb87b0378f138b8_c1 = some (salto_art_2bb87b0378f138b8_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_2bb87b0378f138b8_fim : BrLaw.Evidencia.finalizarScan salto_art_2bb87b0378f138b8_s1 = some (.cabecalho .artigo 6100 false, false) := by decide +kernel
theorem salto_art_2bb87b0378f138b8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_2bb87b0378f138b8_evidencia .artigo 5700 6100 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_2bb87b0378f138b8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_2bb87b0378f138b8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_2bb87b0378f138b8_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_2bb87b0378f138b8_fim (by decide +kernel)

-- LO 9/2014 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_5fe9fb6f6302eace_c0 : String := "Art. 1º — Esta Lei procede à desafetação e autoriza a outorga da\nconcessão de direito real de uso de área à Centralpack Embalagens Ltda.\n\n"
private def salto_art_5fe9fb6f6302eace_c1 : String := "o Art. 2º — Fica desafetado de bem de uso especial para bem de uso\ndominical o lote urbano nº 309 da quadra nº 93, com área de 9.632,00 m? (nove mil\n"
private def salto_art_5fe9fb6f6302eace_c2 : String := "seiscentos e trinta e dois metros quadrados), situado no Loteamento Centro Industrial\nMoveleiro José Luiz Salles, nesta cidade, possuindo as seguintes confrontações:\n\n"
private def salto_art_5fe9fb6f6302eace_c3 : String := "I — a Nordeste, com as Chácaras nºs 28 e 29, na extensão de 86,00\nmetros;\n\nI - a Leste, com a Rua Antônio Comarella, na extensão de 112,00\nmetros;\n\n"
private def salto_art_5fe9fb6f6302eace_c4 : String := "HJ — a Sudoeste, com a Rua Angelo Luiz Parizotto, na extensão de\n86,00 metros;\n\nIV — a Noroeste, com a Rua Mário Marchiori, na extensão de\n112,00 metros.\n\n"
private def salto_art_5fe9fb6f6302eace_c5 : String := "Art. 3º — Fica, também, o Município de Toledo autorizado a"
def salto_art_5fe9fb6f6302eace_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-02-26;9", sourceId := 26, snapshot := "txt/26.txt", sha256 := "88f909e1acb8130793f6f7379c7d0993192b5c10e7b207dd83dad770bd5d94e5", trechoExato := "", inicio := 364, fim := 1179, linhaInicio := 11, linhaFim := 31, ponteiroJson := "", trechoPartes := [salto_art_5fe9fb6f6302eace_c0, salto_art_5fe9fb6f6302eace_c1, salto_art_5fe9fb6f6302eace_c2, salto_art_5fe9fb6f6302eace_c3, salto_art_5fe9fb6f6302eace_c4, salto_art_5fe9fb6f6302eace_c5] }
private def salto_art_5fe9fb6f6302eace_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 138, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_art_5fe9fb6f6302eace_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_5fe9fb6f6302eace_c0 = some (salto_art_5fe9fb6f6302eace_s0, [(.cabecalho .artigo 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_5fe9fb6f6302eace_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 287, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_5fe9fb6f6302eace_p1 : BrLaw.Evidencia.escanearParte salto_art_5fe9fb6f6302eace_s0 salto_art_5fe9fb6f6302eace_c1 = some (salto_art_5fe9fb6f6302eace_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_5fe9fb6f6302eace_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 454, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_5fe9fb6f6302eace_p2 : BrLaw.Evidencia.escanearParte salto_art_5fe9fb6f6302eace_s1 salto_art_5fe9fb6f6302eace_c2 = some (salto_art_5fe9fb6f6302eace_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_5fe9fb6f6302eace_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 602, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_5fe9fb6f6302eace_p3 : BrLaw.Evidencia.escanearParte salto_art_5fe9fb6f6302eace_s2 salto_art_5fe9fb6f6302eace_c3 = some (salto_art_5fe9fb6f6302eace_s3, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_5fe9fb6f6302eace_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 757, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_art_5fe9fb6f6302eace_p4 : BrLaw.Evidencia.escanearParte salto_art_5fe9fb6f6302eace_s3 salto_art_5fe9fb6f6302eace_c4 = some (salto_art_5fe9fb6f6302eace_s4, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_5fe9fb6f6302eace_f5 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 84, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 44, Char.ofNat 109, Char.ofNat 233, Char.ofNat 98, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_5fe9fb6f6302eace_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_5fe9fb6f6302eace_f5 :: salto_art_5fe9fb6f6302eace_s4.curFragsRev, charCount := 815, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_art_5fe9fb6f6302eace_p5 : BrLaw.Evidencia.escanearParte salto_art_5fe9fb6f6302eace_s4 salto_art_5fe9fb6f6302eace_c5 = some (salto_art_5fe9fb6f6302eace_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_5fe9fb6f6302eace_s4) (p := salto_art_5fe9fb6f6302eace_c5) (frag := salto_art_5fe9fb6f6302eace_f5) (n := 58) (by decide +kernel) rfl (by decide)
private theorem salto_art_5fe9fb6f6302eace_fim : BrLaw.Evidencia.finalizarScan salto_art_5fe9fb6f6302eace_s5 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_5fe9fb6f6302eace : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_5fe9fb6f6302eace_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_5fe9fb6f6302eace_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_5fe9fb6f6302eace_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_5fe9fb6f6302eace_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_5fe9fb6f6302eace_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_5fe9fb6f6302eace_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_5fe9fb6f6302eace_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_5fe9fb6f6302eace_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_5fe9fb6f6302eace_fim (by decide +kernel)

end BrLaw.Achados.Tol
