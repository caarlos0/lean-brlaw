import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Remissoes

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 816/2003 | nao_verificada | LO 816/2003 simultaneamente altera e revoga art.3 de LO 802/2003 no mesmo ato normativo (LC 95/1998 arts. 9º e 12)
def col_sim_4a78798bb6d5fac0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "acao_altera", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-08-21;816", sourceId := 1331683538, snapshot := "txt/1331683538.txt", sha256 := "0afcd55d7d378aeec961bf2efa047e704df7d2562ee1c64eb049910629bdb6e7", trechoExato := "", inicio := 422, fim := 666, linhaInicio := 23, linhaFim := 25, ponteiroJson := "", trechoPartes := ["Fica alterada a redação do Art. 3º da Lei nº 802/03, de 28 de maio de\n2003, que dispõe sobre autorização ao Município em firmar acordo de parcelamento de dívida com\n", "o Instituto Nacional de Seguridade Social – INSS, que passará a ser a seguinte:"] }, { papel := "acao_revoga", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-08-21;816", sourceId := 1331683538, snapshot := "txt/1331683538.txt", sha256 := "0afcd55d7d378aeec961bf2efa047e704df7d2562ee1c64eb049910629bdb6e7", trechoExato := "revogando-se o\nartigo 3º da Lei nº 802/2003", inicio := 1343, fim := 1386, linhaInicio := 36, linhaFim := 37, ponteiroJson := "" }]
theorem col_sim_4a78798bb6d5fac0 : BrLaw.Evidencia.RegraSobreDadosExtraidos col_sim_4a78798bb6d5fac0_evidencias (BrLaw.Regras.autocontradicaoMesmoAto ⟨1331683538, 20030822, 411362704, "art.3", .altera, false⟩ ⟨1331683538, 20030822, 411362704, "art.3", .revoga, false⟩ = true) := by decide +kernel

end BrLaw.Achados.Nsr
