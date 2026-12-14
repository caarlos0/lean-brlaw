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

-- PRT 6/2026 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_1ca832ef26e4577a_c0 : String := "Art. 1º - Fica revogada a partir desta data a Portaria nº 069/2025, que\ndispunha sobre horário especial de expediente, restabelecendo-se o horário normal\n"
private def salto_art_1ca832ef26e4577a_c1 : String := "de funcionamento da Câmara, das 07h30 às 11h30 e das 13h00 às 17h00.\n\n\n       Art. 3º Esta Portaria entra em vigor na data de sua publicação."
def salto_art_1ca832ef26e4577a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:prt:2026-02-02;6", sourceId := 808, snapshot := "txt/808.txt", sha256 := "c5dd7ff2b0aa89523d5a46fb419ff71a1e098271a2792b1f3e530a7a7cbbd598", trechoExato := "", inicio := 313, fim := 608, linhaInicio := 15, linhaFim := 20, ponteiroJson := "", trechoPartes := [salto_art_1ca832ef26e4577a_c0, salto_art_1ca832ef26e4577a_c1] }
private def salto_art_1ca832ef26e4577a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_1ca832ef26e4577a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_1ca832ef26e4577a_c0 = some (salto_art_1ca832ef26e4577a_s0, [(.cabecalho .artigo 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_1ca832ef26e4577a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 295, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_1ca832ef26e4577a_p1 : BrLaw.Evidencia.escanearParte salto_art_1ca832ef26e4577a_s0 salto_art_1ca832ef26e4577a_c1 = some (salto_art_1ca832ef26e4577a_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_1ca832ef26e4577a_fim : BrLaw.Evidencia.finalizarScan salto_art_1ca832ef26e4577a_s1 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_1ca832ef26e4577a : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_1ca832ef26e4577a_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_1ca832ef26e4577a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_1ca832ef26e4577a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_1ca832ef26e4577a_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_1ca832ef26e4577a_fim (by decide +kernel)

end BrLaw.Achados.Mis
