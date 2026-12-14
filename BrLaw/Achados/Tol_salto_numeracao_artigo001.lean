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

-- LO 2651/2023 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 15
private def salto_art_335039618e154d82_c0 : String := "Art. 2º - À Lei nº 2.366, de 23 de dezembro de 2021, passa a vigorar\ncom as seguintes alterações:\n\n“Art. 14 - Os alvarás de localização e funcionamento de estabelecimento\n"
private def salto_art_335039618e154d82_c1 : String := "comercial, de prestação de serviço ou industrial, somente serão concedidos, precedidos\nde consulta prévia locacional, quando exigível, e desde que observadas as normas\n"
private def salto_art_335039618e154d82_c2 : String := "estabelecidas nesta Lei quanto ao uso do solo previsto para cada zona.\n\nArt. 15 - Os alvarás de localização e funcionamento de usos e atividades"
def salto_art_335039618e154d82_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-09-05;2651", sourceId := 2524, snapshot := "txt/2524.txt", sha256 := "8c0f2597344b256d9698ea6e9338e4216a8c2d42adca70cfbdcfab5b798bd437", trechoExato := "", inicio := 468, fim := 951, linhaInicio := 12, linhaFim := 20, ponteiroJson := "", trechoPartes := [salto_art_335039618e154d82_c0, salto_art_335039618e154d82_c1, salto_art_335039618e154d82_c2] }
private def salto_art_335039618e154d82_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 171, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_335039618e154d82_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_335039618e154d82_c0 = some (salto_art_335039618e154d82_s0, [(.cabecalho .artigo 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_335039618e154d82_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 339, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_335039618e154d82_p1 : BrLaw.Evidencia.escanearParte salto_art_335039618e154d82_s0 salto_art_335039618e154d82_c1 = some (salto_art_335039618e154d82_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_335039618e154d82_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 225, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 53, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 483, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_335039618e154d82_p2 : BrLaw.Evidencia.escanearParte salto_art_335039618e154d82_s1 salto_art_335039618e154d82_c2 = some (salto_art_335039618e154d82_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_335039618e154d82_fim : BrLaw.Evidencia.finalizarScan salto_art_335039618e154d82_s2 = some (.cabecalho .artigo 1500 false, false) := by decide +kernel
theorem salto_art_335039618e154d82 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_335039618e154d82_evidencia .artigo 200 1500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_335039618e154d82_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_335039618e154d82_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_335039618e154d82_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_335039618e154d82_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_335039618e154d82_fim (by decide +kernel)

end BrLaw.Achados.Tol
