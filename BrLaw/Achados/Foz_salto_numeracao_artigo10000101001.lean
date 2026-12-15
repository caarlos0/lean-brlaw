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

-- LO 2866/2003 | verificada_no_kernel | Salto na numeração de artigos: Art. 4 seguido de Art. 6
private def salto_art_369a7f5954e56010_c0 : String := "Art. 4° O Chefe do Executivo Municipal regulamentará         a presente Lei no prazo de\n          sessenta dias, contados da data de sua publicação.\n\n\n\n"
private def salto_art_369a7f5954e56010_c1 : String := "•                Art. 5° Esta Lei entra em vigor na data de sua publicação .\n\n\n                 Art. 6° Revogadas as disposições em contrário."
def salto_art_369a7f5954e56010_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-12-17;2866", sourceId := 4978, snapshot := "txt/4978.txt", sha256 := "2696e8b27fcdc6197844c20dc79f07d53a7921852399f0450ac0e8a93da2c438", trechoExato := "", inicio := 1718, fim := 2012, linhaInicio := 39, linhaFim := 47, ponteiroJson := "", trechoPartes := [salto_art_369a7f5954e56010_c0, salto_art_369a7f5954e56010_c1] }
private def salto_art_369a7f5954e56010_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 152, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_369a7f5954e56010_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_369a7f5954e56010_c0 = some (salto_art_369a7f5954e56010_s0, [(.cabecalho .artigo 400 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_369a7f5954e56010_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 111, Char.ofNat 118, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 176, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 294, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_369a7f5954e56010_p1 : BrLaw.Evidencia.escanearParte salto_art_369a7f5954e56010_s0 salto_art_369a7f5954e56010_c1 = some (salto_art_369a7f5954e56010_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_369a7f5954e56010_fim : BrLaw.Evidencia.finalizarScan salto_art_369a7f5954e56010_s1 = some (.cabecalho .artigo 600 false, false) := by decide +kernel
theorem salto_art_369a7f5954e56010 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_369a7f5954e56010_evidencia .artigo 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_369a7f5954e56010_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_369a7f5954e56010_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_369a7f5954e56010_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_369a7f5954e56010_fim (by decide +kernel)

end BrLaw.Achados.Foz
