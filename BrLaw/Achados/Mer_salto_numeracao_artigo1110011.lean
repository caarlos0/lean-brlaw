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

-- LC 49/2019 | verificada_no_kernel | Salto na numeração de artigos: Art. 36 seguido de Art. 38
private def salto_art_cd274240e64c61d7_c0 : String := "Art. 36. O projeto de condomínio fechado deverá atender os requisitos\nE técnicos, urbanísticos, sanitários e ambientais definidos no Capítulo IV desta lei.\n\n"
private def salto_art_cd274240e64c61d7_c1 : String := "Es Art. 37. Ao ser registrado no Registro de Imóveis, deverá ser\nespecificado no projeto do condomínio fechado a condição de uso da área somente\nE para este fim.\n\nES CAPÍTULO VI\n"
private def salto_art_cd274240e64c61d7_c2 : String := "A DA CONSULTA PRÉVIA\n\nRua Dr. Oswaldo Cruz, 555 - Fone/Faz (45) 3256-8000 - CEP 85.998-000 - Mercedes - PR.\ne-mail: mercedes mercedes.pr.gov.br - CNPJ 95.719.373/0001-23\n"
private def salto_art_cd274240e64c61d7_c3 : String := "Wwww.mercedes.pr.gov.br\n\nMunicípio de Mercedes\nEstado do Paraná\n\nArt. 38. O interessado em elaborar projeto de parcelamento deverá"
def salto_art_cd274240e64c61d7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "", inicio := 27919, fim := 28554, linhaInicio := 681, linhaFim := 698, ponteiroJson := "", trechoPartes := [salto_art_cd274240e64c61d7_c0, salto_art_cd274240e64c61d7_c1, salto_art_cd274240e64c61d7_c2, salto_art_cd274240e64c61d7_c3] }
private def salto_art_cd274240e64c61d7_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 157, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cd274240e64c61d7_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_cd274240e64c61d7_c0 = some (salto_art_cd274240e64c61d7_s0, [(.cabecalho .artigo 3600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cd274240e64c61d7_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 335, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cd274240e64c61d7_p1 : BrLaw.Evidencia.escanearParte salto_art_cd274240e64c61d7_s0 salto_art_cd274240e64c61d7_c1 = some (salto_art_cd274240e64c61d7_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cd274240e64c61d7_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 505, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cd274240e64c61d7_p2 : BrLaw.Evidencia.escanearParte salto_art_cd274240e64c61d7_s1 salto_art_cd274240e64c61d7_c2 = some (salto_art_cd274240e64c61d7_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cd274240e64c61d7_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 46, Char.ofNat 56, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 635, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cd274240e64c61d7_p3 : BrLaw.Evidencia.escanearParte salto_art_cd274240e64c61d7_s2 salto_art_cd274240e64c61d7_c3 = some (salto_art_cd274240e64c61d7_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_cd274240e64c61d7_fim : BrLaw.Evidencia.finalizarScan salto_art_cd274240e64c61d7_s3 = some (.cabecalho .artigo 3800 false, false) := by decide +kernel
theorem salto_art_cd274240e64c61d7 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_cd274240e64c61d7_evidencia .artigo 3600 3800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cd274240e64c61d7_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cd274240e64c61d7_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cd274240e64c61d7_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cd274240e64c61d7_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_cd274240e64c61d7_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_cd274240e64c61d7_fim (by decide +kernel)

end BrLaw.Achados.Mer
