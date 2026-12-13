import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1378/2006 | verificada_no_kernel | Art. 22 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_642a807b942ec1a4_c0 : String := "Art. 22\n8/9\n \nLeisMunicipais.com.br - Lei Ordinária 1378/2006 (http://leismunicipa.is/nhulq) - Gerado em: 26/05/2025 09:57:34\n"
private def par_conf_642a807b942ec1a4_c1 : String := "recursos serão destinados à aplicação de recursos financeiros nas políticas públicas\ndesportivas.\nParágrafo único. A conta Bancária referida no caput do artigo será controlada pela\n"
private def par_conf_642a807b942ec1a4_c2 : String := "Secretaria Municipal da Fazenda em conjunto com o Presidente do CMD.\n Constituirão receita da conta Sistema Municipal de Desporto do Município de Guaíra:\n"
private def par_conf_642a807b942ec1a4_c3 : String := "I - Recursos públicos de âmbito municipal, estadual ou da união;\nII - Doações e legados de terceiros;\nIII - Os rendimentos provenientes da aplicação dos seus recursos e;\n"
private def par_conf_642a807b942ec1a4_c4 : String := "IV - Quaisquer outros recursos ou rendas que lhe sejam destinados.\n§ 1º A previsão orçamentária para elaboração da Lei de Diretrizes Orçamentárias - LDO\n"
private def par_conf_642a807b942ec1a4_c5 : String := "e Lei Orçamentária Anual - LOA deverão contar com a aprovação do CMD.\n§ 2º A prestação de contas será trimestral no Conselho Municipal de Desporto, sendo\n"
private def par_conf_642a807b942ec1a4_c6 : String := "apresentada pelo membro proveniente da Secretaria Municipal da Fazenda, com simultâneo\nenvio à Administração Municipal .\n"
private def par_conf_642a807b942ec1a4_c7 : String := " Aplicar-se-ão à conta do Sistema Municipal de Desporto do Município de Guaíra as\nnormas legais de controle, prestação e tomadas de contas em geral da Administração Direta,\n"
private def par_conf_642a807b942ec1a4_c8 : String := "sem prejuízo de competência específica do Tribunal de Contas.\n O Poder Executivo regulamentará essa lei em até 60 dias a contar da data de\npublicação desta Lei.\n"
private def par_conf_642a807b942ec1a4_c9 : String := " Revogam-se as disposições em contrário.\n Esta Lei entrará em vigor na data de sua publicação."
def par_conf_642a807b942ec1a4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-03-27;1378", sourceId := 1617, snapshot := "txt/1617.txt", sha256 := "e92147c978bcbb4dd294e47b8cb49d23473db34f62edad6c45bdbf9ba9387a9d", trechoExato := "", inicio := 15748, fim := 17235, linhaInicio := 284, linhaFim := 308, ponteiroJson := "", trechoPartes := [par_conf_642a807b942ec1a4_c0, par_conf_642a807b942ec1a4_c1, par_conf_642a807b942ec1a4_c2, par_conf_642a807b942ec1a4_c3, par_conf_642a807b942ec1a4_c4, par_conf_642a807b942ec1a4_c5, par_conf_642a807b942ec1a4_c6, par_conf_642a807b942ec1a4_c7, par_conf_642a807b942ec1a4_c8, par_conf_642a807b942ec1a4_c9] }
private def par_conf_642a807b942ec1a4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 126, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_642a807b942ec1a4_c0 = some (par_conf_642a807b942ec1a4_s0, [(.cabecalho .artigo 2200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 307, lineCount := 7, prevRefArt := true, prevRefSub := true }
private theorem par_conf_642a807b942ec1a4_p1 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s0 par_conf_642a807b942ec1a4_c1 = some (par_conf_642a807b942ec1a4_s1, [(.texto, false), (.texto, false), (.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 461, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p2 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s1 par_conf_642a807b942ec1a4_c2 = some (par_conf_642a807b942ec1a4_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 631, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p3 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s2 par_conf_642a807b942ec1a4_c3 = some (par_conf_642a807b942ec1a4_s3, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 784, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p4 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s3 par_conf_642a807b942ec1a4_c4 = some (par_conf_642a807b942ec1a4_s4, [(.cabecalho .inciso 400 false, false), (.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 938, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p5 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s4 par_conf_642a807b942ec1a4_c5 = some (par_conf_642a807b942ec1a4_s5, [(.texto, false), (.cabecalho .paragrafo 200 false, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1059, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p6 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s5 par_conf_642a807b942ec1a4_c6 = some (par_conf_642a807b942ec1a4_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1232, lineCount := 20, prevRefArt := true, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p7 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s6 par_conf_642a807b942ec1a4_c7 = some (par_conf_642a807b942ec1a4_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1393, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p8 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s7 par_conf_642a807b942ec1a4_c8 = some (par_conf_642a807b942ec1a4_s8, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_642a807b942ec1a4_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32]], charCount := 1487, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem par_conf_642a807b942ec1a4_p9 : BrLaw.Evidencia.escanearParte par_conf_642a807b942ec1a4_s8 par_conf_642a807b942ec1a4_c9 = some (par_conf_642a807b942ec1a4_s9, [(.texto, false)]) := by decide +kernel
private theorem par_conf_642a807b942ec1a4_fim : BrLaw.Evidencia.finalizarScan par_conf_642a807b942ec1a4_s9 = some (.texto, false) := by decide +kernel
theorem par_conf_642a807b942ec1a4 : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_642a807b942ec1a4_evidencia [1, 100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_642a807b942ec1a4_p9 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_642a807b942ec1a4_s9)))))))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_642a807b942ec1a4_fim (by decide +kernel)

end BrLaw.Achados.Gua
