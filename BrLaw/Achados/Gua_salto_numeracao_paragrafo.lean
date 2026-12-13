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

-- LO 1157/1999 | nao_verificada | Salto na numeração de parágrafos em Art. 107: § 3º seguido de § 5º
def salto_par_d2a1a45b48f39224_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1999-12-20;1157", sourceId := 2033, snapshot := "txt/2033.txt", sha256 := "e1c2f43a93fef76e48a0d69556d9fd4f41721e0f904c69401da42677a3626199", trechoExato := "§ 3º O Conselho Municipal de Defesa do Meio Ambiente elaborará o seu regulamento, que será aprovado pelo Prefeito Municipal, através de Decreto,", inicio := 70564, fim := 70708, linhaInicio := 846, linhaFim := 846, ponteiroJson := "" }, { papel := "paragrafo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1999-12-20;1157", sourceId := 2033, snapshot := "txt/2033.txt", sha256 := "e1c2f43a93fef76e48a0d69556d9fd4f41721e0f904c69401da42677a3626199", trechoExato := "§ 5º O Conselho Municipal de Defesa do Meio Ambiente, em sua primeira reunião, elegerá o vice-presidente, o 1º Secretario e o 2º Secretario, o 1º Tesoureiro e o 2º Tesoureiro, bem como definirá as normas para a realização de reuniões e outras providências afins.", inicio := 70853, fim := 71115, linhaInicio := 848, linhaFim := 848, ponteiroJson := "" }]
theorem salto_par_d2a1a45b48f39224 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_par_d2a1a45b48f39224_evidencias ((BrLaw.saltos [100, 200, 300, 500]).contains (300, 500) = true) := by decide +kernel

end BrLaw.Achados.Gua
