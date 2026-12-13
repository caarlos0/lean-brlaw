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

-- LO 1667/2014 | verificada_no_kernel | Inciso duplicado em Art. 22: XIV
def inc_dup_159fd8ca71c5b5a5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-08-27;1667", sourceId := 1863370741, snapshot := "txt/1863370741.txt", sha256 := "8b03fb2036ab5c8f5e049548b8bfeb727d0066723a48fd6e7bca71e6eabcec54", trechoExato := "XIV – aprovar o regimento interno da Conferência Municipal de Cultura.\nXIV – estabelecer o Regimento Interno do Conselho.", inicio := 20340, fim := 20461, linhaInicio := 322, linhaFim := 323, ponteiroJson := "" }
theorem inc_dup_159fd8ca71c5b5a5 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_159fd8ca71c5b5a5_evidencia .inciso [1400] := by decide +kernel

-- LO 866/2004 | verificada_no_kernel | Inciso duplicado em Art. 1: I
private def inc_dup_95fb55d98ab9d350_c0 : String := "I. As metas fiscais;\nII. As prioridades e metas da administração municipal extraídas do Plano\nPlurianual 2002 a 2005;\nIII. A estrutura dos orçamentos;\n"
private def inc_dup_95fb55d98ab9d350_c1 : String := "IV. As diretrizes para a elaboração e a execução dos orçamentos do\nMunicípio;\nV. As disposições sobre a dívida pública municipal;\nVI. As disposições sobre despesas com pessoal;\n"
private def inc_dup_95fb55d98ab9d350_c2 : String := "VII. As disposições sobre alterações na legislação tributária; e\nVIII. As disposições gerais.\nI – DAS METAS FISCAIS"
def inc_dup_95fb55d98ab9d350_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-06-30;866", sourceId := 1439112593, snapshot := "txt/1439112593.txt", sha256 := "43e5c5174f57fd8ee490a5252fdaf7a3a65655cbb8e1e1dc9ef2660ac922a60c", trechoExato := "", inicio := 660, fim := 1103, linhaInicio := 13, linhaFim := 23, ponteiroJson := "", trechoPartes := [inc_dup_95fb55d98ab9d350_c0, inc_dup_95fb55d98ab9d350_c1, inc_dup_95fb55d98ab9d350_c2] }
private def inc_dup_95fb55d98ab9d350_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_95fb55d98ab9d350_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_95fb55d98ab9d350_c0 = some (inc_dup_95fb55d98ab9d350_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_95fb55d98ab9d350_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 328, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_95fb55d98ab9d350_p1 : BrLaw.Evidencia.escanearParte inc_dup_95fb55d98ab9d350_s0 inc_dup_95fb55d98ab9d350_c1 = some (inc_dup_95fb55d98ab9d350_s1, [(.cabecalho .inciso 400 false, false), (.texto, false), (.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_95fb55d98ab9d350_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 83, Char.ofNat 73, Char.ofNat 65, Char.ofNat 67, Char.ofNat 83, Char.ofNat 73, Char.ofNat 70, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 84, Char.ofNat 69, Char.ofNat 77, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 68, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73]], charCount := 443, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_95fb55d98ab9d350_p2 : BrLaw.Evidencia.escanearParte inc_dup_95fb55d98ab9d350_s1 inc_dup_95fb55d98ab9d350_c2 = some (inc_dup_95fb55d98ab9d350_s2, [(.cabecalho .inciso 700 false, false), (.cabecalho .inciso 800 false, false)]) := by decide +kernel
private theorem inc_dup_95fb55d98ab9d350_fim : BrLaw.Evidencia.finalizarScan inc_dup_95fb55d98ab9d350_s2 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_95fb55d98ab9d350 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_95fb55d98ab9d350_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_95fb55d98ab9d350_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_95fb55d98ab9d350_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_95fb55d98ab9d350_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_95fb55d98ab9d350_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_95fb55d98ab9d350_fim (by decide +kernel)

end BrLaw.Achados.Nsr
