import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 32/2007 | verificada_no_kernel | Inciso duplicado em Art. 14: VI
def inc_dup_1b391f913401f323_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2007-12-12;32", sourceId := 104, snapshot := "txt/104.txt", sha256 := "e5c381dc63cdc15f3b22648b4fedd17acc7fc71d5172a9469be8965d3187c349", trechoExato := "VI – acompanhar os trabalhos durante as sessões;\n\n                VI – promover e supervisionar a realização de estudos, pesquisas e", inicio := 13079, fim := 13211, linhaInicio := 312, linhaFim := 314, ponteiroJson := "" }
theorem inc_dup_1b391f913401f323 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1b391f913401f323_evidencia .inciso [600] := by decide +kernel

-- LC 140/2026 | nao_verificada | Inciso duplicado em Art. 9: V
def inc_dup_2442211c2eae0b01_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei.complementar:2026-07-23;140", sourceId := 614, snapshot := "txt/614.txt", sha256 := "7ebe26d5ff940c015eb149befc7b8d4c5d90c2a542ab57400592278acd80da05", trechoExato := "V — pagamento integral dos honorários advocatícios da execução fiscal, mediante guia própria.", inicio := 4972, fim := 5065, linhaInicio := 80, linhaFim := 80, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:lei.complementar:2026-07-23;140", sourceId := 614, snapshot := "txt/614.txt", sha256 := "7ebe26d5ff940c015eb149befc7b8d4c5d90c2a542ab57400592278acd80da05", trechoExato := "V — a compensação cujo crédito não se refira a tributo administrado pela Fazenda Municipal ou a crédito não-tributário da", inicio := 5604, fim := 5725, linhaInicio := 92, linhaFim := 92, ponteiroJson := "" }]
theorem inc_dup_2442211c2eae0b01 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_2442211c2eae0b01_evidencias (BrLaw.todosDuplicados [500, 400, 500, 700, 600] [500] = true) := by decide +kernel

-- RES 32/2007 | verificada_no_kernel | Inciso duplicado em Art. 21: XI
private def inc_dup_29c731bf53c18ded_c0 : String := "XI – planejar e gerir as atividades de apoio legislativo da Câmara\nMunicipal, bem como, supervisionar, coordenar e controlar as ações dos\n"
private def inc_dup_29c731bf53c18ded_c1 : String := "Departamentos que lhe são diretamente subordinados;\n\n              XII – controlar o saldo financeiro diário;\n\n              XIII – elaborar os atos relacionados com a administração\n"
private def inc_dup_29c731bf53c18ded_c2 : String := "financeira;\n\n              XIV – elaborar a conciliação bancária;\n\n              XI – outras atividades correlatas."
def inc_dup_29c731bf53c18ded_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2007-12-12;32", sourceId := 104, snapshot := "txt/104.txt", sha256 := "e5c381dc63cdc15f3b22648b4fedd17acc7fc71d5172a9469be8965d3187c349", trechoExato := "", inicio := 26937, fim := 27372, linhaInicio := 619, linhaFim := 630, ponteiroJson := "", trechoPartes := [inc_dup_29c731bf53c18ded_c0, inc_dup_29c731bf53c18ded_c1, inc_dup_29c731bf53c18ded_c2] }
private def inc_dup_29c731bf53c18ded_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 138, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_29c731bf53c18ded_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_29c731bf53c18ded_c0 = some (inc_dup_29c731bf53c18ded_s0, [(.cabecalho .inciso 1100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_29c731bf53c18ded_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 320, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_29c731bf53c18ded_p1 : BrLaw.Evidencia.escanearParte inc_dup_29c731bf53c18ded_s0 inc_dup_29c731bf53c18ded_c1 = some (inc_dup_29c731bf53c18ded_s1, [(.texto, false), (.texto, false), (.cabecalho .inciso 1200 false, false), (.texto, false), (.cabecalho .inciso 1300 false, false)]) := by decide +kernel
private def inc_dup_29c731bf53c18ded_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 435, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_29c731bf53c18ded_p2 : BrLaw.Evidencia.escanearParte inc_dup_29c731bf53c18ded_s1 inc_dup_29c731bf53c18ded_c2 = some (inc_dup_29c731bf53c18ded_s2, [(.texto, false), (.texto, false), (.cabecalho .inciso 1400 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_29c731bf53c18ded_fim : BrLaw.Evidencia.finalizarScan inc_dup_29c731bf53c18ded_s2 = some (.cabecalho .inciso 1100 false, false) := by decide +kernel
theorem inc_dup_29c731bf53c18ded : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_29c731bf53c18ded_evidencia .inciso [1100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_29c731bf53c18ded_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_29c731bf53c18ded_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_29c731bf53c18ded_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_29c731bf53c18ded_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_29c731bf53c18ded_fim (by decide +kernel)

-- DL 128/2024 | nao_verificada | Inciso duplicado em Art. 13: I, II, III
def inc_dup_b8fa0d1e0a66a1d0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-03-28;128", sourceId := 431, snapshot := "txt/431.txt", sha256 := "39cb3f1dc33a233d1d62952a254851d4b9bf8b7fcf54b734ebce1ee8a7a85b1e", trechoExato := "I - Policial Militar;", inicio := 11309, fim := 11330, linhaInicio := 179, linhaFim := 179, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-03-28;128", sourceId := 431, snapshot := "txt/431.txt", sha256 := "39cb3f1dc33a233d1d62952a254851d4b9bf8b7fcf54b734ebce1ee8a7a85b1e", trechoExato := "I - nio estar respondendo processo criminal;", inicio := 11759, fim := 11803, linhaInicio := 189, linhaFim := 189, ponteiroJson := "" }]
theorem inc_dup_b8fa0d1e0a66a1d0 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_b8fa0d1e0a66a1d0_evidencias (BrLaw.todosDuplicados [100, 200, 300, 500, 600, 700, 800, 100, 200, 300] [100, 200, 300] = true) := by decide +kernel

end BrLaw.Achados.Cac
