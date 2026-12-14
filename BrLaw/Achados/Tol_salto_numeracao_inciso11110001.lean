import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2233/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: I seguido de IV
private def salto_inc_77954523a4782042_c0 : String := "I — zoneamento: é a divisão da área do perímetro urbano do Município em\nzonas para as quais são definidos os usos e os parâmetros de ocupação do solo, conforme\n"
private def salto_inc_77954523a4782042_c1 : String := "tipologia e grau de urbanização atual da zona, seguindo critérios urbanísticos e ambientais\ndesejáveis estabelecidos pelo Plano Diretor Municipal;\n\n"
private def salto_inc_77954523a4782042_c2 : String := "H — uso do solo: é o tipo de utilização de parcelas do solo urbano por certas\natividades dentro de uma determinada zona;\n\n"
private def salto_inc_77954523a4782042_c3 : String := "HI — ocupação do solo: é a maneira como a edificação ocupa o lote, em função\ndas normas e índices urbanísticos incidentes sobre os mesmos, tais como altura da edificação,\n"
private def salto_inc_77954523a4782042_c4 : String := "coeficiente de aproveitamento, fração mínima, recuos, taxa de ocupação, taxa de\npermeabilidade, testada, área mínima de lote;\n\nIV — índices urbanísticos:"
def salto_inc_77954523a4782042_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-09-16;2233", sourceId := 895, snapshot := "txt/895.txt", sha256 := "bb5f73257348eee83871838b4beb23ed374adc24ef87c3aef4b32fff66350d81", trechoExato := "", inicio := 2509, fim := 3263, linhaInicio := 75, linhaFim := 88, ponteiroJson := "", trechoPartes := [salto_inc_77954523a4782042_c0, salto_inc_77954523a4782042_c1, salto_inc_77954523a4782042_c2, salto_inc_77954523a4782042_c3, salto_inc_77954523a4782042_c4] }
private def salto_inc_77954523a4782042_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_77954523a4782042_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_77954523a4782042_c0 = some (salto_inc_77954523a4782042_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_77954523a4782042_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 308, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_77954523a4782042_p1 : BrLaw.Evidencia.escanearParte salto_inc_77954523a4782042_s0 salto_inc_77954523a4782042_c1 = some (salto_inc_77954523a4782042_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_77954523a4782042_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 430, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_77954523a4782042_p2 : BrLaw.Evidencia.escanearParte salto_inc_77954523a4782042_s1 salto_inc_77954523a4782042_c2 = some (salto_inc_77954523a4782042_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_77954523a4782042_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 601, lineCount := 10, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_77954523a4782042_p3 : BrLaw.Evidencia.escanearParte salto_inc_77954523a4782042_s2 salto_inc_77954523a4782042_c3 = some (salto_inc_77954523a4782042_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_77954523a4782042_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 237, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 117, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 237, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 754, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_77954523a4782042_p4 : BrLaw.Evidencia.escanearParte salto_inc_77954523a4782042_s3 salto_inc_77954523a4782042_c4 = some (salto_inc_77954523a4782042_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_77954523a4782042_fim : BrLaw.Evidencia.finalizarScan salto_inc_77954523a4782042_s4 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_77954523a4782042 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_77954523a4782042_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_77954523a4782042_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_77954523a4782042_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_77954523a4782042_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_77954523a4782042_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_77954523a4782042_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_77954523a4782042_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_77954523a4782042_fim (by decide +kernel)

-- LO 8/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_dc1f20693f4770fe_c0 : String := "II — da quadra nº 217:\n\na) lotes urbanos nºs 11 e 21, com área de 190,80 m? (cento e\nnoventa metros e oitenta decímetros quadrados) cada;\n\n"
private def salto_inc_dc1f20693f4770fe_c1 : String := "b) lote urbano nº 50, com área de 194,40 m? (cento e noventa e\nquatro metros e quarenta decímetros quadrados);\n\nc) lotes urbanos nºs 59 e 68, com área de 288,00 m?2 (duzentos e\n"
private def salto_inc_dc1f20693f4770fe_c2 : String := "oitenta e oito metros quadrados) cada.\n\nIV — da quadra nº 218:"
def salto_inc_dc1f20693f4770fe_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-02-26;8", sourceId := 25, snapshot := "txt/25.txt", sha256 := "71318b265da6f72bc9eaf8c1564f97531ef80b5323363a8b532470bf4f50757b", trechoExato := "", inicio := 1272, fim := 1650, linhaInicio := 40, linhaFim := 51, ponteiroJson := "", trechoPartes := [salto_inc_dc1f20693f4770fe_c0, salto_inc_dc1f20693f4770fe_c1, salto_inc_dc1f20693f4770fe_c2] }
private def salto_inc_dc1f20693f4770fe_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 139, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_dc1f20693f4770fe_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_dc1f20693f4770fe_c0 = some (salto_inc_dc1f20693f4770fe_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_dc1f20693f4770fe_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 316, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_dc1f20693f4770fe_p1 : BrLaw.Evidencia.escanearParte salto_inc_dc1f20693f4770fe_s0 salto_inc_dc1f20693f4770fe_c1 = some (salto_inc_dc1f20693f4770fe_s1, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 300 false, false)]) := by decide +kernel
private def salto_inc_dc1f20693f4770fe_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 56, Char.ofNat 49, Char.ofNat 50, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 378, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_dc1f20693f4770fe_p2 : BrLaw.Evidencia.escanearParte salto_inc_dc1f20693f4770fe_s1 salto_inc_dc1f20693f4770fe_c2 = some (salto_inc_dc1f20693f4770fe_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_dc1f20693f4770fe_fim : BrLaw.Evidencia.finalizarScan salto_inc_dc1f20693f4770fe_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_dc1f20693f4770fe : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_dc1f20693f4770fe_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_dc1f20693f4770fe_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_dc1f20693f4770fe_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_dc1f20693f4770fe_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_dc1f20693f4770fe_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_dc1f20693f4770fe_fim (by decide +kernel)

end BrLaw.Achados.Tol
