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

-- LC 49/2019 | verificada_no_kernel | Salto na numeração de artigos: Art. 7 seguido de Art. 9
private def salto_art_69faf45cb90ef11d_c0 : String := "Art. 7º Para os parcelamentos do solo com área superior a 100.000m?\n\na (cem mil metros quadrados), deverá ser exigido o Estudo de Impacto de Vizinhança\nE -— ElV.\n"
private def salto_art_69faf45cb90ef11d_c1 : String := "Es Art. 8º É proibido parcelamento do solo para fins urbanos na Zona Rural\n= do Município.\n\n81º A Zona Rural somente poderá ser parcelada para fins de atividades\ná agropecuárias.\nm\n\n"
private def salto_art_69faf45cb90ef11d_c2 : String := "82º O parcelamento da Zona Rural deverá obedecer ao estabelecido para o\nE Município pelo Instituto Nacional de Colonização e Reforma Agrária - INCRA.\n\n"
private def salto_art_69faf45cb90ef11d_c3 : String := "83º É requisito para o parcelamento na Zona Rural criar uma Área de\nReserva Legal dentro do próprio imóvel, ou por meio das opções previsto no Código\n"
private def salto_art_69faf45cb90ef11d_c4 : String := "Florestal Brasileiro, previamente aprovada pelo órgão ambiental estadual.\n\nRe :\na CAPÍTULO IV\n' DOS REQUISITOS TÉCNICOS, URBANÍSTICOS, SANITÁRIOS E AMBIENTAIS\n\nSEÇÃO |\n"
private def salto_art_69faf45cb90ef11d_c5 : String := "DOS CONCEITOS GERAIS\n\nArt.9º Os projetos de loteamento deverão obedecer às seguintes"
def salto_art_69faf45cb90ef11d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "", inicio := 9565, fim := 10462, linhaInicio := 244, linhaFim := 269, ponteiroJson := "", trechoPartes := [salto_art_69faf45cb90ef11d_c0, salto_art_69faf45cb90ef11d_c1, salto_art_69faf45cb90ef11d_c2, salto_art_69faf45cb90ef11d_c3, salto_art_69faf45cb90ef11d_c4, salto_art_69faf45cb90ef11d_c5] }
private def salto_art_69faf45cb90ef11d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_69faf45cb90ef11d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_69faf45cb90ef11d_c0 = some (salto_art_69faf45cb90ef11d_s0, [(.cabecalho .artigo 700 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_69faf45cb90ef11d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 344, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_69faf45cb90ef11d_p1 : BrLaw.Evidencia.escanearParte salto_art_69faf45cb90ef11d_s0 salto_art_69faf45cb90ef11d_c1 = some (salto_art_69faf45cb90ef11d_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_69faf45cb90ef11d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 495, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_69faf45cb90ef11d_p2 : BrLaw.Evidencia.escanearParte salto_art_69faf45cb90ef11d_s1 salto_art_69faf45cb90ef11d_c2 = some (salto_art_69faf45cb90ef11d_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_69faf45cb90ef11d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 645, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem salto_art_69faf45cb90ef11d_p3 : BrLaw.Evidencia.escanearParte salto_art_69faf45cb90ef11d_s2 salto_art_69faf45cb90ef11d_c3 = some (salto_art_69faf45cb90ef11d_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_69faf45cb90ef11d_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 813, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem salto_art_69faf45cb90ef11d_p4 : BrLaw.Evidencia.escanearParte salto_art_69faf45cb90ef11d_s3 salto_art_69faf45cb90ef11d_c4 = some (salto_art_69faf45cb90ef11d_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_69faf45cb90ef11d_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 224, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 186, Char.ofNat 57, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 897, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem salto_art_69faf45cb90ef11d_p5 : BrLaw.Evidencia.escanearParte salto_art_69faf45cb90ef11d_s4 salto_art_69faf45cb90ef11d_c5 = some (salto_art_69faf45cb90ef11d_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_69faf45cb90ef11d_fim : BrLaw.Evidencia.finalizarScan salto_art_69faf45cb90ef11d_s5 = some (.cabecalho .artigo 900 false, false) := by decide +kernel
theorem salto_art_69faf45cb90ef11d : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_69faf45cb90ef11d_evidencia .artigo 700 900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_69faf45cb90ef11d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_69faf45cb90ef11d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_69faf45cb90ef11d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_69faf45cb90ef11d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_69faf45cb90ef11d_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_69faf45cb90ef11d_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_69faf45cb90ef11d_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_69faf45cb90ef11d_fim (by decide +kernel)

end BrLaw.Achados.Mer
