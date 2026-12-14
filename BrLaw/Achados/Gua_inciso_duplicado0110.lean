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

-- LO 1648/2009 | verificada_no_kernel | Inciso duplicado em Art. 35: I, II
private def inc_dup_39d215472f7627a6_c0 : String := "I. existirem cargos vagos a preencher;\n\nI. houver prévia dotação orçamentária suficiente para o\natendimento da despesa; e\n\nII. forem observados os limites previstos no arts. 19 e 20,\n"
private def inc_dup_39d215472f7627a6_c1 : String := "ressalvado o disposto no art. 22, inciso IV, todos da Lei\nComplementar Federal n. 101/2000.\n\nIV. em casos de convulsão social, calamidade pública,\nepidemia, etc.\n\n"
private def inc_dup_39d215472f7627a6_c2 : String := "Parágrafo Primeiro: Atendidos os requisitos legais, os\nPoderes Executivo e Legislativo poderão, ainda:\n\nI. reestruturar o quadro de pessoal, com criação, extinção ou\n"
private def inc_dup_39d215472f7627a6_c3 : String := "transformação de cargos, empregos ou funções;\n\nII. realizar concursos públicos e testes seletivos, visando à"
def inc_dup_39d215472f7627a6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2009-10-23;1648", sourceId := 2568, snapshot := "txt/2568.txt", sha256 := "6cff17384e67bf15909023858409199bad10b8fa0df9b667b6c8b4223a6d6907", trechoExato := "", inicio := 19410, fim := 20030, linhaInicio := 484, linhaFim := 502, ponteiroJson := "", trechoPartes := [inc_dup_39d215472f7627a6_c0, inc_dup_39d215472f7627a6_c1, inc_dup_39d215472f7627a6_c2, inc_dup_39d215472f7627a6_c3] }
private def inc_dup_39d215472f7627a6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 6, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_39d215472f7627a6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_39d215472f7627a6_c0 = some (inc_dup_39d215472f7627a6_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_39d215472f7627a6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 346, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_39d215472f7627a6_p1 : BrLaw.Evidencia.escanearParte inc_dup_39d215472f7627a6_s0 inc_dup_39d215472f7627a6_c1 = some (inc_dup_39d215472f7627a6_s1, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_39d215472f7627a6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 512, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_39d215472f7627a6_p2 : BrLaw.Evidencia.escanearParte inc_dup_39d215472f7627a6_s1 inc_dup_39d215472f7627a6_c2 = some (inc_dup_39d215472f7627a6_s2, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_39d215472f7627a6_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 224, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 46, Char.ofNat 73, Char.ofNat 73]], charCount := 620, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_39d215472f7627a6_p3 : BrLaw.Evidencia.escanearParte inc_dup_39d215472f7627a6_s2 inc_dup_39d215472f7627a6_c3 = some (inc_dup_39d215472f7627a6_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_39d215472f7627a6_fim : BrLaw.Evidencia.finalizarScan inc_dup_39d215472f7627a6_s3 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_39d215472f7627a6 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_39d215472f7627a6_evidencia .inciso [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_39d215472f7627a6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_39d215472f7627a6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_39d215472f7627a6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_39d215472f7627a6_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_39d215472f7627a6_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_39d215472f7627a6_fim (by decide +kernel)

-- LO 2243/2022 | verificada_no_kernel | Inciso duplicado em Art. 2: II
def inc_dup_a3bc1efd380cd759_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2022-07-18;2243", sourceId := 502, snapshot := "txt/502.txt", sha256 := "79b88bb0594f4293ca9bb781164f9665a931f0bc8c4f9b7f79a9e70004812379", trechoExato := "II — Cineteatro Sete Quedas: Área de 212.656,09m?2 (Perímetro 3.822,31m),\nMatrícula nº. 16.283;\n\nII — Museu: Lote 06, Quadra 01, Matrícula nº. 9284;", inicio := 1179, fim := 1327, linhaInicio := 29, linhaFim := 32, ponteiroJson := "" }
theorem inc_dup_a3bc1efd380cd759 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a3bc1efd380cd759_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Gua
