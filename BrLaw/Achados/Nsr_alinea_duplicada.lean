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

-- LC 6/2008 | verificada_no_kernel | Alínea duplicada em Art. 21, inciso I: h)
private def ali_dup_2d6b1af222dcd0e2_c0 : String := "h) quadro com os valores absolutos e percentuais das áreas totais do loteamento, das \nquadras, dos lotes e do sistema viário, bem como dos espaços livres de uso público e \n"
private def ali_dup_2d6b1af222dcd0e2_c1 : String := "daqueles destinados aos equipamentos comunitários e urbanos que  serão \ntransferidos ao Município, e do número total de lotes; \n"
private def ali_dup_2d6b1af222dcd0e2_c2 : String := "i) indicação das faixas de domínio, faixas de segurança, servidões e outras restrições \nimpostas pela legislação municipal, estadual ou federal que gravem o loteamento; \n"
private def ali_dup_2d6b1af222dcd0e2_c3 : String := "h) demais elementos necessários à perfeita elucidação do projeto; "
def ali_dup_2d6b1af222dcd0e2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2008-12-29;6", sourceId := 1829744753, snapshot := "txt/1829744753.txt", sha256 := "15b4ee7785bdf504cd084fc20f0c3843255e36b8db8b632197e20dccfdaa2b12", trechoExato := "", inicio := 32134, fim := 32670, linhaInicio := 549, linhaFim := 555, ponteiroJson := "", trechoPartes := [ali_dup_2d6b1af222dcd0e2_c0, ali_dup_2d6b1af222dcd0e2_c1, ali_dup_2d6b1af222dcd0e2_c2, ali_dup_2d6b1af222dcd0e2_c3] }
private def ali_dup_2d6b1af222dcd0e2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 172, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_2d6b1af222dcd0e2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_2d6b1af222dcd0e2_c0 = some (ali_dup_2d6b1af222dcd0e2_s0, [(.cabecalho .alinea 800 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2d6b1af222dcd0e2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 300, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2d6b1af222dcd0e2_p1 : BrLaw.Evidencia.escanearParte ali_dup_2d6b1af222dcd0e2_s0 ali_dup_2d6b1af222dcd0e2_c1 = some (ali_dup_2d6b1af222dcd0e2_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2d6b1af222dcd0e2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 470, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2d6b1af222dcd0e2_p2 : BrLaw.Evidencia.escanearParte ali_dup_2d6b1af222dcd0e2_s1 ali_dup_2d6b1af222dcd0e2_c2 = some (ali_dup_2d6b1af222dcd0e2_s2, [(.cabecalho .alinea 900 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2d6b1af222dcd0e2_f3 : List Char := [Char.ofNat 32, Char.ofNat 59, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 117, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 104]
private def ali_dup_2d6b1af222dcd0e2_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_2d6b1af222dcd0e2_f3 :: ali_dup_2d6b1af222dcd0e2_s2.curFragsRev, charCount := 536, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2d6b1af222dcd0e2_p3 : BrLaw.Evidencia.escanearParte ali_dup_2d6b1af222dcd0e2_s2 ali_dup_2d6b1af222dcd0e2_c3 = some (ali_dup_2d6b1af222dcd0e2_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_2d6b1af222dcd0e2_s2) (p := ali_dup_2d6b1af222dcd0e2_c3) (frag := ali_dup_2d6b1af222dcd0e2_f3) (n := 66) (by decide +kernel) rfl (by decide)
private theorem ali_dup_2d6b1af222dcd0e2_fim : BrLaw.Evidencia.finalizarScan ali_dup_2d6b1af222dcd0e2_s3 = some (.cabecalho .alinea 800 false, false) := by decide +kernel
theorem ali_dup_2d6b1af222dcd0e2 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_2d6b1af222dcd0e2_evidencia .alinea [800] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2d6b1af222dcd0e2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2d6b1af222dcd0e2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2d6b1af222dcd0e2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2d6b1af222dcd0e2_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_2d6b1af222dcd0e2_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_2d6b1af222dcd0e2_fim (by decide +kernel)

-- LO 1289/2009 | verificada_no_kernel | Alínea duplicada em Art. 6, inciso II: c)
private def ali_dup_7ec16fd7020367b8_c0 : String := "c) dois indicados pelos setores organizados da sociedade, sendo um\nrepresentante da Associação Comercial, Industrial e Agropecuária  de Nova Santa Rosa e\n"
private def ali_dup_7ec16fd7020367b8_c1 : String := "outro representante do  Sindicato dos Produtores e Empregadores Rurais de Nova Santa Rosa;\n"
private def ali_dup_7ec16fd7020367b8_c2 : String := "Prefeitura Municipal                                                                                       \n____________________________________________________________\n"
private def ali_dup_7ec16fd7020367b8_c3 : String := "Av. Tucunduva, 833 – 85930-000 - Nova Santa Rosa - PR - Fone/Fax: (45) 3253-1144\nCnpj: 77.116.663/0001-09  http://www.novasantarosa.pr.gov.br e-mail: novasantarosa@novasantarosa.pr.gov.br\n"
private def ali_dup_7ec16fd7020367b8_c4 : String := "b) três indicados pelas Associações de Moradores do Município de Nova\nSanta Rosa;\nc) um indicado por profissionais, como engenheiros, arquitetos, biólogos,"
def ali_dup_7ec16fd7020367b8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2009-12-23;1289", sourceId := 1004273799, snapshot := "txt/1004273799.txt", sha256 := "d5b4e81cf25058f81ea91cfe520b31a6bbeed4faa1707094a39b48c2e4142c92", trechoExato := "", inicio := 5670, fim := 6427, linhaInicio := 88, linhaFim := 97, ponteiroJson := "", trechoPartes := [ali_dup_7ec16fd7020367b8_c0, ali_dup_7ec16fd7020367b8_c1, ali_dup_7ec16fd7020367b8_c2, ali_dup_7ec16fd7020367b8_c3, ali_dup_7ec16fd7020367b8_c4] }
private def ali_dup_7ec16fd7020367b8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_7ec16fd7020367b8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_7ec16fd7020367b8_c0 = some (ali_dup_7ec16fd7020367b8_s0, [(.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_7ec16fd7020367b8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 245, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7ec16fd7020367b8_p1 : BrLaw.Evidencia.escanearParte ali_dup_7ec16fd7020367b8_s0 ali_dup_7ec16fd7020367b8_c1 = some (ali_dup_7ec16fd7020367b8_s1, [(.texto, false)]) := by decide +kernel
private def ali_dup_7ec16fd7020367b8_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 414, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7ec16fd7020367b8_p2 : BrLaw.Evidencia.escanearParte ali_dup_7ec16fd7020367b8_s1 ali_dup_7ec16fd7020367b8_c2 = some (ali_dup_7ec16fd7020367b8_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_7ec16fd7020367b8_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 602, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7ec16fd7020367b8_p3 : BrLaw.Evidencia.escanearParte ali_dup_7ec16fd7020367b8_s2 ali_dup_7ec16fd7020367b8_c3 = some (ali_dup_7ec16fd7020367b8_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_7ec16fd7020367b8_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 103, Char.ofNat 111, Char.ofNat 108, Char.ofNat 243, Char.ofNat 105, Char.ofNat 98, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 116, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 103, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 105, Char.ofNat 102, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 109, Char.ofNat 117, Char.ofNat 32, Char.ofNat 41, Char.ofNat 99]], charCount := 757, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_7ec16fd7020367b8_p4 : BrLaw.Evidencia.escanearParte ali_dup_7ec16fd7020367b8_s3 ali_dup_7ec16fd7020367b8_c4 = some (ali_dup_7ec16fd7020367b8_s4, [(.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_7ec16fd7020367b8_fim : BrLaw.Evidencia.finalizarScan ali_dup_7ec16fd7020367b8_s4 = some (.cabecalho .alinea 300 false, false) := by decide +kernel
theorem ali_dup_7ec16fd7020367b8 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_7ec16fd7020367b8_evidencia .alinea [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7ec16fd7020367b8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7ec16fd7020367b8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7ec16fd7020367b8_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7ec16fd7020367b8_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_7ec16fd7020367b8_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_7ec16fd7020367b8_s4))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_7ec16fd7020367b8_fim (by decide +kernel)

end BrLaw.Achados.Nsr
