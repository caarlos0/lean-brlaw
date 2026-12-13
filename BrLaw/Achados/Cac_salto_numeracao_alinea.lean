import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 59/2025 | verificada_no_kernel | Salto na numeração de alíneas em Art. 12, inciso III: c) seguida de e)
private def salto_ali_328005564018181e_c0 : String := "c) o pleno conhecimctlto c a aceitagiio clas rcgras e das condiqdcs eerzris cla contrztitgrio,\ncollst?ultes clo proceclin-)ellto;\n"
private def salto_ali_328005564018181e_c1 : String := "cl) o ctrrnpriurcntr> clas exis6ncias clc: resen-a cle cargc>s para pessoa cor:r clet-rci,incia e parir\n"
private def salto_ali_328005564018181e_c2 : String := "reabilitaclo cla Prcvicidncia Social, cle clue trata o art.93 cla Lci n\" 8.213, cle 24 clc iulho c\"lc 1991, sc\ncoubcr; c\n"
private def salto_ali_328005564018181e_c3 : String := "e) o cumprimerlto clo disposto no inciso VI do art. (r8 da Lei n\" 1,4.1,33,de2021."
def salto_ali_328005564018181e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2025-12-19;59", sourceId := 501, snapshot := "txt/501.txt", sha256 := "38cdfb548b2be2d2ebef929d20c7ffc9c0a849e747c97fa3e37b12ccedb16b93", trechoExato := "", inicio := 14196, fim := 14633, linhaInicio := 212, linhaFim := 217, ponteiroJson := "", trechoPartes := [salto_ali_328005564018181e_c0, salto_ali_328005564018181e_c1, salto_ali_328005564018181e_c2, salto_ali_328005564018181e_c3] }
private def salto_ali_328005564018181e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 130, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_328005564018181e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_328005564018181e_c0 = some (salto_ali_328005564018181e_s0, [(.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_ali_328005564018181e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 234, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_328005564018181e_p1 : BrLaw.Evidencia.escanearParte salto_ali_328005564018181e_s0 salto_ali_328005564018181e_c1 = some (salto_ali_328005564018181e_s1, [(.texto, false)]) := by decide +kernel
private def salto_ali_328005564018181e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 355, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_328005564018181e_p2 : BrLaw.Evidencia.escanearParte salto_ali_328005564018181e_s1 salto_ali_328005564018181e_c2 = some (salto_ali_328005564018181e_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_328005564018181e_f3 : List Char := [Char.ofNat 46, Char.ofNat 49, Char.ofNat 50, Char.ofNat 48, Char.ofNat 50, Char.ofNat 101, Char.ofNat 100, Char.ofNat 44, Char.ofNat 51, Char.ofNat 51, Char.ofNat 44, Char.ofNat 49, Char.ofNat 46, Char.ofNat 52, Char.ofNat 44, Char.ofNat 49, Char.ofNat 32, Char.ofNat 34, Char.ofNat 110, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 56, Char.ofNat 114, Char.ofNat 40, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 108, Char.ofNat 114, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]
private def salto_ali_328005564018181e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_ali_328005564018181e_f3 :: salto_ali_328005564018181e_s2.curFragsRev, charCount := 437, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_328005564018181e_p3 : BrLaw.Evidencia.escanearParte salto_ali_328005564018181e_s2 salto_ali_328005564018181e_c3 = some (salto_ali_328005564018181e_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_ali_328005564018181e_s2) (p := salto_ali_328005564018181e_c3) (frag := salto_ali_328005564018181e_f3) (n := 82) (by decide +kernel) rfl (by decide)
private theorem salto_ali_328005564018181e_fim : BrLaw.Evidencia.finalizarScan salto_ali_328005564018181e_s3 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem salto_ali_328005564018181e : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_328005564018181e_evidencia .alinea 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_328005564018181e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_328005564018181e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_328005564018181e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_328005564018181e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_328005564018181e_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_328005564018181e_fim (by decide +kernel)

end BrLaw.Achados.Cac
