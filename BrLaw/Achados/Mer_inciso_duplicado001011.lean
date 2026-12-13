import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1876/2025 | verificada_no_kernel | Inciso duplicado em Art. 3: IV
def inc_dup_55ec21189df47458_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-21;1876", sourceId := 76975033308, snapshot := "txt/76975033308.txt", sha256 := "e5cf06ac048a69eff201df007ec1b4f6c8391414cca6080f5aaeaf246783dc13", trechoExato := "IV - caracterizado como salário-utilidade ou prestação salarial in natura: e \nIV - acumulável com outros de espécie semelhante, tais como cesta básica ", inicio := 3298, fim := 3449, linhaInicio := 71, linhaFim := 72, ponteiroJson := "" }
theorem inc_dup_55ec21189df47458 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_55ec21189df47458_evidencia .inciso [400] := by decide +kernel

-- LC 22/2014 | nao_verificada | Inciso duplicado em Art. 1, parágrafo único: I, IV
def inc_dup_a8c0a65846f24805_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2014-12-03;22", sourceId := 1001781767145, snapshot := "txt/1001781767145.txt", sha256 := "ae207a609e21b219b0fa49375b015a7af63e4f6d5f839f89cc37737462fe71c3", trechoExato := "I - hip6tese de fraude, resistencia ou embarago a fiscalizagăo;", inicio := 9499, fim := 9562, linhaInicio := 158, linhaFim := 158, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2014-12-03;22", sourceId := 1001781767145, snapshot := "txt/1001781767145.txt", sha256 := "ae207a609e21b219b0fa49375b015a7af63e4f6d5f839f89cc37737462fe71c3", trechoExato := "I - (REVOGADO);", inicio := 12017, fim := 12032, linhaInicio := 204, linhaFim := 204, ponteiroJson := "" }]
theorem inc_dup_a8c0a65846f24805 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_a8c0a65846f24805_evidencias (BrLaw.todosDuplicados [100, 200, 100, 400, 400, 500, 600] [100, 400] = true) := by decide +kernel

