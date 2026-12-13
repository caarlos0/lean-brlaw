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

-- LO 1849/2024 | verificada_no_kernel | Art. 3 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_5e9826754986d497_c0 : String := "Art. 3º. Os subsídios fixados por esta lei serão atualizados anualmente, \nobservados os limites legais e constitucionais, com base nos mesmos índices e as \n"
private def par_isolado_5e9826754986d497_c1 : String := "mesmas datas observadas para a revisão geral da remuneração dos servidores do \nMunicípio, salvo vedações provenientes de alteração de entendimento de Cortes \nSuperiores. \n"
private def par_isolado_5e9826754986d497_c2 : String := "§ 1º. Excetuam-se as seguintes hipóteses: \nI - Quando os subsídios do Presidente da Câmara Municipal atingirem o limite \n"
private def par_isolado_5e9826754986d497_c3 : String := "estabelecido pelo Art. 29, inciso VI, alínea “a”, estes não poderão ser corrigidos; \nII – Não incidência no primeiro ano do mandato, onde os agentes políticos de \n"
private def par_isolado_5e9826754986d497_c4 : String := "que trata esta Lei não farão jus à revisão que exceda a perda de 1º de janeiro até a \ndata da concessão; \n \n"
private def par_isolado_5e9826754986d497_c5 : String := " Art. 4º. A ausência do Vereador às sessões Ordinárias e Extraordinárias, sem "
def par_isolado_5e9826754986d497_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2024-09-03;1849", sourceId := 1023951723240, snapshot := "txt/1023951723240.txt", sha256 := "6473cc64cc37c1d408d5f355221f26ff8bff1629ee108cc43aa24a25046d938a", trechoExato := "", inicio := 1289, fim := 2086, linhaInicio := 37, linhaFim := 49, ponteiroJson := "", trechoPartes := [par_isolado_5e9826754986d497_c0, par_isolado_5e9826754986d497_c1, par_isolado_5e9826754986d497_c2, par_isolado_5e9826754986d497_c3, par_isolado_5e9826754986d497_c4, par_isolado_5e9826754986d497_c5] }
private def par_isolado_5e9826754986d497_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_5e9826754986d497_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_5e9826754986d497_c0 = some (par_isolado_5e9826754986d497_s0, [(.cabecalho .artigo 300 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_5e9826754986d497_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 327, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_5e9826754986d497_p1 : BrLaw.Evidencia.escanearParte par_isolado_5e9826754986d497_s0 par_isolado_5e9826754986d497_c1 = some (par_isolado_5e9826754986d497_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_5e9826754986d497_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 448, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_5e9826754986d497_p2 : BrLaw.Evidencia.escanearParte par_isolado_5e9826754986d497_s1 par_isolado_5e9826754986d497_c2 = some (par_isolado_5e9826754986d497_s2, [(.cabecalho .paragrafo 100 false, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def par_isolado_5e9826754986d497_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 611, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_5e9826754986d497_p3 : BrLaw.Evidencia.escanearParte par_isolado_5e9826754986d497_s2 par_isolado_5e9826754986d497_c3 = some (par_isolado_5e9826754986d497_s3, [(.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def par_isolado_5e9826754986d497_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 719, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_5e9826754986d497_p4 : BrLaw.Evidencia.escanearParte par_isolado_5e9826754986d497_s3 par_isolado_5e9826754986d497_c4 = some (par_isolado_5e9826754986d497_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_5e9826754986d497_f5 : List Char := [Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 110, Char.ofNat 105, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 110, Char.ofNat 105, Char.ofNat 100, Char.ofNat 114, Char.ofNat 79, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 224, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 86, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 115, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 46, Char.ofNat 186, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32]
private def par_isolado_5e9826754986d497_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_5e9826754986d497_f5 :: par_isolado_5e9826754986d497_s4.curFragsRev, charCount := 797, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_5e9826754986d497_p5 : BrLaw.Evidencia.escanearParte par_isolado_5e9826754986d497_s4 par_isolado_5e9826754986d497_c5 = some (par_isolado_5e9826754986d497_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_5e9826754986d497_s4) (p := par_isolado_5e9826754986d497_c5) (frag := par_isolado_5e9826754986d497_f5) (n := 78) (by decide +kernel) rfl (by decide)
private theorem par_isolado_5e9826754986d497_fim : BrLaw.Evidencia.finalizarScan par_isolado_5e9826754986d497_s5 = some (.cabecalho .artigo 400 false, false) := by decide +kernel
theorem par_isolado_5e9826754986d497 : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_5e9826754986d497_evidencia 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_5e9826754986d497_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_5e9826754986d497_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_5e9826754986d497_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_5e9826754986d497_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_5e9826754986d497_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_5e9826754986d497_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_5e9826754986d497_s5)))))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_5e9826754986d497_fim (by decide +kernel)

end BrLaw.Achados.Mer
