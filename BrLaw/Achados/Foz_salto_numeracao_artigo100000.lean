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

-- LC 196/2012 | verificada_no_kernel | Salto na numeração de artigos: Art. 33 seguido de Art. 35
private def salto_art_b8c39f285d78cfbb_c0 : String := "Art. 33. O responsável pela guarda fica obrigado a permitir o acesso de agente\nfiscalizador, quando no exercício de suas funções, às dependências da residência ou\n"
private def salto_art_b8c39f285d78cfbb_c1 : String := "alojamento do animal, sempre que necessário, bem como a acatar as determinações previstas\nem lei.\n\npelas respectivas convenções.\n\nCâmara Municipal de Foz do Iguaçu\n\nESTADO DO PARANÁ\n\n"
private def salto_art_b8c39f285d78cfbb_c2 : String := "Art. 35. Os proprietários de cães deverão mantê-los afastados de portões e grades"
def salto_art_b8c39f285d78cfbb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2012-11-12;196", sourceId := 3686, snapshot := "txt/3686.txt", sha256 := "be760eca23305d4c57720574ea5d845f0431e5b170ba822015d506bb3f090f87", trechoExato := "", inicio := 19241, fim := 19668, linhaInicio := 429, linhaFim := 440, ponteiroJson := "", trechoPartes := [salto_art_b8c39f285d78cfbb_c0, salto_art_b8c39f285d78cfbb_c1, salto_art_b8c39f285d78cfbb_c2] }
private def salto_art_b8c39f285d78cfbb_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 163, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b8c39f285d78cfbb_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_b8c39f285d78cfbb_c0 = some (salto_art_b8c39f285d78cfbb_s0, [(.cabecalho .artigo 3300 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_b8c39f285d78cfbb_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 346, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b8c39f285d78cfbb_p1 : BrLaw.Evidencia.escanearParte salto_art_b8c39f285d78cfbb_s0 salto_art_b8c39f285d78cfbb_c1 = some (salto_art_b8c39f285d78cfbb_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_b8c39f285d78cfbb_f2 : List Char := [Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 97, Char.ofNat 102, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 108, Char.ofNat 45, Char.ofNat 234, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 227, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 101, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 46, Char.ofNat 53, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_b8c39f285d78cfbb_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_b8c39f285d78cfbb_f2 :: salto_art_b8c39f285d78cfbb_s1.curFragsRev, charCount := 427, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_b8c39f285d78cfbb_p2 : BrLaw.Evidencia.escanearParte salto_art_b8c39f285d78cfbb_s1 salto_art_b8c39f285d78cfbb_c2 = some (salto_art_b8c39f285d78cfbb_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_b8c39f285d78cfbb_s1) (p := salto_art_b8c39f285d78cfbb_c2) (frag := salto_art_b8c39f285d78cfbb_f2) (n := 81) (by decide +kernel) rfl (by decide)
private theorem salto_art_b8c39f285d78cfbb_fim : BrLaw.Evidencia.finalizarScan salto_art_b8c39f285d78cfbb_s2 = some (.cabecalho .artigo 3500 false, false) := by decide +kernel
theorem salto_art_b8c39f285d78cfbb : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_b8c39f285d78cfbb_evidencia .artigo 3300 3500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b8c39f285d78cfbb_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b8c39f285d78cfbb_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_b8c39f285d78cfbb_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_b8c39f285d78cfbb_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_b8c39f285d78cfbb_fim (by decide +kernel)

end BrLaw.Achados.Foz
