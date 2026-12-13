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

-- LO 1629/2020 | nao_verificada | Parágrafo duplicado em Art. 1: § 1º, § 2º
def par_dup_2130994add6364b9_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2020-06-09;1629", sourceId := 140093042807, snapshot := "txt/140093042807.txt", sha256 := "f48187ced7a98c07f245104fe0e742c48163e6412904b025f5026ef2dbdd7bdc", trechoExato := "§ 1°. A receita da comercialização de resíduos sólidos recicláveis reverterá ", inicio := 901, fim := 978, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }, { papel := "paragrafo_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2020-06-09;1629", sourceId := 140093042807, snapshot := "txt/140093042807.txt", sha256 := "f48187ced7a98c07f245104fe0e742c48163e6412904b025f5026ef2dbdd7bdc", trechoExato := "§ 1° Para fins de reincidência, serão consideradas quaisquer infrações a ", inicio := 2150, fim := 2223, linhaInicio := 42, linhaFim := 42, ponteiroJson := "" }]
theorem par_dup_2130994add6364b9 : BrLaw.Evidencia.RegraSobreDadosExtraidos par_dup_2130994add6364b9_evidencias (BrLaw.todosDuplicados [100, 200, 100, 200] [100, 200] = true) := by decide +kernel

end BrLaw.Achados.Mer