-- LO 664/2007 | verificada_no_kernel | Inciso duplicado em Art. 20: II, I
private def inc_dup_dec5604aa49bdbf2_c0 : String := "I - 05 recursos financeiros anualmente previstos na lei de diretrizes on;:amentarias e no\nOr\x1fmento-Programa do Municipio e efetivamente aplicados, bem como 05 provenientes de\n"
private def inc_dup_dec5604aa49bdbf2_c1 : String := "creditos adicionais que venham a ser autorizados;\nII - 05 recursos oriundos de convenios e contratos ajustados com Estado e a Uniao;\n"
private def inc_dup_dec5604aa49bdbf2_c2 : String := "III - as contribui\x1foes provenientes de conv\x1fnios ou acordo com entidades publicas ou privadas;\nIV - rendas eventuais, inclusive as resultados de dep6sitos aplica\x1fōes financeiras;\n"
private def inc_dup_dec5604aa49bdbf2_c3 : String := "V - as doa900s, auxllios, contribui900s e legados que Ihe sejam destinados;\nVI - outros recursos que Ihe forem destinados.\n"
private def inc_dup_dec5604aa49bdbf2_c4 : String := "\x1f 1° As receitas descritas nos incisos do caput deste artigo serao depositados obrigatoriamente\nem conta especial a ser aberta e mantida em institui\x1fōes oficiais de credito.\n"
private def inc_dup_dec5604aa49bdbf2_c5 : String := "\x1f 2° A aplicat;ao dos recursos de natureza financeira dependent\n1- da disponibilidade de consigna\x1fo (PPA);\nII - da disponibilidade de recursos;\n"
private def inc_dup_dec5604aa49bdbf2_c6 : String := "111- da aprova\x1fo da Secretaria de Assistencia Social.\nSe\x1fāoIV\nOos Ativos do FMAS\nArL 21. Constituem ativos do FMAS:\n"
private def inc_dup_dec5604aa49bdbf2_c7 : String := "I - disponibilidades monetarias, oriundas das receitas especificas nesta Lei;\nII - bens m6veis e im6veis que Ihe forem destinados;"
def inc_dup_dec5604aa49bdbf2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-10;664", sourceId := 158849773579, snapshot := "txt/158849773579.txt", sha256 := "cfe21ed1512e07b86bc88d4b9ce3c82a6665f6bac38784444e7ec3a8cc112f8e", trechoExato := "", inicio := 16177, fim := 17351, linhaInicio := 279, linhaFim := 297, ponteiroJson := "", trechoPartes := [inc_dup_dec5604aa49bdbf2_c0, inc_dup_dec5604aa49bdbf2_c1, inc_dup_dec5604aa49bdbf2_c2, inc_dup_dec5604aa49bdbf2_c3, inc_dup_dec5604aa49bdbf2_c4, inc_dup_dec5604aa49bdbf2_c5, inc_dup_dec5604aa49bdbf2_c6, inc_dup_dec5604aa49bdbf2_c7] }
private def inc_dup_dec5604aa49bdbf2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 175, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_dec5604aa49bdbf2_c0 = some (inc_dup_dec5604aa49bdbf2_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dec5604aa49bdbf2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 308, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p1 : BrLaw.Evidencia.escanearParte inc_dup_dec5604aa49bdbf2_s0 inc_dup_dec5604aa49bdbf2_c1 = some (inc_dup_dec5604aa49bdbf2_s1, [(.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_dec5604aa49bdbf2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 487, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p2 : BrLaw.Evidencia.escanearParte inc_dup_dec5604aa49bdbf2_s1 inc_dup_dec5604aa49bdbf2_c2 = some (inc_dup_dec5604aa49bdbf2_s2, [(.cabecalho .inciso 300 false, false), (.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_dec5604aa49bdbf2_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 610, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p3 : BrLaw.Evidencia.escanearParte inc_dup_dec5604aa49bdbf2_s2 inc_dup_dec5604aa49bdbf2_c3 = some (inc_dup_dec5604aa49bdbf2_s3, [(.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_dec5604aa49bdbf2_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 784, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p4 : BrLaw.Evidencia.escanearParte inc_dup_dec5604aa49bdbf2_s3 inc_dup_dec5604aa49bdbf2_c4 = some (inc_dup_dec5604aa49bdbf2_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dec5604aa49bdbf2_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 928, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p5 : BrLaw.Evidencia.escanearParte inc_dup_dec5604aa49bdbf2_s4 inc_dup_dec5604aa49bdbf2_c5 = some (inc_dup_dec5604aa49bdbf2_s5, [(.texto, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_dec5604aa49bdbf2_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1044, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p6 : BrLaw.Evidencia.escanearParte inc_dup_dec5604aa49bdbf2_s5 inc_dup_dec5604aa49bdbf2_c6 = some (inc_dup_dec5604aa49bdbf2_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dec5604aa49bdbf2_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 104, Char.ofNat 73, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 101, Char.ofNat 118, Char.ofNat 54, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 101, Char.ofNat 118, Char.ofNat 54, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 98, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 1174, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dec5604aa49bdbf2_p7 : BrLaw.Evidencia.escanearParte inc_dup_dec5604aa49bdbf2_s6 inc_dup_dec5604aa49bdbf2_c7 = some (inc_dup_dec5604aa49bdbf2_s7, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private theorem inc_dup_dec5604aa49bdbf2_fim : BrLaw.Evidencia.finalizarScan inc_dup_dec5604aa49bdbf2_s7 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_dec5604aa49bdbf2 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_dec5604aa49bdbf2_evidencia .inciso [200, 100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dec5604aa49bdbf2_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_dec5604aa49bdbf2_s7)))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_dec5604aa49bdbf2_fim (by decide +kernel)

end BrLaw.Achados.Mer
