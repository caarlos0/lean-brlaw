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

-- LO 3651/2005 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 4
private def salto_art_c8efd5c34f76516a_c0 : String := "Art. 2º - Os recursos de que trata o artigo anterior, serão provenientes\nda redução da interferência financeira programada para o Fundo Municipal de\n"
private def salto_art_c8efd5c34f76516a_c1 : String := "Desenvolvimento de Marechal Cândido Rondon — FMD.\n\n“Ar. 3º - Fica, outrossim, o Chefe do Executivo Municipal autorizado a\n"
private def salto_art_c8efd5c34f76516a_c2 : String := "alterar, no que couber, a Lei nº 3.562, de 06 de julho de 2004 [Lei de Diretrizes Or-\nçamentárias — LDO), bem como proceder as adequações na programação cons-\n\n"
private def salto_art_c8efd5c34f76516a_c3 : String := ": tante nos Anexos | e II, do Plano Plurianual, para o exercício financeiro de 2005, com\nrelação ao disposto nesta Lei.\n\n"
private def salto_art_c8efd5c34f76516a_c4 : String := "Art. 4º - Fica, ainda, o Prefeito autorizado a promover a inclusão na"
def salto_art_c8efd5c34f76516a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2005-12-22;3651", sourceId := 15645, snapshot := "txt/15645.txt", sha256 := "70740322158687856eb661993696a0be55cfb450c9579395a1f26772d6ecf6b1", trechoExato := "", inicio := 732, fim := 1353, linhaInicio := 28, linhaFim := 39, ponteiroJson := "", trechoPartes := [salto_art_c8efd5c34f76516a_c0, salto_art_c8efd5c34f76516a_c1, salto_art_c8efd5c34f76516a_c2, salto_art_c8efd5c34f76516a_c3, salto_art_c8efd5c34f76516a_c4] }
private def salto_art_c8efd5c34f76516a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 149, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c8efd5c34f76516a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_c8efd5c34f76516a_c0 = some (salto_art_c8efd5c34f76516a_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_c8efd5c34f76516a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 271, lineCount := 5, prevRefArt := true, prevRefSub := false }
private theorem salto_art_c8efd5c34f76516a_p1 : BrLaw.Evidencia.escanearParte salto_art_c8efd5c34f76516a_s0 salto_art_c8efd5c34f76516a_c1 = some (salto_art_c8efd5c34f76516a_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c8efd5c34f76516a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 431, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c8efd5c34f76516a_p2 : BrLaw.Evidencia.escanearParte salto_art_c8efd5c34f76516a_s1 salto_art_c8efd5c34f76516a_c2 = some (salto_art_c8efd5c34f76516a_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c8efd5c34f76516a_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 552, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c8efd5c34f76516a_p3 : BrLaw.Evidencia.escanearParte salto_art_c8efd5c34f76516a_s2 salto_art_c8efd5c34f76516a_c3 = some (salto_art_c8efd5c34f76516a_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c8efd5c34f76516a_f4 : List Char := [Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 117, Char.ofNat 108, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 186, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_c8efd5c34f76516a_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_c8efd5c34f76516a_f4 :: salto_art_c8efd5c34f76516a_s3.curFragsRev, charCount := 621, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c8efd5c34f76516a_p4 : BrLaw.Evidencia.escanearParte salto_art_c8efd5c34f76516a_s3 salto_art_c8efd5c34f76516a_c4 = some (salto_art_c8efd5c34f76516a_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_c8efd5c34f76516a_s3) (p := salto_art_c8efd5c34f76516a_c4) (frag := salto_art_c8efd5c34f76516a_f4) (n := 69) (by decide +kernel) rfl (by decide)
private theorem salto_art_c8efd5c34f76516a_fim : BrLaw.Evidencia.finalizarScan salto_art_c8efd5c34f76516a_s4 = some (.cabecalho .artigo 400 false, false) := by decide +kernel
theorem salto_art_c8efd5c34f76516a : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_c8efd5c34f76516a_evidencia .artigo 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c8efd5c34f76516a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c8efd5c34f76516a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c8efd5c34f76516a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c8efd5c34f76516a_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c8efd5c34f76516a_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_c8efd5c34f76516a_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_c8efd5c34f76516a_fim (by decide +kernel)

end BrLaw.Achados.Mcr
