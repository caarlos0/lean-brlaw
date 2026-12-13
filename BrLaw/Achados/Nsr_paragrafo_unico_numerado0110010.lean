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

-- LO 703/2001 | verificada_no_kernel | Art. 7 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_c8d364bddf499ca0_c0 : String := "Art. 7° - A programação de investimentos do Projeto de Lei Orçamentário\nAnual, deverá apresentar consonância com as prioridades governamentais incluídas no\nPlano Plurianual.\n"
private def par_isolado_c8d364bddf499ca0_c1 : String := "§ 1° - As obras iniciadas sob a responsabilidade do Município e as obras de\nconservação e adaptação de bens imóveis pertencentes ao patrimônio municipal, terão\n"
private def par_isolado_c8d364bddf499ca0_c2 : String := "prioridade na alocação dos recursos até sua conclusão.\nArt. 8° - O Projeto de Lei Orçamentária para 2002, conterá demonstrativo"
def par_isolado_c8d364bddf499ca0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2001-05-10;703", sourceId := 19649644, snapshot := "txt/19649644.txt", sha256 := "2aec797c37284896063c6c0fd9be8f9de3305975e6f4d68ddd63563c373c0030", trechoExato := "", inicio := 3174, fim := 3635, linhaInicio := 53, linhaFim := 59, ponteiroJson := "", trechoPartes := [par_isolado_c8d364bddf499ca0_c0, par_isolado_c8d364bddf499ca0_c1, par_isolado_c8d364bddf499ca0_c2] }
private def par_isolado_c8d364bddf499ca0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 174, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_c8d364bddf499ca0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_c8d364bddf499ca0_c0 = some (par_isolado_c8d364bddf499ca0_s0, [(.cabecalho .artigo 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_c8d364bddf499ca0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 334, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_c8d364bddf499ca0_p1 : BrLaw.Evidencia.escanearParte par_isolado_c8d364bddf499ca0_s0 par_isolado_c8d364bddf499ca0_c1 = some (par_isolado_c8d364bddf499ca0_s1, [(.cabecalho .paragrafo 100 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_c8d364bddf499ca0_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 50, Char.ofNat 48, Char.ofNat 48, Char.ofNat 50, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 79, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 176, Char.ofNat 56, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 461, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_c8d364bddf499ca0_p2 : BrLaw.Evidencia.escanearParte par_isolado_c8d364bddf499ca0_s1 par_isolado_c8d364bddf499ca0_c2 = some (par_isolado_c8d364bddf499ca0_s2, [(.texto, false)]) := by decide +kernel
private theorem par_isolado_c8d364bddf499ca0_fim : BrLaw.Evidencia.finalizarScan par_isolado_c8d364bddf499ca0_s2 = some (.cabecalho .artigo 800 false, false) := by decide +kernel
theorem par_isolado_c8d364bddf499ca0 : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_c8d364bddf499ca0_evidencia 700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_c8d364bddf499ca0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_c8d364bddf499ca0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_c8d364bddf499ca0_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_c8d364bddf499ca0_s2))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_c8d364bddf499ca0_fim (by decide +kernel)

end BrLaw.Achados.Nsr
