import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 288/2001 | verificada_no_kernel | Salto na numeração de artigos: Art. 3 seguido de Art. 5
private def salto_art_dbcd395bae184fe1_c0 : String := "Artigo 3° -No prazo de 30 dias de sua realização. o Poder Executivo\n           encaminhará. para conhecimento. cópia dos instrumentos finnados à Câmara Municipal.\n\n\n\n\n"
private def salto_art_dbcd395bae184fe1_c1 : String := "                                                                                                 é restrita ao\n           exercício de 200 I.\n"
private def salto_art_dbcd395bae184fe1_c2 : String := "\x0c                      Prefeitura do                 M unicfpio             de   Mercedes\n                                                    Estado   do   Paran4\n\n\n\n\n"
private def salto_art_dbcd395bae184fe1_c3 : String := "                                                                           Lei n.\" 288/01 Fls. 11\n\n\n\n                       Artigo 5° - Esta Lei entrara em vigor na data de sua publicac;:ao,"
def salto_art_dbcd395bae184fe1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2001-03-08;288", sourceId := 834914298833, snapshot := "txt/834914298833.txt", sha256 := "f704d37897a80c8c40926638a93f4a8926ec120aa19503bd0f4e90731d2c0397", trechoExato := "", inicio := 2205, fim := 2871, linhaInicio := 49, linhaFim := 67, ponteiroJson := "", trechoPartes := [salto_art_dbcd395bae184fe1_c0, salto_art_dbcd395bae184fe1_c1, salto_art_dbcd395bae184fe1_c2, salto_art_dbcd395bae184fe1_c3] }
private def salto_art_dbcd395bae184fe1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 167, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_dbcd395bae184fe1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_dbcd395bae184fe1_c0 = some (salto_art_dbcd395bae184fe1_s0, [(.cabecalho .artigo 300 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_dbcd395bae184fe1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 309, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_dbcd395bae184fe1_p1 : BrLaw.Evidencia.escanearParte salto_art_dbcd395bae184fe1_s0 salto_art_dbcd395bae184fe1_c1 = some (salto_art_dbcd395bae184fe1_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_dbcd395bae184fe1_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 476, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_dbcd395bae184fe1_p2 : BrLaw.Evidencia.escanearParte salto_art_dbcd395bae184fe1_s1 salto_art_dbcd395bae184fe1_c2 = some (salto_art_dbcd395bae184fe1_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_dbcd395bae184fe1_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 111, Char.ofNat 97, Char.ofNat 58, Char.ofNat 59, Char.ofNat 99, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 176, Char.ofNat 53, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 666, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem salto_art_dbcd395bae184fe1_p3 : BrLaw.Evidencia.escanearParte salto_art_dbcd395bae184fe1_s2 salto_art_dbcd395bae184fe1_c3 = some (salto_art_dbcd395bae184fe1_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_dbcd395bae184fe1_fim : BrLaw.Evidencia.finalizarScan salto_art_dbcd395bae184fe1_s3 = some (.cabecalho .artigo 500 false, false) := by decide +kernel
theorem salto_art_dbcd395bae184fe1 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_dbcd395bae184fe1_evidencia .artigo 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_dbcd395bae184fe1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_dbcd395bae184fe1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_dbcd395bae184fe1_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_dbcd395bae184fe1_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_dbcd395bae184fe1_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_dbcd395bae184fe1_fim (by decide +kernel)

end BrLaw.Achados.Mer
