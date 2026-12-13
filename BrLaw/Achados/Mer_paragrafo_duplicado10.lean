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

-- LC 47/2019 | verificada_no_kernel | Parágrafo duplicado em Art. 125: § 10
private def par_dup_07d19bb76455ebdf_c0 : String := "§10 Na impossibilidade da notificação pessoal do proprietário do imóvel, esta\nserá feita através de publicação no órgão oficial de comunicação do Município.\n"
private def par_dup_07d19bb76455ebdf_c1 : String := "      §10 O direito de preempção sobre os imóveis terá prazo de 05 (cinco) anos"
def par_dup_07d19bb76455ebdf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "f372f2ea63cab5f24359901e2481f8c4574b58fe9eab1f234cfe10232972d963", trechoExato := "", inicio := 96831, fim := 97067, linhaInicio := 1846, linhaFim := 1848, ponteiroJson := "", trechoPartes := [par_dup_07d19bb76455ebdf_c0, par_dup_07d19bb76455ebdf_c1] }
private def par_dup_07d19bb76455ebdf_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 157, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem par_dup_07d19bb76455ebdf_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_dup_07d19bb76455ebdf_c0 = some (par_dup_07d19bb76455ebdf_s0, [(.cabecalho .paragrafo 1000 false, false), (.texto, false)]) := by decide +kernel
private def par_dup_07d19bb76455ebdf_f1 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 41, Char.ofNat 111, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 99, Char.ofNat 40, Char.ofNat 32, Char.ofNat 53, Char.ofNat 48, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 122, Char.ofNat 97, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 101, Char.ofNat 118, Char.ofNat 243, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 48, Char.ofNat 49, Char.ofNat 167, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def par_dup_07d19bb76455ebdf_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_dup_07d19bb76455ebdf_f1 :: par_dup_07d19bb76455ebdf_s0.curFragsRev, charCount := 236, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem par_dup_07d19bb76455ebdf_p1 : BrLaw.Evidencia.escanearParte par_dup_07d19bb76455ebdf_s0 par_dup_07d19bb76455ebdf_c1 = some (par_dup_07d19bb76455ebdf_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_dup_07d19bb76455ebdf_s0) (p := par_dup_07d19bb76455ebdf_c1) (frag := par_dup_07d19bb76455ebdf_f1) (n := 79) (by decide +kernel) rfl (by decide)
private theorem par_dup_07d19bb76455ebdf_fim : BrLaw.Evidencia.finalizarScan par_dup_07d19bb76455ebdf_s1 = some (.cabecalho .paragrafo 1000 false, false) := by decide +kernel
theorem par_dup_07d19bb76455ebdf : BrLaw.Evidencia.DuplicadoExtraidoConfere par_dup_07d19bb76455ebdf_evidencia .paragrafo [1000] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_07d19bb76455ebdf_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_dup_07d19bb76455ebdf_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_dup_07d19bb76455ebdf_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_dup_07d19bb76455ebdf_fim (by decide +kernel)

end BrLaw.Achados.Mer
