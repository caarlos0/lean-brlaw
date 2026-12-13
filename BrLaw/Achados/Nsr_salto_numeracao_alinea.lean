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

-- LC 37/2018 | nao_verificada | Salto na numeração de alíneas em Art. 45, inciso IV: a) seguida de c)
def salto_ali_8045f9595a9b6833_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2018-12-27;37", sourceId := 1593216288, snapshot := "txt/1593216288.txt", sha256 := "0bad92a4194416f1032948d335e05c968c48cf54cc2e8c076da6a2c0ba5b9b6a", trechoExato := "a) serem localizadas de modo a não haver interferência entre os respectivos fluxos de ", inicio := 36426, fim := 36512, linhaInicio := 562, linhaFim := 562, ponteiroJson := "" }, { papel := "alinea_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2018-12-27;37", sourceId := 1593216288, snapshot := "txt/1593216288.txt", sha256 := "0bad92a4194416f1032948d335e05c968c48cf54cc2e8c076da6a2c0ba5b9b6a", trechoExato := "c) a soma das larguras de todas as portas equivalerá a uma largura total ", inicio := 36583, fim := 36656, linhaInicio := 565, linhaFim := 565, ponteiroJson := "" }]
theorem salto_ali_8045f9595a9b6833 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_ali_8045f9595a9b6833_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Nsr
