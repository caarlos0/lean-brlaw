import BrLaw.Evidencia.Base
import BrLaw.Regras.Remissoes

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 816/2003 | nao_verificada | LO 816/2003 simultaneamente altera e revoga art.3 de LO 802/2003 no mesmo ato normativo (LC 95/1998 arts. 9º e 12)
def col_sim_a737e92790d752e0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "acao_altera", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-08-21;816", sourceId := 1331683538, snapshot := "txt/1331683538.txt", sha256 := "b24890e7cd2e0cd064484fbbe925a24d9fe4a4a9fff74f1be1b5303e9c78ce4c", trechoExato := "Fica alterada a redação do Art. 3º da Lei nº 802/03", inicio := 601, fim := 652, linhaInicio := 11, linhaFim := 11, ponteiroJson := "" }, { papel := "acao_revoga", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-08-21;816", sourceId := 1331683538, snapshot := "txt/1331683538.txt", sha256 := "b24890e7cd2e0cd064484fbbe925a24d9fe4a4a9fff74f1be1b5303e9c78ce4c", trechoExato := "revogando-se o\nartigo 3º da Lei nº 802/2003", inicio := 1431, fim := 1474, linhaInicio := 22, linhaFim := 23, ponteiroJson := "" }]
theorem col_sim_a737e92790d752e0 : BrLaw.Evidencia.RegraSobreDadosExtraidos col_sim_a737e92790d752e0_evidencias (BrLaw.Regras.autocontradicaoMesmoAto ⟨1331683538, 20030821, 411362704, "art.3", .altera, false⟩ ⟨1331683538, 20030821, 411362704, "art.3", .revoga, false⟩ = true) := by decide +kernel

end BrLaw.Achados.Nsr
