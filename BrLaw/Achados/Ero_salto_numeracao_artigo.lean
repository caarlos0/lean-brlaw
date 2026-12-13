import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3521/2025 | verificada_no_kernel | Salto na numeração de artigos: Art. 61 seguido de Art. 63
private def salto_art_9090004db2a6e5e8_c0 : String := "Art. 61 O relatório bimestral de execução orçamentária de que trata o §\n3º do art. 165 da Constituição conterá, em anexo, a discriminação das despesas\n"
private def salto_art_9090004db2a6e5e8_c1 : String := "com pessoal e encargos sociais, inclusive o quantitativo de pessoal, de modo a\nevidenciar os valores despendidos com vencimentos e vantagens fixas, despesas\n"
private def salto_art_9090004db2a6e5e8_c2 : String := "variáveis, encargos com pensionistas e inativos e encargos sociais para:\n          I pessoal civil da administração pública direta;\n"
private def salto_art_9090004db2a6e5e8_c3 : String := "          II empregados de empresas que integrem os Orçamentos Fiscal e da\nSeguridade Social;\n          III despesas com cargos em comissão; e\n"
private def salto_art_9090004db2a6e5e8_c4 : String := "          IV contratados por prazo determinado, quando for o caso.\n                                                                            21\n"
private def salto_art_9090004db2a6e5e8_c5 : String := "\x0c         § 1º As despesas relativas à contratação de pessoal por tempo\ndeterminado a que se refere o caput, quando caracterizarem substituição de\n"
private def salto_art_9090004db2a6e5e8_c6 : String := "servidores e empregados públicos, deverão ser classificadas no GND 1, salvo\ndisposição em contrário constante de legislação vigente.\n"
private def salto_art_9090004db2a6e5e8_c7 : String := "          § 2º Não se consideram como substituição de servidores e empregados\npúblicos, para efeito do caput, os contratos de serviços de terceiros relativos a\n"
private def salto_art_9090004db2a6e5e8_c8 : String := "atividades que, simultaneamente:\n          I sejam acessórias, instrumentais ou complementares às atribuições legais\ndo órgão ou entidade, na forma prevista em regulamento;\n"
private def salto_art_9090004db2a6e5e8_c9 : String := "          II não sejam inerentes a categorias funcionais abrangidas pelo quadro de\npessoal do órgão ou entidade, salvo expressa disposição legal em contrário, ou seja\n"
private def salto_art_9090004db2a6e5e8_c10 : String := "relativas a cargo ou categoria extintos, total ou parcialmente; e\n          III não caracterizem relação direta de emprego.\n\n"
private def salto_art_9090004db2a6e5e8_c11 : String := "          Disposições Gerais sobre Adequação Orçamentária das\n                      Alterações na Legislação\n"
private def salto_art_9090004db2a6e5e8_c12 : String := "         Art. 63 As proposições legislativas, sob a forma de projetos de lei,"
def salto_art_9090004db2a6e5e8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-09-01;3521", sourceId := 781, snapshot := "txt/781.txt", sha256 := "b41e10be0d0b9cff000e28aaf3654c52a3761a4a5d108b96186e1cf6c3678dd4", trechoExato := "", inicio := 57467, fim := 59287, linhaInicio := 940, linhaFim := 967, ponteiroJson := "", trechoPartes := [salto_art_9090004db2a6e5e8_c0, salto_art_9090004db2a6e5e8_c1, salto_art_9090004db2a6e5e8_c2, salto_art_9090004db2a6e5e8_c3, salto_art_9090004db2a6e5e8_c4, salto_art_9090004db2a6e5e8_c5, salto_art_9090004db2a6e5e8_c6, salto_art_9090004db2a6e5e8_c7, salto_art_9090004db2a6e5e8_c8, salto_art_9090004db2a6e5e8_c9, salto_art_9090004db2a6e5e8_c10, salto_art_9090004db2a6e5e8_c11, salto_art_9090004db2a6e5e8_c12] }
private def salto_art_9090004db2a6e5e8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_9090004db2a6e5e8_c0 = some (salto_art_9090004db2a6e5e8_s0, [(.cabecalho .artigo 6100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 308, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p1 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s0 salto_art_9090004db2a6e5e8_c1 = some (salto_art_9090004db2a6e5e8_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 440, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p2 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s1 salto_art_9090004db2a6e5e8_c2 = some (salto_art_9090004db2a6e5e8_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 583, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p3 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s2 salto_art_9090004db2a6e5e8_c3 = some (salto_art_9090004db2a6e5e8_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 729, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p4 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s3 salto_art_9090004db2a6e5e8_c4 = some (salto_art_9090004db2a6e5e8_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 876, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p5 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s4 salto_art_9090004db2a6e5e8_c5 = some (salto_art_9090004db2a6e5e8_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1009, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p6 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s5 salto_art_9090004db2a6e5e8_c6 = some (salto_art_9090004db2a6e5e8_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1169, lineCount := 17, prevRefArt := true, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p7 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s6 salto_art_9090004db2a6e5e8_c7 = some (salto_art_9090004db2a6e5e8_s7, [(.cabecalho .paragrafo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1342, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p8 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s7 salto_art_9090004db2a6e5e8_c8 = some (salto_art_9090004db2a6e5e8_s8, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1509, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p9 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s8 salto_art_9090004db2a6e5e8_c9 = some (salto_art_9090004db2a6e5e8_s9, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1634, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p10 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s9 salto_art_9090004db2a6e5e8_c10 = some (salto_art_9090004db2a6e5e8_s10, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1743, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p11 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s10 salto_art_9090004db2a6e5e8_c11 = some (salto_art_9090004db2a6e5e8_s11, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_9090004db2a6e5e8_f12 : List Char := [Char.ofNat 44, Char.ofNat 105, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 98, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 115, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 51, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_art_9090004db2a6e5e8_s12 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_9090004db2a6e5e8_f12 :: salto_art_9090004db2a6e5e8_s11.curFragsRev, charCount := 1820, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem salto_art_9090004db2a6e5e8_p12 : BrLaw.Evidencia.escanearParte salto_art_9090004db2a6e5e8_s11 salto_art_9090004db2a6e5e8_c12 = some (salto_art_9090004db2a6e5e8_s12, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_9090004db2a6e5e8_s11) (p := salto_art_9090004db2a6e5e8_c12) (frag := salto_art_9090004db2a6e5e8_f12) (n := 77) (by decide +kernel) rfl (by decide)
private theorem salto_art_9090004db2a6e5e8_fim : BrLaw.Evidencia.finalizarScan salto_art_9090004db2a6e5e8_s12 = some (.cabecalho .artigo 6300 false, false) := by decide +kernel
theorem salto_art_9090004db2a6e5e8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_9090004db2a6e5e8_evidencia .artigo 6100 6300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p11 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_9090004db2a6e5e8_p12 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_9090004db2a6e5e8_s12))))))))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_9090004db2a6e5e8_fim (by decide +kernel)

end BrLaw.Achados.Ero
