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

-- LO 3083/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
private def salto_inc_313e570773f39c74_c0 : String := "II - os projetos e ações prioritárias da política municipal de segurança alimentar e nutricional, a\n"
private def salto_inc_313e570773f39c74_c1 : String := "serem incluídos anualmente na Lei de Diretrizes Orçamentárias e no orçamento do Município de Foz do\nIguaçu;\n\n"
private def salto_inc_313e570773f39c74_c2 : String := "HI - as formas de articular e mobilizar a sociedade civil organizada, no âmbito da política\nmunicipal de segurança alimentar e nutricional, indicando prioridades;\n\n"
private def salto_inc_313e570773f39c74_c3 : String := "IV - a realização de estudos que fundamentem as propostas ligadas à segurança alimentar e"
def salto_inc_313e570773f39c74_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-07-28;3083", sourceId := 4724, snapshot := "txt/4724.txt", sha256 := "7861793f1d662911bff998b65cd62dcb589857ebcb2960639636ebcd788fcc5f", trechoExato := "", inicio := 1383, fim := 1845, linhaInicio := 33, linhaFim := 40, ponteiroJson := "", trechoPartes := [salto_inc_313e570773f39c74_c0, salto_inc_313e570773f39c74_c1, salto_inc_313e570773f39c74_c2, salto_inc_313e570773f39c74_c3] }
private def salto_inc_313e570773f39c74_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 100, lineCount := 1, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_313e570773f39c74_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_313e570773f39c74_c0 = some (salto_inc_313e570773f39c74_s0, [(.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def salto_inc_313e570773f39c74_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 209, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_313e570773f39c74_p1 : BrLaw.Evidencia.escanearParte salto_inc_313e570773f39c74_s0 salto_inc_313e570773f39c74_c1 = some (salto_inc_313e570773f39c74_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_313e570773f39c74_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 373, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_313e570773f39c74_p2 : BrLaw.Evidencia.escanearParte salto_inc_313e570773f39c74_s1 salto_inc_313e570773f39c74_c2 = some (salto_inc_313e570773f39c74_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_313e570773f39c74_f3 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 105, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 117, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_313e570773f39c74_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_313e570773f39c74_f3 :: salto_inc_313e570773f39c74_s2.curFragsRev, charCount := 462, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_313e570773f39c74_p3 : BrLaw.Evidencia.escanearParte salto_inc_313e570773f39c74_s2 salto_inc_313e570773f39c74_c3 = some (salto_inc_313e570773f39c74_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_313e570773f39c74_s2) (p := salto_inc_313e570773f39c74_c3) (frag := salto_inc_313e570773f39c74_f3) (n := 89) (by decide +kernel) rfl (by decide)
private theorem salto_inc_313e570773f39c74_fim : BrLaw.Evidencia.finalizarScan salto_inc_313e570773f39c74_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_313e570773f39c74 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_313e570773f39c74_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_313e570773f39c74_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_313e570773f39c74_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_313e570773f39c74_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_313e570773f39c74_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_313e570773f39c74_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_313e570773f39c74_fim (by decide +kernel)

end BrLaw.Achados.Foz
