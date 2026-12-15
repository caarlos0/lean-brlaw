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

-- LO 3474/2008 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 3
private def salto_art_8fe7b67d12c7db81_c0 : String := "Art. 1° Fica declarada de Utilidade Pública, nos termos da Lei Municipal nO 2.643, de 3 de\n"
private def salto_art_8fe7b67d12c7db81_c1 : String := "     setembro de 2002, alterada pelas Leis nO2.675, de 22 de outubro de 2002 e nO3.094, de 22 de agosto de\n     2005, a Associação dos Tenistas de Foz do Iguaçu - ATEFOZ.\n\n"
private def salto_art_8fe7b67d12c7db81_c2 : String := "              Ar!. 2\" A Entidade referida no art. 1° deverá apresentar ao Chefe do Poder Executivo Municipal,\n"
private def salto_art_8fe7b67d12c7db81_c3 : String := "      até 30 (trinta) de abril de cada ano, relatório circunstanciado dos serviços prestados à coletividade no ano\n      precedente.\n\n"
private def salto_art_8fe7b67d12c7db81_c4 : String := "              Parágrafo único. O Poder Executivo enviará à Câmara Municipal, num prazo de 30 (trinta) dias\n"
private def salto_art_8fe7b67d12c7db81_c5 : String := "      a contar da data de seu recebimento, cópia do relatório circunstanciado.\n\n"
private def salto_art_8fe7b67d12c7db81_c6 : String := "              Art. 3° Será objeto de Lei revogando os efeitos da declaração de Utilidade Pública concedida à"
def salto_art_8fe7b67d12c7db81_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2008-07-24;3474", sourceId := 4316, snapshot := "txt/4316.txt", sha256 := "fb3fc78d3505d6e85c8f87518d9b1825d138ec3ccb83edd9a23c996fdcae81d5", trechoExato := "", inicio := 689, fim := 1491, linhaInicio := 18, linhaFim := 29, ponteiroJson := "", trechoPartes := [salto_art_8fe7b67d12c7db81_c0, salto_art_8fe7b67d12c7db81_c1, salto_art_8fe7b67d12c7db81_c2, salto_art_8fe7b67d12c7db81_c3, salto_art_8fe7b67d12c7db81_c4, salto_art_8fe7b67d12c7db81_c5, salto_art_8fe7b67d12c7db81_c6] }
private def salto_art_8fe7b67d12c7db81_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 91, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8fe7b67d12c7db81_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_8fe7b67d12c7db81_c0 = some (salto_art_8fe7b67d12c7db81_s0, [(.cabecalho .artigo 100 false, false)]) := by decide +kernel
private def salto_art_8fe7b67d12c7db81_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 263, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8fe7b67d12c7db81_p1 : BrLaw.Evidencia.escanearParte salto_art_8fe7b67d12c7db81_s0 salto_art_8fe7b67d12c7db81_c1 = some (salto_art_8fe7b67d12c7db81_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_8fe7b67d12c7db81_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 373, lineCount := 5, prevRefArt := true, prevRefSub := false }
private theorem salto_art_8fe7b67d12c7db81_p2 : BrLaw.Evidencia.escanearParte salto_art_8fe7b67d12c7db81_s1 salto_art_8fe7b67d12c7db81_c2 = some (salto_art_8fe7b67d12c7db81_s2, [(.texto, false)]) := by decide +kernel
private def salto_art_8fe7b67d12c7db81_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 507, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8fe7b67d12c7db81_p3 : BrLaw.Evidencia.escanearParte salto_art_8fe7b67d12c7db81_s2 salto_art_8fe7b67d12c7db81_c3 = some (salto_art_8fe7b67d12c7db81_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_8fe7b67d12c7db81_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 614, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8fe7b67d12c7db81_p4 : BrLaw.Evidencia.escanearParte salto_art_8fe7b67d12c7db81_s3 salto_art_8fe7b67d12c7db81_c4 = some (salto_art_8fe7b67d12c7db81_s4, [(.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def salto_art_8fe7b67d12c7db81_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 694, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8fe7b67d12c7db81_p5 : BrLaw.Evidencia.escanearParte salto_art_8fe7b67d12c7db81_s4 salto_art_8fe7b67d12c7db81_c5 = some (salto_art_8fe7b67d12c7db81_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_8fe7b67d12c7db81_f6 : List Char := [Char.ofNat 224, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 85, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 103, Char.ofNat 111, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 176, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_art_8fe7b67d12c7db81_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_8fe7b67d12c7db81_f6 :: salto_art_8fe7b67d12c7db81_s5.curFragsRev, charCount := 802, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8fe7b67d12c7db81_p6 : BrLaw.Evidencia.escanearParte salto_art_8fe7b67d12c7db81_s5 salto_art_8fe7b67d12c7db81_c6 = some (salto_art_8fe7b67d12c7db81_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_8fe7b67d12c7db81_s5) (p := salto_art_8fe7b67d12c7db81_c6) (frag := salto_art_8fe7b67d12c7db81_f6) (n := 108) (by decide +kernel) rfl (by decide)
private theorem salto_art_8fe7b67d12c7db81_fim : BrLaw.Evidencia.finalizarScan salto_art_8fe7b67d12c7db81_s6 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem salto_art_8fe7b67d12c7db81 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_8fe7b67d12c7db81_evidencia .artigo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8fe7b67d12c7db81_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8fe7b67d12c7db81_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8fe7b67d12c7db81_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8fe7b67d12c7db81_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8fe7b67d12c7db81_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8fe7b67d12c7db81_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8fe7b67d12c7db81_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_8fe7b67d12c7db81_s6))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_8fe7b67d12c7db81_fim (by decide +kernel)

end BrLaw.Achados.Foz
