import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 787/2002 | verificada_no_kernel | Artigo duplicado: Art. 242
private def dup_86f0bb818c139dbe_c0 : String := "Art. 242 – Constitui dívida tributária a proveniente de crédito dessa natureza,\nregularmente inscrita na repartição administrativa competente, depois de esgotado o prazo fixado, para\n"
private def dup_86f0bb818c139dbe_c1 : String := "pagamento pela lei ou por decisão final proferida em processo regular.\n\n                            Parágrafo Único - A fluência de juros de mora não exclui, para os efeitos deste\n"
private def dup_86f0bb818c139dbe_c2 : String := "Artigo, a liquidez do crédito.\n\n\n\n                                                                                                           60\n"
private def dup_86f0bb818c139dbe_c3 : String := "                  ____________________________________________________________\n               Av. Tucunduva, 833 – 85930-000 - Nova Santa Rosa - PR - Fone/Fax: (045) 253-1144\n"
private def dup_86f0bb818c139dbe_c4 : String := "                      http://www.rondonet.com.br/~pmnsr e-mail: pmnsr@rondonet.com.br\n\x0cPrefeitura Municipal\n\n"
private def dup_86f0bb818c139dbe_c5 : String := "                          Art. 242 - A fazenda municipal inscreverá em dívida ativa, a partir do primeiro dia"
def dup_86f0bb818c139dbe_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2002-12-20;787", sourceId := 531973357, snapshot := "txt/531973357.txt", sha256 := "5e4a3e309ce6d031537d8ea0cdaf8910d45b92be95e730368e920b4d8cb5064c", trechoExato := "", inicio := 199224, fim := 200124, linhaInicio := 3646, linhaFim := 3661, ponteiroJson := "", trechoPartes := [dup_86f0bb818c139dbe_c0, dup_86f0bb818c139dbe_c1, dup_86f0bb818c139dbe_c2, dup_86f0bb818c139dbe_c3, dup_86f0bb818c139dbe_c4, dup_86f0bb818c139dbe_c5] }
private def dup_86f0bb818c139dbe_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem dup_86f0bb818c139dbe_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_86f0bb818c139dbe_c0 = some (dup_86f0bb818c139dbe_s0, [(.cabecalho .artigo 24200 false, false), (.texto, false)]) := by decide +kernel
private def dup_86f0bb818c139dbe_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 363, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem dup_86f0bb818c139dbe_p1 : BrLaw.Evidencia.escanearParte dup_86f0bb818c139dbe_s0 dup_86f0bb818c139dbe_c1 = some (dup_86f0bb818c139dbe_s1, [(.texto, false), (.texto, false), (.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def dup_86f0bb818c139dbe_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 507, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem dup_86f0bb818c139dbe_p2 : BrLaw.Evidencia.escanearParte dup_86f0bb818c139dbe_s1 dup_86f0bb818c139dbe_c2 = some (dup_86f0bb818c139dbe_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_86f0bb818c139dbe_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 682, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem dup_86f0bb818c139dbe_p3 : BrLaw.Evidencia.escanearParte dup_86f0bb818c139dbe_s2 dup_86f0bb818c139dbe_c3 = some (dup_86f0bb818c139dbe_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def dup_86f0bb818c139dbe_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 791, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem dup_86f0bb818c139dbe_p4 : BrLaw.Evidencia.escanearParte dup_86f0bb818c139dbe_s3 dup_86f0bb818c139dbe_c4 = some (dup_86f0bb818c139dbe_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_86f0bb818c139dbe_f5 : List Char := [Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 237, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 122, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 50, Char.ofNat 52, Char.ofNat 50, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def dup_86f0bb818c139dbe_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_86f0bb818c139dbe_f5 :: dup_86f0bb818c139dbe_s4.curFragsRev, charCount := 900, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem dup_86f0bb818c139dbe_p5 : BrLaw.Evidencia.escanearParte dup_86f0bb818c139dbe_s4 dup_86f0bb818c139dbe_c5 = some (dup_86f0bb818c139dbe_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_86f0bb818c139dbe_s4) (p := dup_86f0bb818c139dbe_c5) (frag := dup_86f0bb818c139dbe_f5) (n := 109) (by decide +kernel) rfl (by decide)
private theorem dup_86f0bb818c139dbe_fim : BrLaw.Evidencia.finalizarScan dup_86f0bb818c139dbe_s5 = some (.cabecalho .artigo 24200 false, false) := by decide +kernel
theorem dup_86f0bb818c139dbe : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_86f0bb818c139dbe_evidencia .artigo [24200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_86f0bb818c139dbe_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_86f0bb818c139dbe_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_86f0bb818c139dbe_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_86f0bb818c139dbe_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_86f0bb818c139dbe_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_86f0bb818c139dbe_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_86f0bb818c139dbe_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_86f0bb818c139dbe_fim (by decide +kernel)

end BrLaw.Achados.Nsr
