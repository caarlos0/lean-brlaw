import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 5089/2022 | verificada_no_kernel | Inciso duplicado em Art. 8: VI
private def inc_dup_6a457adfc09c80a1_c0 : String := "VI - solicitar ao Juízo da Vara da Infância e Juventude de Foz do Iguaçu autorização de viagem dos\nafilhados com seus padrinhos e madrinhas para outras cidades e estados;\n\nSUP”\n|\n|\n\n"
private def inc_dup_6a457adfc09c80a1_c1 : String := "O A q e\nCâmara Municipal de Foz do Iguaçu\nESTADO DO PARANÁ\n\nE e SE\n\nVI - encaminhar de forma trimestral relatório ao Juízo da Vara da Infância e Juventude de Foz do"
def inc_dup_6a457adfc09c80a1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2022-04-07;5089", sourceId := 1236, snapshot := "txt/1236.txt", sha256 := "0fcf1a89624d6165077e33417b08f91bd1294d61d36aa2de7104d0a9f8cf7bad", trechoExato := "", inicio := 5588, fim := 5934, linhaInicio := 145, linhaFim := 158, ponteiroJson := "", trechoPartes := [inc_dup_6a457adfc09c80a1_c0, inc_dup_6a457adfc09c80a1_c1] }
private def inc_dup_6a457adfc09c80a1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 182, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6a457adfc09c80a1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_6a457adfc09c80a1_c0 = some (inc_dup_6a457adfc09c80a1_s0, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6a457adfc09c80a1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 122, Char.ofNat 111, Char.ofNat 70, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 117, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 117, Char.ofNat 74, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 226, Char.ofNat 102, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 86, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 122, Char.ofNat 237, Char.ofNat 117, Char.ofNat 74, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 243, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 97, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]], charCount := 346, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6a457adfc09c80a1_p1 : BrLaw.Evidencia.escanearParte inc_dup_6a457adfc09c80a1_s0 inc_dup_6a457adfc09c80a1_c1 = some (inc_dup_6a457adfc09c80a1_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_6a457adfc09c80a1_fim : BrLaw.Evidencia.finalizarScan inc_dup_6a457adfc09c80a1_s1 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_6a457adfc09c80a1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_6a457adfc09c80a1_evidencia .inciso [600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6a457adfc09c80a1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6a457adfc09c80a1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_6a457adfc09c80a1_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_6a457adfc09c80a1_fim (by decide +kernel)

-- RES 25/2005 | nao_verificada | Inciso duplicado em Art. 11: XVII
def inc_dup_a2b0f2d9b84fd8e1_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2005-04-15;25", sourceId := 3832, snapshot := "txt/3832.txt", sha256 := "fc3327e1145181ddd665aa283a5fb26f452fc911024a487a3010494f4a7a3d51", trechoExato := "XVII- ...", inicio := 12171, fim := 12180, linhaInicio := 351, linhaFim := 351, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2005-04-15;25", sourceId := 3832, snapshot := "txt/3832.txt", sha256 := "fc3327e1145181ddd665aa283a5fb26f452fc911024a487a3010494f4a7a3d51", trechoExato := "XVII-", inicio := 12182, fim := 12187, linhaInicio := 353, linhaFim := 353, ponteiroJson := "" }]
theorem inc_dup_a2b0f2d9b84fd8e1 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_a2b0f2d9b84fd8e1_evidencias (BrLaw.todosDuplicados [1600, 1700, 1700, 1900, 2000] [1700] = true) := by decide +kernel

end BrLaw.Achados.Foz
