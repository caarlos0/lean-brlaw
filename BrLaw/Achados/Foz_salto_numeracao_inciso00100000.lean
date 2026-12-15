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

-- LO 4357/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 27: II seguido de IV
def salto_inc_1824bc6386e6aa8b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2015-08-03;4357", sourceId := 554, snapshot := "txt/554.txt", sha256 := "2ba2de0f238d3d5659642c957fc4d561611874781df5590029c4ed4036f441b6", trechoExato := "II - Diretoria de Receita;\n\nHI - Diretoria de Gestão Financeira;\n\nIV - Diretoria de Convênios e Subvenções;", inicio := 5821, fim := 5928, linhaInicio := 170, linhaFim := 174, ponteiroJson := "" }
theorem salto_inc_1824bc6386e6aa8b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1824bc6386e6aa8b_evidencia .inciso 200 400 := by decide +kernel

-- LO 3155/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 13: II seguido de IV
def salto_inc_2f53f810ff910066_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-12-20;3155", sourceId := 2310, snapshot := "txt/2310.txt", sha256 := "51dc8904b33ece5f5bd03e83d83e341060d0151755e06268abac9d9ad6b5f672", trechoExato := "II - Reduzirem o número de empregados descumprindo a graduação estabelecida;\n\nIV - Atrasarem o pagamento de 05 (cinco) parcelas consecutivas decorrentes da aquisição de", inicio := 10808, fim := 10976, linhaInicio := 261, linhaFim := 263, ponteiroJson := "" }
theorem salto_inc_2f53f810ff910066 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2f53f810ff910066_evidencia .inciso 200 400 := by decide +kernel

-- RES 42/2007 | verificada_no_kernel | Salto na numeração de incisos em Art. 8: I seguido de IV
private def salto_inc_dece264fc2a6d8d1_c0 : String := "I- solicitar às instituições de ensino ou aos agentes de integração a indicação de\nestudantes que preencham os requisitos exigidos pelas oportunidades de\nestágio;\n\n"
private def salto_inc_dece264fc2a6d8d1_c1 : String := "HI- selecionar e receber os candidatos ao estágio, mediante análise documental e\n\ncurricular do aluno;\n\nIV- lavrar o termo de compromisso a ser assinado pela concedente, pelo estagiário,"
def salto_inc_dece264fc2a6d8d1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2007-10-17;42", sourceId := 3821, snapshot := "txt/3821.txt", sha256 := "3bf2aee3a9e2f7511922bcc38a29d22a03c593fa9d3cb7453127024bf3301fde", trechoExato := "", inicio := 5219, fim := 5569, linhaInicio := 133, linhaFim := 141, ponteiroJson := "", trechoPartes := [salto_inc_dece264fc2a6d8d1_c0, salto_inc_dece264fc2a6d8d1_c1] }
private def salto_inc_dece264fc2a6d8d1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 164, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_dece264fc2a6d8d1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_dece264fc2a6d8d1_c0 = some (salto_inc_dece264fc2a6d8d1_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_dece264fc2a6d8d1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 105, Char.ofNat 103, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 105, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 118, Char.ofNat 97, Char.ofNat 108, Char.ofNat 32, Char.ofNat 45, Char.ofNat 86, Char.ofNat 73]], charCount := 350, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_dece264fc2a6d8d1_p1 : BrLaw.Evidencia.escanearParte salto_inc_dece264fc2a6d8d1_s0 salto_inc_dece264fc2a6d8d1_c1 = some (salto_inc_dece264fc2a6d8d1_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_dece264fc2a6d8d1_fim : BrLaw.Evidencia.finalizarScan salto_inc_dece264fc2a6d8d1_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_dece264fc2a6d8d1 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_dece264fc2a6d8d1_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_dece264fc2a6d8d1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_dece264fc2a6d8d1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_dece264fc2a6d8d1_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_dece264fc2a6d8d1_fim (by decide +kernel)

end BrLaw.Achados.Foz
