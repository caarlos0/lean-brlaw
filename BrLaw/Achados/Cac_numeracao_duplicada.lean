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

-- RES 3/2002 | nao_verificada | Artigo duplicado: Art. 7, Art. 18
def dup_0474779094d55dca_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2002-04-08;3", sourceId := 194, snapshot := "txt/194.txt", sha256 := "2b184dce7c2c6c938e4a90f302feef1f0a0263c04cc7b37a84a1abad0d858d77", trechoExato := "Art. 7o - O Conselho de Ética e Decoro Parlamentar compõe-se de", inicio := 5458, fim := 5521, linhaInicio := 97, linhaFim := 97, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2002-04-08;3", sourceId := 194, snapshot := "txt/194.txt", sha256 := "2b184dce7c2c6c938e4a90f302feef1f0a0263c04cc7b37a84a1abad0d858d77", trechoExato := "Art. 18-0 Vereador apresentará à Mesa ou, no caso do inciso III", inicio := 15300, fim := 15363, linhaInicio := 259, linhaFim := 259, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2002-04-08;3", sourceId := 194, snapshot := "txt/194.txt", sha256 := "2b184dce7c2c6c938e4a90f302feef1f0a0263c04cc7b37a84a1abad0d858d77", trechoExato := "Art. 7o. A representação encaminhada pela Mesa será", inicio := 20613, fim := 20664, linhaInicio := 364, linhaFim := 364, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2002-04-08;3", sourceId := 194, snapshot := "txt/194.txt", sha256 := "2b184dce7c2c6c938e4a90f302feef1f0a0263c04cc7b37a84a1abad0d858d77", trechoExato := "Art. 18. Para a apuração de fatos -e das", inicio := 26634, fim := 26674, linhaInicio := 453, linhaFim := 453, ponteiroJson := "" }]
theorem dup_0474779094d55dca : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_0474779094d55dca_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 600, 700, 1400, 1700, 1800, 700, 1500, 1800, 1900, 2000, 2100] [700, 1800] = true) := by decide +kernel

-- RES 29/2007 | verificada_no_kernel | Artigo duplicado: Art. 14
private def dup_9b8056fa7408360e_c0 : String := "Art. 14. No quadro de provimento efetivo da estrutura \nadministrativa da Câmara Municipal de Cascavel, ficam criados os seguintes \ncargos com os respectivos vencimentos:  \n    \n"
private def dup_9b8056fa7408360e_c1 : String := " CARGOS   VAGAS       NÍVEL \n  Editor Chefe       01        NS - IV \n Repórter        02        NFM - V \n  Cinegrafista       02        NFM - IV \n"
private def dup_9b8056fa7408360e_c2 : String := "  Editor de vídeo        01        NFM - IV \n  Operador de Áudio           01        NFM - III \n  Motorista        01        NFM - II \n \n"
private def dup_9b8056fa7408360e_c3 : String := "Parágrafo único: Os cargos previstos neste artigo poderão ser \nocupados por estagiários enquanto não se efetivar a realização de Concurso \nPúblico.  \n \n"
private def dup_9b8056fa7408360e_c4 : String := "Art. 14. As despesas necessárias e exigidas à execução da presente "
def dup_9b8056fa7408360e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2007-11-20;29", sourceId := 102, snapshot := "txt/102.txt", sha256 := "4073c5504e7014621152296fc75d06430bac11ac2d16ee70ac6e5af7cc4c58d3", trechoExato := "", inicio := 6352, fim := 7031, linhaInicio := 133, linhaFim := 149, ponteiroJson := "", trechoPartes := [dup_9b8056fa7408360e_c0, dup_9b8056fa7408360e_c1, dup_9b8056fa7408360e_c2, dup_9b8056fa7408360e_c3, dup_9b8056fa7408360e_c4] }
private def dup_9b8056fa7408360e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem dup_9b8056fa7408360e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_9b8056fa7408360e_c0 = some (dup_9b8056fa7408360e_s0, [(.cabecalho .artigo 1400 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_9b8056fa7408360e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 323, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem dup_9b8056fa7408360e_p1 : BrLaw.Evidencia.escanearParte dup_9b8056fa7408360e_s0 dup_9b8056fa7408360e_c1 = some (dup_9b8056fa7408360e_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_9b8056fa7408360e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 460, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem dup_9b8056fa7408360e_p2 : BrLaw.Evidencia.escanearParte dup_9b8056fa7408360e_s1 dup_9b8056fa7408360e_c2 = some (dup_9b8056fa7408360e_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_9b8056fa7408360e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 612, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem dup_9b8056fa7408360e_p3 : BrLaw.Evidencia.escanearParte dup_9b8056fa7408360e_s2 dup_9b8056fa7408360e_c3 = some (dup_9b8056fa7408360e_s3, [(.cabecalho .paragrafo 1 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_9b8056fa7408360e_f4 : List Char := [Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 103, Char.ofNat 105, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 46, Char.ofNat 52, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def dup_9b8056fa7408360e_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_9b8056fa7408360e_f4 :: dup_9b8056fa7408360e_s3.curFragsRev, charCount := 679, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem dup_9b8056fa7408360e_p4 : BrLaw.Evidencia.escanearParte dup_9b8056fa7408360e_s3 dup_9b8056fa7408360e_c4 = some (dup_9b8056fa7408360e_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_9b8056fa7408360e_s3) (p := dup_9b8056fa7408360e_c4) (frag := dup_9b8056fa7408360e_f4) (n := 67) (by decide +kernel) rfl (by decide)
private theorem dup_9b8056fa7408360e_fim : BrLaw.Evidencia.finalizarScan dup_9b8056fa7408360e_s4 = some (.cabecalho .artigo 1400 false, false) := by decide +kernel
theorem dup_9b8056fa7408360e : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_9b8056fa7408360e_evidencia .artigo [1400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_9b8056fa7408360e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_9b8056fa7408360e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_9b8056fa7408360e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_9b8056fa7408360e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_9b8056fa7408360e_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_9b8056fa7408360e_s4))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_9b8056fa7408360e_fim (by decide +kernel)

-- DL 6/2014 | nao_verificada | Artigo duplicado: Art. 3
def dup_fdd9f555eae3e2f3_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2014-11-03;6", sourceId := 31, snapshot := "txt/31.txt", sha256 := "c250199d4230da4f741b37c60e9002080d83673aba0db3667ba551e9510e8621", trechoExato := "Art. 3o. A Sessão Solene para a entrega da referida honraria", inicio := 1223, fim := 1283, linhaInicio := 26, linhaFim := 26, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2014-11-03;6", sourceId := 31, snapshot := "txt/31.txt", sha256 := "c250199d4230da4f741b37c60e9002080d83673aba0db3667ba551e9510e8621", trechoExato := "Art. 3o. Este Decreto Legislativo entra em vigor na data de sua", inicio := 1427, fim := 1490, linhaInicio := 29, linhaFim := 29, ponteiroJson := "" }]
theorem dup_fdd9f555eae3e2f3 : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_fdd9f555eae3e2f3_evidencias (BrLaw.todosDuplicados [200, 300, 300] [300] = true) := by decide +kernel

end BrLaw.Achados.Cac
