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
private def salto_art_a565091587edd249_c0 : String := "Art. 61 O relatório bimestral de execução orçamentária de que trata o § \n3º do art. 165 da Constituição conterá, em anexo, a discriminação das despesas \n"
private def salto_art_a565091587edd249_c1 : String := "com pessoal e encargos sociais, inclusive o quantitativo de pessoal, de modo a \nevidenciar os valores despendidos com vencimentos e vantagens fixas, despesas \n"
private def salto_art_a565091587edd249_c2 : String := "variáveis, encargos com pensionistas e inativos e encargos sociais para: \nI pessoal civil da administração pública direta; \n"
private def salto_art_a565091587edd249_c3 : String := "II empregados de empresas que integrem os Orçamentos Fiscal e da \nSeguridade Social; \nIII despesas com cargos em comissão; e \nIV contratados por prazo determinado, quando for o caso. \n \n"
private def salto_art_a565091587edd249_c4 : String := "         22 \n \n \n \n§ 1º As despesas relativas à contratação de pessoal por tempo \ndeterminado a que se refere o caput, quando caracterizarem substituição de \n"
private def salto_art_a565091587edd249_c5 : String := "servidores e empregados públicos, deverão ser classificadas no GND 1, salvo \ndisposição em contrário constante de legislação vigente. \n \n"
private def salto_art_a565091587edd249_c6 : String := "§ 2º Não se consideram como substituição de servidores e empregados \npúblicos, para efeito do caput, os contratos de serviços de terceiros relativos a \n"
private def salto_art_a565091587edd249_c7 : String := "atividades que, simultaneamente: \nI sejam acessórias, instrumentais ou complementares às atribuições legais \ndo órgão ou entidade, na forma prevista em regulamento; \n"
private def salto_art_a565091587edd249_c8 : String := "II não sejam inerentes a categorias funcionais abrangidas pelo quadro de \npessoal do órgão ou entidade, salvo expressa disposição legal em contrário, ou seja \n"
private def salto_art_a565091587edd249_c9 : String := "relativas a cargo ou categoria extintos, total ou parcialmente; e \nIII não caracterizem relação direta de emprego. \n \nDisposições Gerais sobre Adequação Orçamentária das \n"
private def salto_art_a565091587edd249_c10 : String := "Alterações na Legislação \nArt. 63 As proposições legislativas, sob a forma de projetos de lei, "
def salto_art_a565091587edd249_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-09-01;3521", sourceId := 781, snapshot := "txt/781.txt", sha256 := "3784521ac66c1eb8bc22ef3a1e87b2cc9af0ee63eda06aa57052ab5fd05f0016", trechoExato := "", inicio := 53685, fim := 55345, linhaInicio := 1067, linhaFim := 1099, ponteiroJson := "", trechoPartes := [salto_art_a565091587edd249_c0, salto_art_a565091587edd249_c1, salto_art_a565091587edd249_c2, salto_art_a565091587edd249_c3, salto_art_a565091587edd249_c4, salto_art_a565091587edd249_c5, salto_art_a565091587edd249_c6, salto_art_a565091587edd249_c7, salto_art_a565091587edd249_c8, salto_art_a565091587edd249_c9, salto_art_a565091587edd249_c10] }
private def salto_art_a565091587edd249_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 153, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_a565091587edd249_c0 = some (salto_art_a565091587edd249_s0, [(.cabecalho .artigo 6100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 312, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p1 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s0 salto_art_a565091587edd249_c1 = some (salto_art_a565091587edd249_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 436, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p2 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s1 salto_art_a565091587edd249_c2 = some (salto_art_a565091587edd249_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 622, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p3 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s2 salto_art_a565091587edd249_c3 = some (salto_art_a565091587edd249_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 780, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p4 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s3 salto_art_a565091587edd249_c4 = some (salto_art_a565091587edd249_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .paragrafo 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 917, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p5 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s4 salto_art_a565091587edd249_c5 = some (salto_art_a565091587edd249_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1069, lineCount := 22, prevRefArt := true, prevRefSub := false }
private theorem salto_art_a565091587edd249_p6 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s5 salto_art_a565091587edd249_c6 = some (salto_art_a565091587edd249_s6, [(.cabecalho .paragrafo 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1235, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p7 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s6 salto_art_a565091587edd249_c7 = some (salto_art_a565091587edd249_s7, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1394, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p8 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s7 salto_art_a565091587edd249_c8 = some (salto_art_a565091587edd249_s8, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1565, lineCount := 31, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p9 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s8 salto_art_a565091587edd249_c9 = some (salto_art_a565091587edd249_s9, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_a565091587edd249_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 44, Char.ofNat 105, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 98, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 115, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 51, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 1660, lineCount := 32, prevRefArt := false, prevRefSub := false }
private theorem salto_art_a565091587edd249_p10 : BrLaw.Evidencia.escanearParte salto_art_a565091587edd249_s9 salto_art_a565091587edd249_c10 = some (salto_art_a565091587edd249_s10, [(.texto, false)]) := by decide +kernel
private theorem salto_art_a565091587edd249_fim : BrLaw.Evidencia.finalizarScan salto_art_a565091587edd249_s10 = some (.cabecalho .artigo 6300 false, false) := by decide +kernel
theorem salto_art_a565091587edd249 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_a565091587edd249_evidencia .artigo 6100 6300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_a565091587edd249_p10 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_a565091587edd249_s10))))))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_a565091587edd249_fim (by decide +kernel)

end BrLaw.Achados.Ero
