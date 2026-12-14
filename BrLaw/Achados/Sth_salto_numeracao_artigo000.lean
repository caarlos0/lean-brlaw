import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3084/2023 | verificada_no_kernel | Salto na numeração de artigos: Art. 16 seguido de Art. 18
private def salto_art_6328145dc8d141a6_c0 : String := "Art. 16. O servidor de cargo de provimento efetivo designado para\nassumir o cargo de Agente Político, poderá optar pelo subsídio previsto em Lei ou a\n"
private def salto_art_6328145dc8d141a6_c1 : String := "critério da autoridade competente, a concessão de gratificação, no percentual de 50%\nsobre os vencimentos do cargo de provimento efetivo em que estiver lotado o servidor.\n\n"
private def salto_art_6328145dc8d141a6_c2 : String := "$ 1º O valor correspondente à gratificação cumulado ao vencimento\ndo servidor, não poderá ultrapassar o valor percebido pelo cargo de provimento em\nComissão CC-1.\n\n"
private def salto_art_6328145dc8d141a6_c3 : String := "8 2º Nas situações em que, o percentual de gratificação somad\nvencimento do servidor, ultrapassar o limite estipulado, o valor deverá ser redúzido\n"
private def salto_art_6328145dc8d141a6_c4 : String := "até o limite estabelecido no parágrafo primeiro deste artigo.\n\nRua Paraguai, 1401 - Caixa Postal 03 - Fone/Fax (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paranã\n"
private def salto_art_6328145dc8d141a6_c5 : String := "Home Page: http://www .santahelena.pr.gov.br\n\nA Município de Santa Helena\n\nEstado do Paraná - CNPJ - 76.206.457/0001-19\n\n"
private def salto_art_6328145dc8d141a6_c6 : String := "temporariamente ou excepcionalmente as funções de Secretário Municipal, quando\nse fizer necessária a substituição em caráter temporário e provisório, e, devidamente\n"
private def salto_art_6328145dc8d141a6_c7 : String := "justificado, fará jus ao vencimento do cargo assumido pelo período que for designado.\n\nArt. 18. A percepção de gratificação será considerada como"
def salto_art_6328145dc8d141a6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-05-25;3084", sourceId := 771, snapshot := "txt/771.txt", sha256 := "025ea65b78b2bfbdcfce42bf8ea44744a1cb5b920b254197d3f03dbabf55c035", trechoExato := "", inicio := 9947, fim := 11177, linhaInicio := 261, linhaFim := 285, ponteiroJson := "", trechoPartes := [salto_art_6328145dc8d141a6_c0, salto_art_6328145dc8d141a6_c1, salto_art_6328145dc8d141a6_c2, salto_art_6328145dc8d141a6_c3, salto_art_6328145dc8d141a6_c4, salto_art_6328145dc8d141a6_c5, salto_art_6328145dc8d141a6_c6, salto_art_6328145dc8d141a6_c7] }
private def salto_art_6328145dc8d141a6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 150, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_6328145dc8d141a6_c0 = some (salto_art_6328145dc8d141a6_s0, [(.cabecalho .artigo 1600 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_6328145dc8d141a6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 322, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p1 : BrLaw.Evidencia.escanearParte salto_art_6328145dc8d141a6_s0 salto_art_6328145dc8d141a6_c1 = some (salto_art_6328145dc8d141a6_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_6328145dc8d141a6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 486, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p2 : BrLaw.Evidencia.escanearParte salto_art_6328145dc8d141a6_s1 salto_art_6328145dc8d141a6_c2 = some (salto_art_6328145dc8d141a6_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_6328145dc8d141a6_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 633, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p3 : BrLaw.Evidencia.escanearParte salto_art_6328145dc8d141a6_s2 salto_art_6328145dc8d141a6_c3 = some (salto_art_6328145dc8d141a6_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_6328145dc8d141a6_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 799, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p4 : BrLaw.Evidencia.escanearParte salto_art_6328145dc8d141a6_s3 salto_art_6328145dc8d141a6_c4 = some (salto_art_6328145dc8d141a6_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_6328145dc8d141a6_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 920, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p5 : BrLaw.Evidencia.escanearParte salto_art_6328145dc8d141a6_s4 salto_art_6328145dc8d141a6_c5 = some (salto_art_6328145dc8d141a6_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_6328145dc8d141a6_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1085, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p6 : BrLaw.Evidencia.escanearParte salto_art_6328145dc8d141a6_s5 salto_art_6328145dc8d141a6_c6 = some (salto_art_6328145dc8d141a6_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_6328145dc8d141a6_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 112, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 46, Char.ofNat 56, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 1230, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem salto_art_6328145dc8d141a6_p7 : BrLaw.Evidencia.escanearParte salto_art_6328145dc8d141a6_s6 salto_art_6328145dc8d141a6_c7 = some (salto_art_6328145dc8d141a6_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_6328145dc8d141a6_fim : BrLaw.Evidencia.finalizarScan salto_art_6328145dc8d141a6_s7 = some (.cabecalho .artigo 1800 false, false) := by decide +kernel
theorem salto_art_6328145dc8d141a6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_6328145dc8d141a6_evidencia .artigo 1600 1800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_6328145dc8d141a6_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_6328145dc8d141a6_s7)))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_6328145dc8d141a6_fim (by decide +kernel)

end BrLaw.Achados.Sth
