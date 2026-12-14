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

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 43: I seguido de IV
private def salto_inc_1fe7926075bd2651_c0 : String := "I — priorizar a acessibilidade de pedestres, ciclistas, pessoas com\nnecessidades especiais e pessoas com mobilidade reduzida ao transporte motorizado;\n\n"
private def salto_inc_1fe7926075bd2651_c1 : String := "IN — viabilizar o acesso ao transporte público a toda a população;\n\nNI — priorizar o transporte coletivo sobre o individual;\n\n"
private def salto_inc_1fe7926075bd2651_c2 : String := "IV — reduzir a necessidade de deslocamentos dentro do Município;"
def salto_inc_1fe7926075bd2651_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 35522, fim := 35864, linhaInicio := 890, linhaFim := 897, ponteiroJson := "", trechoPartes := [salto_inc_1fe7926075bd2651_c0, salto_inc_1fe7926075bd2651_c1, salto_inc_1fe7926075bd2651_c2] }
private def salto_inc_1fe7926075bd2651_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 152, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1fe7926075bd2651_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_1fe7926075bd2651_c0 = some (salto_inc_1fe7926075bd2651_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1fe7926075bd2651_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 278, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1fe7926075bd2651_p1 : BrLaw.Evidencia.escanearParte salto_inc_1fe7926075bd2651_s0 salto_inc_1fe7926075bd2651_c1 = some (salto_inc_1fe7926075bd2651_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1fe7926075bd2651_f2 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 122, Char.ofNat 117, Char.ofNat 100, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_1fe7926075bd2651_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_1fe7926075bd2651_f2 :: salto_inc_1fe7926075bd2651_s1.curFragsRev, charCount := 342, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1fe7926075bd2651_p2 : BrLaw.Evidencia.escanearParte salto_inc_1fe7926075bd2651_s1 salto_inc_1fe7926075bd2651_c2 = some (salto_inc_1fe7926075bd2651_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_1fe7926075bd2651_s1) (p := salto_inc_1fe7926075bd2651_c2) (frag := salto_inc_1fe7926075bd2651_f2) (n := 64) (by decide +kernel) rfl (by decide)
private theorem salto_inc_1fe7926075bd2651_fim : BrLaw.Evidencia.finalizarScan salto_inc_1fe7926075bd2651_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_1fe7926075bd2651 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1fe7926075bd2651_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1fe7926075bd2651_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1fe7926075bd2651_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1fe7926075bd2651_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_1fe7926075bd2651_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_1fe7926075bd2651_fim (by decide +kernel)

-- LO 60/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_5807d592a6ce640e_c0 : String := "I— a valorização do ser humano e a melhoria da qualidade de vida, por meio\nda inclusão social e implementação de políticas públicas de forma eficiente, eficaz e com\n"
private def salto_inc_5807d592a6ce640e_c1 : String := "efetividade em todas as áreas e setores;\n\nH — a participação da sociedade na administração e gestão pública, com\n"
private def salto_inc_5807d592a6ce640e_c2 : String := "transparência e controle social, por meio de diálogo permanente com servidores, cidadãos\nem fóruns, conselhos e conferências setoriais, sindicatos, associações, entidades e\n"
private def salto_inc_5807d592a6ce640e_c3 : String := "organizações não-governamentais;\n\nHI — o desenvolvimento econômico com sustentabilidade socioambiental\n"
private def salto_inc_5807d592a6ce640e_c4 : String := "planejado, integrado e implementado por meio de políticas públicas estruturantes;\n\nIV — a melhoria da qualidade do ensino com a conclusão da construção da"
def salto_inc_5807d592a6ce640e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2020-09-10;60", sourceId := 1612, snapshot := "txt/1612.txt", sha256 := "33261a7b0ed134fe02caf76d22caee1e71e476effa65d77352f6097d5a7b9597", trechoExato := "", inicio := 1731, fim := 2439, linhaInicio := 55, linhaFim := 67, ponteiroJson := "", trechoPartes := [salto_inc_5807d592a6ce640e_c0, salto_inc_5807d592a6ce640e_c1, salto_inc_5807d592a6ce640e_c2, salto_inc_5807d592a6ce640e_c3, salto_inc_5807d592a6ce640e_c4] }
private def salto_inc_5807d592a6ce640e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 165, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5807d592a6ce640e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5807d592a6ce640e_c0 = some (salto_inc_5807d592a6ce640e_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5807d592a6ce640e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 278, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5807d592a6ce640e_p1 : BrLaw.Evidencia.escanearParte salto_inc_5807d592a6ce640e_s0 salto_inc_5807d592a6ce640e_c1 = some (salto_inc_5807d592a6ce640e_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5807d592a6ce640e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 451, lineCount := 7, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_5807d592a6ce640e_p2 : BrLaw.Evidencia.escanearParte salto_inc_5807d592a6ce640e_s1 salto_inc_5807d592a6ce640e_c2 = some (salto_inc_5807d592a6ce640e_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5807d592a6ce640e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 554, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5807d592a6ce640e_p3 : BrLaw.Evidencia.escanearParte salto_inc_5807d592a6ce640e_s2 salto_inc_5807d592a6ce640e_c3 = some (salto_inc_5807d592a6ce640e_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5807d592a6ce640e_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 117, Char.ofNat 108, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 105, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 104, Char.ofNat 108, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 708, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5807d592a6ce640e_p4 : BrLaw.Evidencia.escanearParte salto_inc_5807d592a6ce640e_s3 salto_inc_5807d592a6ce640e_c4 = some (salto_inc_5807d592a6ce640e_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_5807d592a6ce640e_fim : BrLaw.Evidencia.finalizarScan salto_inc_5807d592a6ce640e_s4 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_5807d592a6ce640e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5807d592a6ce640e_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5807d592a6ce640e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5807d592a6ce640e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5807d592a6ce640e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5807d592a6ce640e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5807d592a6ce640e_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5807d592a6ce640e_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5807d592a6ce640e_fim (by decide +kernel)

-- LO 2495/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: VII seguido de IX
def salto_inc_887da88f86313998_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-09-27;2495", sourceId := 2340, snapshot := "txt/2340.txt", sha256 := "e26d2148a3fdbb091f98cade0b3d6e3541fba205d7c5d0b29703f6f79c7380fb", trechoExato := "VII - o Anexo de Riscos Fiscais; e\n\nIX - as disposições gerais.", inicio := 1411, fim := 1474, linhaInicio := 42, linhaFim := 44, ponteiroJson := "" }
theorem salto_inc_887da88f86313998 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_887da88f86313998_evidencia .inciso 700 900 := by decide +kernel

-- LO 2257/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: VII seguido de IX
def salto_inc_bdbe03bece77239c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-04-25;2257", sourceId := 1184, snapshot := "txt/1184.txt", sha256 := "03ea22cd6ffd1fb6fc5f3f48f75885e3801430d275449ce52e65d6a1fbb92410", trechoExato := "VII - segurança nos deslocamentos, para promoção da saúde e\ngarantia da vida;\n\nIX - eficiência, eficácia e efetividade na circulação urbana e na", inicio := 1858, fim := 2002, linhaInicio := 54, linhaFim := 57, ponteiroJson := "" }
theorem salto_inc_bdbe03bece77239c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_bdbe03bece77239c_evidencia .inciso 700 900 := by decide +kernel

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
def salto_inc_df1ecc6c1354b6c6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "II — desenvolvimento sustentável;\n\nIV — gestão democrática e participativa;", inicio := 6757, fim := 6832, linhaInicio := 161, linhaFim := 163, ponteiroJson := "" }
theorem salto_inc_df1ecc6c1354b6c6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_df1ecc6c1354b6c6_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Tol
