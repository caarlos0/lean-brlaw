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

-- LO 776/2002 | verificada_no_kernel | Artigo duplicado: Art. 6
private def dup_7d90689aa91ce231_c0 : String := "Art. 6º - Os cargos criados nesta Lei, serão implementados gradativamente, conforme\na necessidade e conveniência da administração, devendo as despesas decorrentes, encontrar\n"
private def dup_7d90689aa91ce231_c1 : String := "suporte orçamentário na Lei Orçamentária vigente, nos órgãos de atribuição e competências\nequivalentes.\n\n"
private def dup_7d90689aa91ce231_c2 : String := "       Art. 6º - O Prefeito Municipal estabelecerá mediante Decreto, as atribuições e"
def dup_7d90689aa91ce231_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2002-11-07;776", sourceId := 880203813, snapshot := "txt/880203813.txt", sha256 := "91856af8195b5f69c996b8981e966c981dced1aee199eb694b9f67d29a40ad1c", trechoExato := "", inicio := 3677, fim := 4041, linhaInicio := 73, linhaFim := 78, ponteiroJson := "", trechoPartes := [dup_7d90689aa91ce231_c0, dup_7d90689aa91ce231_c1, dup_7d90689aa91ce231_c2] }
private def dup_7d90689aa91ce231_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 174, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem dup_7d90689aa91ce231_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_7d90689aa91ce231_c0 = some (dup_7d90689aa91ce231_s0, [(.cabecalho .artigo 600 false, false), (.texto, false)]) := by decide +kernel
private def dup_7d90689aa91ce231_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 279, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem dup_7d90689aa91ce231_p1 : BrLaw.Evidencia.escanearParte dup_7d90689aa91ce231_s0 dup_7d90689aa91ce231_c1 = some (dup_7d90689aa91ce231_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_7d90689aa91ce231_f2 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 117, Char.ofNat 98, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 186, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def dup_7d90689aa91ce231_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_7d90689aa91ce231_f2 :: dup_7d90689aa91ce231_s1.curFragsRev, charCount := 364, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem dup_7d90689aa91ce231_p2 : BrLaw.Evidencia.escanearParte dup_7d90689aa91ce231_s1 dup_7d90689aa91ce231_c2 = some (dup_7d90689aa91ce231_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_7d90689aa91ce231_s1) (p := dup_7d90689aa91ce231_c2) (frag := dup_7d90689aa91ce231_f2) (n := 85) (by decide +kernel) rfl (by decide)
private theorem dup_7d90689aa91ce231_fim : BrLaw.Evidencia.finalizarScan dup_7d90689aa91ce231_s2 = some (.cabecalho .artigo 600 false, false) := by decide +kernel
theorem dup_7d90689aa91ce231 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_7d90689aa91ce231_evidencia .artigo [600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_7d90689aa91ce231_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_7d90689aa91ce231_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_7d90689aa91ce231_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_7d90689aa91ce231_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_7d90689aa91ce231_fim (by decide +kernel)

end BrLaw.Achados.Nsr
