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

-- LC 285/2018 | verificada_no_kernel | Alínea duplicada em Art. 35, inciso I: a), b)
private def ali_dup_65b7666878e265ed_c0 : String := "a) orientação magnética e verdadeira;\n\n       b) equipamentos públicos existentes em um raio de 1.000m (mil metros).\n\n"
private def ali_dup_65b7666878e265ed_c1 : String := "        11 - o desenho do Projeto de Loteamento, na escala 1:1000 (um para um mil), em 4 (quatro)\nvias, com as seguintes informações:\n\n       a) orientação do Norte;\n\n"
private def ali_dup_65b7666878e265ed_c2 : String := "        b) subdivisão e denominação         das inscrições imobiliárias   das quadras e lotes, com as"
def ali_dup_65b7666878e265ed_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2018-05-03;285", sourceId := 220, snapshot := "txt/220.txt", sha256 := "48f8d6a3da1cfd2fe3734b815a5b6aa3e062f883efbd3f53645d2aa8daaa0f30", trechoExato := "", inicio := 54396, fim := 54782, linhaInicio := 1063, linhaFim := 1072, ponteiroJson := "", trechoPartes := [ali_dup_65b7666878e265ed_c0, ali_dup_65b7666878e265ed_c1, ali_dup_65b7666878e265ed_c2] }
private def ali_dup_65b7666878e265ed_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 118, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_65b7666878e265ed_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_65b7666878e265ed_c0 = some (ali_dup_65b7666878e265ed_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_65b7666878e265ed_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 285, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_65b7666878e265ed_p1 : BrLaw.Evidencia.escanearParte ali_dup_65b7666878e265ed_s0 ali_dup_65b7666878e265ed_c1 = some (ali_dup_65b7666878e265ed_s1, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_65b7666878e265ed_f2 : List Char := [Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 111, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 111, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 100, Char.ofNat 98, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def ali_dup_65b7666878e265ed_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_65b7666878e265ed_f2 :: ali_dup_65b7666878e265ed_s1.curFragsRev, charCount := 386, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_65b7666878e265ed_p2 : BrLaw.Evidencia.escanearParte ali_dup_65b7666878e265ed_s1 ali_dup_65b7666878e265ed_c2 = some (ali_dup_65b7666878e265ed_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_65b7666878e265ed_s1) (p := ali_dup_65b7666878e265ed_c2) (frag := ali_dup_65b7666878e265ed_f2) (n := 101) (by decide +kernel) rfl (by decide)
private theorem ali_dup_65b7666878e265ed_fim : BrLaw.Evidencia.finalizarScan ali_dup_65b7666878e265ed_s2 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_65b7666878e265ed : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_65b7666878e265ed_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_65b7666878e265ed_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_65b7666878e265ed_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_65b7666878e265ed_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_65b7666878e265ed_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_65b7666878e265ed_fim (by decide +kernel)

-- LC 107/2006 | verificada_no_kernel | Alínea duplicada em Art. 66, inciso I: a), b)
private def ali_dup_a7f969b4d5a6e80f_c0 : String := "a) o Parecer Atuarial do exercício;\n\n       b) as proposições de bens oferecidos pelo Município, a título de dotação patrimonial; e\n\n"
private def ali_dup_a7f969b4d5a6e80f_c1 : String := "       c) as proposições de aquisição, alienação ou oneração de bens imóveis, bem como a aceitação de\ndoações com encargo.\n\n       111 - acompanhar e controlar a execução:\n\n"
private def ali_dup_a7f969b4d5a6e80f_c2 : String := "       a) do Regulamento de Beneficios e do respectivo Plano de Custeio Atuarial; e\n\n       b) do Regulamento da Política de Aplicações e Investimentos."
def ali_dup_a7f969b4d5a6e80f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2006-04-19;107", sourceId := 1825, snapshot := "txt/1825.txt", sha256 := "bde9dfe5f7aef4c3533111e8b0f10618c7e0abe57d28c0ffc3b1394b30f5d0f0", trechoExato := "", inicio := 67279, fim := 67737, linhaInicio := 1331, linhaFim := 1342, ponteiroJson := "", trechoPartes := [ali_dup_a7f969b4d5a6e80f_c0, ali_dup_a7f969b4d5a6e80f_c1, ali_dup_a7f969b4d5a6e80f_c2] }
private def ali_dup_a7f969b4d5a6e80f_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 133, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_a7f969b4d5a6e80f_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_a7f969b4d5a6e80f_c0 = some (ali_dup_a7f969b4d5a6e80f_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_a7f969b4d5a6e80f_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_a7f969b4d5a6e80f_p1 : BrLaw.Evidencia.escanearParte ali_dup_a7f969b4d5a6e80f_s0 ali_dup_a7f969b4d5a6e80f_c1 = some (ali_dup_a7f969b4d5a6e80f_s1, [(.cabecalho .alinea 300 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_a7f969b4d5a6e80f_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 118, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 65, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 237, Char.ofNat 108, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 458, lineCount := 11, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_a7f969b4d5a6e80f_p2 : BrLaw.Evidencia.escanearParte ali_dup_a7f969b4d5a6e80f_s1 ali_dup_a7f969b4d5a6e80f_c2 = some (ali_dup_a7f969b4d5a6e80f_s2, [(.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_a7f969b4d5a6e80f_fim : BrLaw.Evidencia.finalizarScan ali_dup_a7f969b4d5a6e80f_s2 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_a7f969b4d5a6e80f : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_a7f969b4d5a6e80f_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a7f969b4d5a6e80f_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a7f969b4d5a6e80f_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a7f969b4d5a6e80f_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_a7f969b4d5a6e80f_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_a7f969b4d5a6e80f_fim (by decide +kernel)

end BrLaw.Achados.Foz
