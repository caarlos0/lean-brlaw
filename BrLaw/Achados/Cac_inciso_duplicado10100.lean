import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 1/2012 | verificada_no_kernel | Inciso duplicado em Art. 133, § 1º: VI
def inc_dup_a473fa6f5f1c5e15_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2012-03-15;1", sourceId := 55, snapshot := "txt/55.txt", sha256 := "f8bf15b7b5c6ce58ca5605e0c3d80ac439fb6facc16629eb14b0bdc2dced7785", trechoExato := "VI – relatórios;\n\x0c                                           Resolução nº 001/2012 – fls. 20\n     VII – recursos;\n\n     VI – vetos;", inicio := 29207, fim := 29338, linhaInicio := 771, linhaFim := 775, ponteiroJson := "" }
theorem inc_dup_a473fa6f5f1c5e15 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a473fa6f5f1c5e15_evidencia .inciso [600] := by decide +kernel

end BrLaw.Achados.Cac
