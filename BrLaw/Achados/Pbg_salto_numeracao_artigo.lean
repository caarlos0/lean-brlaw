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

-- PRT 6/2026 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_44bd4a531007b8f0_c0 : String := "Art. 1º. REENQUADRAR, o Servidor Estável, ocupante de Cargo do Quadro Próprio do Poder\nLegislativo, conforme Anexo | desta Portaria, à título de Progressão Funcional, resultante da\n"
private def salto_art_44bd4a531007b8f0_c1 : String := "avaliação de Desempenho, realizada no período de 12 de janeiro de 2024 à 11 de janeiro de\n2026.\n\n“Art. 28 Esta Progressão tem efeito, a partir de 11 de janeiro de 2026.\n\n"
private def salto_art_44bd4a531007b8f0_c2 : String := "Art. 3º Esta Portaria entra em vigor na data de sua publicação, revogando-se as disposições"
def salto_art_44bd4a531007b8f0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2026-01-29;6", sourceId := 316301662, snapshot := "txt/316301662.txt", sha256 := "c1eefce60ffb439501a1e4156ae6d991abb03f50a2946f1cf2416e715b22901f", trechoExato := "", inicio := 310, fim := 752, linhaInicio := 11, linhaFim := 18, ponteiroJson := "", trechoPartes := [salto_art_44bd4a531007b8f0_c0, salto_art_44bd4a531007b8f0_c1, salto_art_44bd4a531007b8f0_c2] }
private def salto_art_44bd4a531007b8f0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 2, prevRefArt := true, prevRefSub := true }
private theorem salto_art_44bd4a531007b8f0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_44bd4a531007b8f0_c0 = some (salto_art_44bd4a531007b8f0_s0, [(.cabecalho .artigo 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_44bd4a531007b8f0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 351, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_art_44bd4a531007b8f0_p1 : BrLaw.Evidencia.escanearParte salto_art_44bd4a531007b8f0_s0 salto_art_44bd4a531007b8f0_c1 = some (salto_art_44bd4a531007b8f0_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_44bd4a531007b8f0_f2 : List Char := [Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 45, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 103, Char.ofNat 111, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_44bd4a531007b8f0_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_44bd4a531007b8f0_f2 :: salto_art_44bd4a531007b8f0_s1.curFragsRev, charCount := 442, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_art_44bd4a531007b8f0_p2 : BrLaw.Evidencia.escanearParte salto_art_44bd4a531007b8f0_s1 salto_art_44bd4a531007b8f0_c2 = some (salto_art_44bd4a531007b8f0_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_44bd4a531007b8f0_s1) (p := salto_art_44bd4a531007b8f0_c2) (frag := salto_art_44bd4a531007b8f0_f2) (n := 91) (by decide +kernel) rfl (by decide)
private theorem salto_art_44bd4a531007b8f0_fim : BrLaw.Evidencia.finalizarScan salto_art_44bd4a531007b8f0_s2 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_44bd4a531007b8f0 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_44bd4a531007b8f0_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_44bd4a531007b8f0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_44bd4a531007b8f0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_44bd4a531007b8f0_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_44bd4a531007b8f0_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_44bd4a531007b8f0_fim (by decide +kernel)

-- PRT 4/2019 | verificada_no_kernel | Salto na numeração de artigos: Art. 2 seguido de Art. 20
private def salto_art_8cdc33497de0715b_c0 : String := "Art. 2º. As reuniões ordinárias das respectivas Comissões\nPermanentes, serão realizadas conjuntamente, todas as terças-feiras,\n"
private def salto_art_8cdc33497de0715b_c1 : String := "às 17:45 horas, na Sala de Reuniões da Câmara Municipal, sob a\nPresidência do Presidente da Comissão de Justiça e Redação.\n\n"
private def salto_art_8cdc33497de0715b_c2 : String := "Art. 20. Este PORTARIA entra em vigor na data de sua publicação."
def salto_art_8cdc33497de0715b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;pato.bragado:municipal:prt:2019-02-11;4", sourceId := 1119311974, snapshot := "txt/1119311974.txt", sha256 := "a90ca81daa8ae89c857e3afbe674826ef641a15101458ab699324a65a44cb67c", trechoExato := "", inicio := 1214, fim := 1529, linhaInicio := 49, linhaFim := 54, ponteiroJson := "", trechoPartes := [salto_art_8cdc33497de0715b_c0, salto_art_8cdc33497de0715b_c1, salto_art_8cdc33497de0715b_c2] }
private def salto_art_8cdc33497de0715b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 127, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_8cdc33497de0715b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_8cdc33497de0715b_c0 = some (salto_art_8cdc33497de0715b_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_8cdc33497de0715b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 251, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8cdc33497de0715b_p1 : BrLaw.Evidencia.escanearParte salto_art_8cdc33497de0715b_s0 salto_art_8cdc33497de0715b_c1 = some (salto_art_8cdc33497de0715b_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_8cdc33497de0715b_f2 : List Char := [Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 65, Char.ofNat 73, Char.ofNat 82, Char.ofNat 65, Char.ofNat 84, Char.ofNat 82, Char.ofNat 79, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 46, Char.ofNat 48, Char.ofNat 50, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_8cdc33497de0715b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_8cdc33497de0715b_f2 :: salto_art_8cdc33497de0715b_s1.curFragsRev, charCount := 315, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8cdc33497de0715b_p2 : BrLaw.Evidencia.escanearParte salto_art_8cdc33497de0715b_s1 salto_art_8cdc33497de0715b_c2 = some (salto_art_8cdc33497de0715b_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_8cdc33497de0715b_s1) (p := salto_art_8cdc33497de0715b_c2) (frag := salto_art_8cdc33497de0715b_f2) (n := 64) (by decide +kernel) rfl (by decide)
private theorem salto_art_8cdc33497de0715b_fim : BrLaw.Evidencia.finalizarScan salto_art_8cdc33497de0715b_s2 = some (.cabecalho .artigo 2000 false, false) := by decide +kernel
theorem salto_art_8cdc33497de0715b : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_8cdc33497de0715b_evidencia .artigo 200 2000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8cdc33497de0715b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8cdc33497de0715b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8cdc33497de0715b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_8cdc33497de0715b_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_8cdc33497de0715b_fim (by decide +kernel)

end BrLaw.Achados.Pbg
