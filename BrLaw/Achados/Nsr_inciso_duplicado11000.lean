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

-- LO 1101/2007 | verificada_no_kernel | Inciso duplicado em Art. 9: VII
def inc_dup_387a4af76e826532_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-12-05;1101", sourceId := 200938460, snapshot := "txt/200938460.txt", sha256 := "61fc71c96854325b8ba2f12c95e19bfcc3e9281afeb38c89284c46a84aee02c4", trechoExato := "VII – Cartão do Cadastro Geral de Contribuinte (CGC) ou Cadastro Nacional de Pessoa\nJurídica (CNPJ);\nVII – Contrato de trabalho do responsável técnico.", inicio := 4655, fim := 4806, linhaInicio := 71, linhaFim := 73, ponteiroJson := "" }
theorem inc_dup_387a4af76e826532 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_387a4af76e826532_evidencia .inciso [700] := by decide +kernel

-- LO 2030/2019 | nao_verificada | Inciso duplicado em Art. 1, parágrafo único: I, II
def inc_dup_45bc195760601c4e_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2019-07-16;2030", sourceId := 1164905618, snapshot := "txt/1164905618.txt", sha256 := "6df73a9510f9a812c15c4284b22cf115af4370528a36ddd8e11f52b979bae787", trechoExato := "I - por determinação judicial; ", inicio := 1197, fim := 1228, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2019-07-16;2030", sourceId := 1164905618, snapshot := "txt/1164905618.txt", sha256 := "6df73a9510f9a812c15c4284b22cf115af4370528a36ddd8e11f52b979bae787", trechoExato := "I - no caso de acolhimento de criança ou adolescente que não ", inicio := 1837, fim := 1898, linhaInicio := 45, linhaFim := 45, ponteiroJson := "" }]
theorem inc_dup_45bc195760601c4e : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_45bc195760601c4e_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 100, 200] [100, 200] = true) := by decide +kernel

end BrLaw.Achados.Nsr
