import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Remissoes

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 816/2003 | nao_verificada | Art. 3 revogado em LO 802/2003
def rem_art_rev_0f273b337c447d88_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "remissao_origem", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-08-21;816", sourceId := 1331683538, snapshot := "txt/1331683538.txt", sha256 := "0afcd55d7d378aeec961bf2efa047e704df7d2562ee1c64eb049910629bdb6e7", trechoExato := "Art. 3º da Lei nº 802/03", inicio := 449, fim := 473, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }, { papel := "artigo_alvo_revogado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-05-28;802", sourceId := 411362704, snapshot := "txt/411362704.txt", sha256 := "b5010c6f154b4c893cd9ba401938fca9b683716b7b81ec49dfce3d40fcfac554", trechoExato := "Art. 3º - O", inicio := 1454, fim := 1465, linhaInicio := 37, linhaFim := 37, ponteiroJson := "" }]
def rem_art_rev_0f273b337c447d88_alvo : BrLaw.Norma :=
  { revogada := false, artigos := (.node (.node (.node .leaf { num := 100, revogado := false, paragrafosEnumerados := true, paragrafos := (.node .leaf 1 .leaf), paragrafosRevogados := .leaf, incisosEnumerados := false, incisos := .leaf, incisosRevogados := .leaf } .leaf) { num := 200, revogado := false, paragrafosEnumerados := false, paragrafos := .leaf, paragrafosRevogados := .leaf, incisosEnumerados := false, incisos := .leaf, incisosRevogados := .leaf } (.node .leaf { num := 300, revogado := true, paragrafosEnumerados := true, paragrafos := (.node .leaf 1 .leaf), paragrafosRevogados := .leaf, incisosEnumerados := false, incisos := .leaf, incisosRevogados := .leaf } .leaf)) { num := 400, revogado := false, paragrafosEnumerados := false, paragrafos := .leaf, paragrafosRevogados := .leaf, incisosEnumerados := false, incisos := .leaf, incisosRevogados := .leaf } (.node (.node .leaf { num := 500, revogado := false, paragrafosEnumerados := false, paragrafos := .leaf, paragrafosRevogados := .leaf, incisosEnumerados := false, incisos := .leaf, incisosRevogados := .leaf } .leaf) { num := 600, revogado := false, paragrafosEnumerados := false, paragrafos := .leaf, paragrafosRevogados := .leaf, incisosEnumerados := false, incisos := .leaf, incisosRevogados := .leaf } .leaf)), somenteOriginal := .leaf, anexos := .leaf, verificavel := true, anexosOpacos := false }
theorem rem_art_rev_0f273b337c447d88 : BrLaw.Evidencia.RegraSobreDadosExtraidos rem_art_rev_0f273b337c447d88_evidencias (BrLaw.avaliar rem_art_rev_0f273b337c447d88_alvo ⟨1, 300, 0, 0⟩ = .artigoRevogado) := by decide +kernel

end BrLaw.Achados.Nsr
