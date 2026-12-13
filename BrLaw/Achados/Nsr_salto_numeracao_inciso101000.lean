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

-- LO 109/2000 | verificada_no_kernel | Salto na numeração de incisos em Art. 8: X seguido de XII
private def salto_inc_2b2b400d074b007c_c0 : String := "X- fomentar a agropecuária para o seu desenvolvimento em todas as suas áreas de\natuação;\n"
private def salto_inc_2b2b400d074b007c_c1 : String := "\x0c               XI- ampliar a infra-estrutura de produção de mudas e horta comunitária, através de\n"
private def salto_inc_2b2b400d074b007c_c2 : String := "melhorias físicas das instalações, aumento de efetivo humano, e capacitação profissional dos servidores\nlotados nesta área;\n"
private def salto_inc_2b2b400d074b007c_c3 : String := "               XII- viabilizar a construção do galpão da produção;"
def salto_inc_2b2b400d074b007c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2000-05-31;109", sourceId := 4043850, snapshot := "txt/4043850.txt", sha256 := "6edabd6310dac2ae1f48552d24c61e6a6096e511569a91c8ba074a876138de59", trechoExato := "", inicio := 19658, fim := 20036, linhaInicio := 306, linhaFim := 311, ponteiroJson := "", trechoPartes := [salto_inc_2b2b400d074b007c_c0, salto_inc_2b2b400d074b007c_c1, salto_inc_2b2b400d074b007c_c2, salto_inc_2b2b400d074b007c_c3] }
private def salto_inc_2b2b400d074b007c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 89, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2b2b400d074b007c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_2b2b400d074b007c_c0 = some (salto_inc_2b2b400d074b007c_s0, [(.cabecalho .inciso 1000 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2b2b400d074b007c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 188, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2b2b400d074b007c_p1 : BrLaw.Evidencia.escanearParte salto_inc_2b2b400d074b007c_s0 salto_inc_2b2b400d074b007c_c1 = some (salto_inc_2b2b400d074b007c_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_2b2b400d074b007c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 312, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2b2b400d074b007c_p2 : BrLaw.Evidencia.escanearParte salto_inc_2b2b400d074b007c_s1 salto_inc_2b2b400d074b007c_c2 = some (salto_inc_2b2b400d074b007c_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2b2b400d074b007c_f3 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 100, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 112, Char.ofNat 108, Char.ofNat 97, Char.ofNat 103, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 45, Char.ofNat 73, Char.ofNat 73, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_2b2b400d074b007c_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_2b2b400d074b007c_f3 :: salto_inc_2b2b400d074b007c_s2.curFragsRev, charCount := 378, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2b2b400d074b007c_p3 : BrLaw.Evidencia.escanearParte salto_inc_2b2b400d074b007c_s2 salto_inc_2b2b400d074b007c_c3 = some (salto_inc_2b2b400d074b007c_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_2b2b400d074b007c_s2) (p := salto_inc_2b2b400d074b007c_c3) (frag := salto_inc_2b2b400d074b007c_f3) (n := 66) (by decide +kernel) rfl (by decide)
private theorem salto_inc_2b2b400d074b007c_fim : BrLaw.Evidencia.finalizarScan salto_inc_2b2b400d074b007c_s3 = some (.cabecalho .inciso 1200 false, false) := by decide +kernel
theorem salto_inc_2b2b400d074b007c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2b2b400d074b007c_evidencia .inciso 1000 1200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2b2b400d074b007c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2b2b400d074b007c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2b2b400d074b007c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2b2b400d074b007c_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_2b2b400d074b007c_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_2b2b400d074b007c_fim (by decide +kernel)

-- LO 2048/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: VIII seguido de X
private def salto_inc_72ebed35608990c2_c0 : String := "VIII - Das Metas Fiscais;\n\n\n         Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_72ebed35608990c2_c1 : String := "       www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n\x0c                               IX - Dos Riscos Fiscais;\n\n"
private def salto_inc_72ebed35608990c2_c2 : String := "                                X - Do Orçamento da Administração Direta;"
def salto_inc_72ebed35608990c2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2019-10-03;2048", sourceId := 1449160266, snapshot := "txt/1449160266.txt", sha256 := "4ca5e32aef78471500acd59ae9f077deedc5cb414fc01e21759c1bea99a988d6", trechoExato := "", inicio := 1814, fim := 2171, linhaInicio := 45, linhaFim := 52, ponteiroJson := "", trechoPartes := [salto_inc_72ebed35608990c2_c0, salto_inc_72ebed35608990c2_c1, salto_inc_72ebed35608990c2_c2] }
private def salto_inc_72ebed35608990c2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 126, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_72ebed35608990c2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_72ebed35608990c2_c0 = some (salto_inc_72ebed35608990c2_s0, [(.cabecalho .inciso 800 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_72ebed35608990c2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 284, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_72ebed35608990c2_p1 : BrLaw.Evidencia.escanearParte salto_inc_72ebed35608990c2_s0 salto_inc_72ebed35608990c2_c1 = some (salto_inc_72ebed35608990c2_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_72ebed35608990c2_f2 : List Char := [Char.ofNat 59, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 65, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 79, Char.ofNat 32, Char.ofNat 111, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_72ebed35608990c2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_72ebed35608990c2_f2 :: salto_inc_72ebed35608990c2_s1.curFragsRev, charCount := 357, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_72ebed35608990c2_p2 : BrLaw.Evidencia.escanearParte salto_inc_72ebed35608990c2_s1 salto_inc_72ebed35608990c2_c2 = some (salto_inc_72ebed35608990c2_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_72ebed35608990c2_s1) (p := salto_inc_72ebed35608990c2_c2) (frag := salto_inc_72ebed35608990c2_f2) (n := 73) (by decide +kernel) rfl (by decide)
private theorem salto_inc_72ebed35608990c2_fim : BrLaw.Evidencia.finalizarScan salto_inc_72ebed35608990c2_s2 = some (.cabecalho .inciso 1000 false, false) := by decide +kernel
theorem salto_inc_72ebed35608990c2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_72ebed35608990c2_evidencia .inciso 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_72ebed35608990c2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_72ebed35608990c2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_72ebed35608990c2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_72ebed35608990c2_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_72ebed35608990c2_fim (by decide +kernel)

end BrLaw.Achados.Nsr
