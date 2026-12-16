import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Pbg

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Pbg

-- PRT 32/2018 | verificada_no_kernel | Artigo duplicado: Art. 3
private def dup_a98c53ba628f1fb6_c0 : String := "Art. 3º. Considerando a vacância do Cargo de Vereador, em decorrência\nda licença concedida com base no Artigo anterior, fica considerado em exercício,\n"
private def dup_a98c53ba628f1fb6_c1 : String := "durante o período em que perdurar a licença do titular, ao Senhor Ademir José\nHanauer, na condição de Suplente.\n\nArt. 3º. Esta PORTARIA entra em vigor na data de sua publicação,"
def dup_a98c53ba628f1fb6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2018-10-16;32", sourceId := 1772951798, snapshot := "txt/1772951798.txt", sha256 := "f5f39efcbc3dce4f3a336ce35996e02590ff166af2d8794aafd1f148ae84a6d6", trechoExato := "", inicio := 932, fim := 1260, linhaInicio := 25, linhaFim := 30, ponteiroJson := "", trechoPartes := [dup_a98c53ba628f1fb6_c0, dup_a98c53ba628f1fb6_c1] }
private def dup_a98c53ba628f1fb6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem dup_a98c53ba628f1fb6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_a98c53ba628f1fb6_c0 = some (dup_a98c53ba628f1fb6_s0, [(.cabecalho .artigo 300 false, false), (.texto, false)]) := by decide +kernel
private def dup_a98c53ba628f1fb6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 65, Char.ofNat 73, Char.ofNat 82, Char.ofNat 65, Char.ofNat 84, Char.ofNat 82, Char.ofNat 79, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 46, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 328, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem dup_a98c53ba628f1fb6_p1 : BrLaw.Evidencia.escanearParte dup_a98c53ba628f1fb6_s0 dup_a98c53ba628f1fb6_c1 = some (dup_a98c53ba628f1fb6_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem dup_a98c53ba628f1fb6_fim : BrLaw.Evidencia.finalizarScan dup_a98c53ba628f1fb6_s1 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem dup_a98c53ba628f1fb6 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_a98c53ba628f1fb6_evidencia .artigo [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_a98c53ba628f1fb6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_a98c53ba628f1fb6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_a98c53ba628f1fb6_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_a98c53ba628f1fb6_fim (by decide +kernel)

-- DL 73/2025 | verificada_no_kernel | Artigo duplicado: Art. 2
private def dup_ae777e7b01ca9fc3_c0 : String := "Art. 2º. A ausência deverá ser comunicada previamente a este Poder\n\nLegislativo, informando os motivos da viagem para fora do País.\n\n"
private def dup_ae777e7b01ca9fc3_c1 : String := "Art. 2º Este decreto entra em vigor ma data de sua publicação."
def dup_ae777e7b01ca9fc3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:decreto.legislativo:2025;73", sourceId := 576199979, snapshot := "txt/576199979.txt", sha256 := "213de1507c0a2a36ff968241f63dcde13e4c1157a284b279ed755f7b5ee3a996", trechoExato := "", inicio := 648, fim := 843, linhaInicio := 24, linhaFim := 28, ponteiroJson := "", trechoPartes := [dup_ae777e7b01ca9fc3_c0, dup_ae777e7b01ca9fc3_c1] }
private def dup_ae777e7b01ca9fc3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 133, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem dup_ae777e7b01ca9fc3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_ae777e7b01ca9fc3_c0 = some (dup_ae777e7b01ca9fc3_s0, [(.cabecalho .artigo 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_ae777e7b01ca9fc3_f1 : List Char := [Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 186, Char.ofNat 50, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def dup_ae777e7b01ca9fc3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_ae777e7b01ca9fc3_f1 :: dup_ae777e7b01ca9fc3_s0.curFragsRev, charCount := 195, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem dup_ae777e7b01ca9fc3_p1 : BrLaw.Evidencia.escanearParte dup_ae777e7b01ca9fc3_s0 dup_ae777e7b01ca9fc3_c1 = some (dup_ae777e7b01ca9fc3_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_ae777e7b01ca9fc3_s0) (p := dup_ae777e7b01ca9fc3_c1) (frag := dup_ae777e7b01ca9fc3_f1) (n := 62) (by decide +kernel) rfl (by decide)
private theorem dup_ae777e7b01ca9fc3_fim : BrLaw.Evidencia.finalizarScan dup_ae777e7b01ca9fc3_s1 = some (.cabecalho .artigo 200 false, false) := by decide +kernel
theorem dup_ae777e7b01ca9fc3 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_ae777e7b01ca9fc3_evidencia .artigo [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_ae777e7b01ca9fc3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_ae777e7b01ca9fc3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_ae777e7b01ca9fc3_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_ae777e7b01ca9fc3_fim (by decide +kernel)

end BrLaw.Achados.Pbg
