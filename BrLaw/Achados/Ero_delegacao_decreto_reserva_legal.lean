import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Delegacao

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3525/2025 | verificada_no_kernel | Delega a Decreto a fixação do valor de multa sem faixa legal (piso/teto) na norma (CF/88 art. 5º, II; CTN art. 97, V)
def deleg_dec_7e6748e5dce65ec8_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-09-02;3525", sourceId := 785, snapshot := "txt/785.txt", sha256 := "d25ee2838f15241b79da9686d183bd825dc4e934268c294719d5a90cfc9d8b0f", trechoExato := "As normas de acessibilidade, infrações, valores e\nformas para aplicação das multas no município, serão fixadas por decreto próprio a\nser publicado pelo poder executivo.", inicio := 14996, fim := 15164, linhaInicio := 226, linhaFim := 228, ponteiroJson := "" }
theorem deleg_dec_7e6748e5dce65ec8 : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_7e6748e5dce65ec8_clausula { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

end BrLaw.Achados.Ero
