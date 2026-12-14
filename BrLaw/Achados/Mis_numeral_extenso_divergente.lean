import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Mis

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mis

-- DL 7/2022 | verificada_no_kernel | Valor numérico (R$ 27.922,00) diverge do valor por extenso (R$ 27.992,00)
def num_extenso_6b24f42778c7185c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:decreto.legislativo:2022-08-29;7", sourceId := 90, snapshot := "txt/90.txt", sha256 := "6ec308ac42ce799479274b09e74129dbb7ad72ef83a22ea62afe0b81cf51cb70", trechoExato := "R$ 27.922,00 (vinte e sete mil novecentos e\nnoventa e dois reais)", inicio := 688, fim := 753, linhaInicio := 15, linhaFim := 16, ponteiroJson := "" }
theorem num_extenso_6b24f42778c7185c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_6b24f42778c7185c_evidencia none (.centavos .brl) 2792200 2799200 := by decide +kernel

end BrLaw.Achados.Mis
