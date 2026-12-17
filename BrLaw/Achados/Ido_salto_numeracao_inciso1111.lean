import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- LC 173/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 14, § 1º: III seguido de V
private def salto_inc_02ce17b857e0d74a_c0 : String := "III – responsabilidade: cumprimento de prazos e compromissos assumidos;\n\x0c      IV – relacionamento interpessoal: capacidade de trabalho em equipe;\n"
private def salto_inc_02ce17b857e0d74a_c1 : String := "      V – assiduidade e pontualidade: frequência e pontualidade ao trabalho;"
def salto_inc_02ce17b857e0d74a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei.complementar:2026-07-07;173", sourceId := 8486683, snapshot := "txt/8486683.txt", sha256 := "1abeaae69ab1e5d2a25ef22a8be4fd0591028cf5d172ebad5046bda23950e4bc", trechoExato := "", inicio := 6126, fim := 6349, linhaInicio := 89, linhaFim := 91, ponteiroJson := "", trechoPartes := [salto_inc_02ce17b857e0d74a_c0, salto_inc_02ce17b857e0d74a_c1] }
private def salto_inc_02ce17b857e0d74a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 147, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_02ce17b857e0d74a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_02ce17b857e0d74a_c0 = some (salto_inc_02ce17b857e0d74a_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_02ce17b857e0d74a_f1 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 104, Char.ofNat 108, Char.ofNat 97, Char.ofNat 98, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 117, Char.ofNat 113, Char.ofNat 101, Char.ofNat 114, Char.ofNat 102, Char.ofNat 32, Char.ofNat 58, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 117, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_02ce17b857e0d74a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_02ce17b857e0d74a_f1 :: salto_inc_02ce17b857e0d74a_s0.curFragsRev, charCount := 223, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_02ce17b857e0d74a_p1 : BrLaw.Evidencia.escanearParte salto_inc_02ce17b857e0d74a_s0 salto_inc_02ce17b857e0d74a_c1 = some (salto_inc_02ce17b857e0d74a_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_02ce17b857e0d74a_s0) (p := salto_inc_02ce17b857e0d74a_c1) (frag := salto_inc_02ce17b857e0d74a_f1) (n := 76) (by decide +kernel) rfl (by decide)
private theorem salto_inc_02ce17b857e0d74a_fim : BrLaw.Evidencia.finalizarScan salto_inc_02ce17b857e0d74a_s1 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_02ce17b857e0d74a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_02ce17b857e0d74a_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_02ce17b857e0d74a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_02ce17b857e0d74a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_02ce17b857e0d74a_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_02ce17b857e0d74a_fim (by decide +kernel)

-- DEC 164/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: VII seguido de IX
private def salto_inc_802a6ebe959e1e17_c0 : String := "VII – Cecíla Mallmann – Representante da CAESP/APAE;\n\x0c     VIII – Ivanete Hammes – Assistente Social, representante da Secretaria de\nDesenvolvimento Social;\n"
private def salto_inc_802a6ebe959e1e17_c1 : String := "      IX – Débora Sichilero – Diretora da Atenção Primária à Saúde, representante da"
def salto_inc_802a6ebe959e1e17_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-12-16;164", sourceId := 9120146, snapshot := "txt/9120146.txt", sha256 := "27c39faef9f79997c17d71a325b5fa1ef6d06bd9791c6d7d859006d006d074a0", trechoExato := "", inicio := 2351, fim := 2592, linhaInicio := 37, linhaFim := 40, ponteiroJson := "", trechoPartes := [salto_inc_802a6ebe959e1e17_c0, salto_inc_802a6ebe959e1e17_c1] }
private def salto_inc_802a6ebe959e1e17_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 157, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_802a6ebe959e1e17_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_802a6ebe959e1e17_c0 = some (salto_inc_802a6ebe959e1e17_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_802a6ebe959e1e17_f1 : List Char := [Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 100, Char.ofNat 250, Char.ofNat 97, Char.ofNat 83, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 65, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 101, Char.ofNat 108, Char.ofNat 105, Char.ofNat 104, Char.ofNat 99, Char.ofNat 105, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 233, Char.ofNat 68, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_802a6ebe959e1e17_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_802a6ebe959e1e17_f1 :: salto_inc_802a6ebe959e1e17_s0.curFragsRev, charCount := 241, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_802a6ebe959e1e17_p1 : BrLaw.Evidencia.escanearParte salto_inc_802a6ebe959e1e17_s0 salto_inc_802a6ebe959e1e17_c1 = some (salto_inc_802a6ebe959e1e17_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_802a6ebe959e1e17_s0) (p := salto_inc_802a6ebe959e1e17_c1) (frag := salto_inc_802a6ebe959e1e17_f1) (n := 84) (by decide +kernel) rfl (by decide)
private theorem salto_inc_802a6ebe959e1e17_fim : BrLaw.Evidencia.finalizarScan salto_inc_802a6ebe959e1e17_s1 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem salto_inc_802a6ebe959e1e17 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_802a6ebe959e1e17_evidencia .inciso 700 900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_802a6ebe959e1e17_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_802a6ebe959e1e17_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_802a6ebe959e1e17_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_802a6ebe959e1e17_fim (by decide +kernel)

-- DEC 49/2026 | nao_verificada | Salto na numeração de incisos em Art. 3: II seguido de IV
def salto_inc_dfb88161917b6b35_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-04-13;49", sourceId := 8213393, snapshot := "txt/8213393.txt", sha256 := "556935535c06c50d69f71ca775b177ba36afb743f354b3941c47e02f2315da84", trechoExato := "II - Fórum Municipal de Educação:", inicio := 2207, fim := 2240, linhaInicio := 55, linhaFim := 55, ponteiroJson := "" }, { papel := "inciso_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-04-13;49", sourceId := 8213393, snapshot := "txt/8213393.txt", sha256 := "556935535c06c50d69f71ca775b177ba36afb743f354b3941c47e02f2315da84", trechoExato := "IV - Legislativo local (Comissão da Educação),", inicio := 2318, fim := 2364, linhaInicio := 61, linhaFim := 61, ponteiroJson := "" }]
theorem salto_inc_dfb88161917b6b35 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_inc_dfb88161917b6b35_evidencias ((BrLaw.saltos [100, 200, 200, 400, 500]).contains (200, 400) = true) := by decide +kernel

end BrLaw.Achados.Ido
