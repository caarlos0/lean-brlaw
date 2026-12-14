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

-- LO 2025/2017 | verificada_no_kernel | Inciso duplicado em Art. 92: IV
private def inc_dup_c77d6b29f0c1533a_c0 : String := "IV - extraviar ou deixar que se extravie, dolosamente, armamento ou munição da \nInstituição que estiver sob sua responsabilidade; \n"
private def inc_dup_c77d6b29f0c1533a_c1 : String := "V - crimes contra a Administração Pública, previstos na legislação penal; e, \nVI - ameaçar ou coagir por quaisquer meio membros da comissão processante e sindicante, \n"
private def inc_dup_c77d6b29f0c1533a_c2 : String := "superior, subordinado ou companheiro de igual classe no desempenho da função ou em razão \ndela. \nIV - Promover ou participar de Motim Armado. "
def inc_dup_c77d6b29f0c1533a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "txt/275.txt", sha256 := "0c396936ca6f4583412016d4258d5dfc58b52bd40368291ccec3aa3e3bc24408", trechoExato := "", inicio := 63402, fim := 63842, linhaInicio := 1156, linhaFim := 1162, ponteiroJson := "", trechoPartes := [inc_dup_c77d6b29f0c1533a_c0, inc_dup_c77d6b29f0c1533a_c1, inc_dup_c77d6b29f0c1533a_c2] }
private def inc_dup_c77d6b29f0c1533a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 131, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c77d6b29f0c1533a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_c77d6b29f0c1533a_c0 = some (inc_dup_c77d6b29f0c1533a_s0, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_c77d6b29f0c1533a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 298, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_c77d6b29f0c1533a_p1 : BrLaw.Evidencia.escanearParte inc_dup_c77d6b29f0c1533a_s0 inc_dup_c77d6b29f0c1533a_c1 = some (inc_dup_c77d6b29f0c1533a_s1, [(.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_c77d6b29f0c1533a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 46, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 109, Char.ofNat 105, Char.ofNat 116, Char.ofNat 111, Char.ofNat 77, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 440, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c77d6b29f0c1533a_p2 : BrLaw.Evidencia.escanearParte inc_dup_c77d6b29f0c1533a_s1 inc_dup_c77d6b29f0c1533a_c2 = some (inc_dup_c77d6b29f0c1533a_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_c77d6b29f0c1533a_fim : BrLaw.Evidencia.finalizarScan inc_dup_c77d6b29f0c1533a_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_c77d6b29f0c1533a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c77d6b29f0c1533a_evidencia .inciso [400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c77d6b29f0c1533a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c77d6b29f0c1533a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c77d6b29f0c1533a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_c77d6b29f0c1533a_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_c77d6b29f0c1533a_fim (by decide +kernel)

-- LO 1946/2015 | verificada_no_kernel | Inciso duplicado em Art. 4: I
private def inc_dup_d4e3a12ad7e5edd1_c0 : String := "I - O representante da comunidade local será indicado pelo Conselho Escolar em sua\nprimeira reunião.\n\nI - Na indicação do representante da comunidade local, serão considerados, entre\n"
private def inc_dup_d4e3a12ad7e5edd1_c1 : String := "outros, os critérios de disponibilidade, relação com o trabalho educacional desenvolvido na escola e representatividade junto à\ncomunidade local.\n\n"
private def inc_dup_d4e3a12ad7e5edd1_c2 : String := "8 4º Todos os segmentos existentes na comunidade escolar deverão estar representados\n"
private def inc_dup_d4e3a12ad7e5edd1_c3 : String := "no Conselho Escolar, assegurada a proporcionalidade de 50% para o conjunto dos segmentos pais/mães ou responsáveis legais\n"
private def inc_dup_d4e3a12ad7e5edd1_c4 : String := "e alunos/as e 50% para o conjunto dos/as trabalhadores/as em educação.\n\nI - No impedimento legal de membros do segmento alunos/as para compor a"
def inc_dup_d4e3a12ad7e5edd1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-09-29;1946", sourceId := 194, snapshot := "txt/194.txt", sha256 := "cb8d98dc4434724fca4ccca6c36d528cad07edfde565181fcaf6bf2157467b02", trechoExato := "", inicio := 2969, fim := 3649, linhaInicio := 63, linhaFim := 74, ponteiroJson := "", trechoPartes := [inc_dup_d4e3a12ad7e5edd1_c0, inc_dup_d4e3a12ad7e5edd1_c1, inc_dup_d4e3a12ad7e5edd1_c2, inc_dup_d4e3a12ad7e5edd1_c3, inc_dup_d4e3a12ad7e5edd1_c4] }
private def inc_dup_d4e3a12ad7e5edd1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d4e3a12ad7e5edd1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_d4e3a12ad7e5edd1_c0 = some (inc_dup_d4e3a12ad7e5edd1_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_d4e3a12ad7e5edd1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 330, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d4e3a12ad7e5edd1_p1 : BrLaw.Evidencia.escanearParte inc_dup_d4e3a12ad7e5edd1_s0 inc_dup_d4e3a12ad7e5edd1_c1 = some (inc_dup_d4e3a12ad7e5edd1_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_d4e3a12ad7e5edd1_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 415, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d4e3a12ad7e5edd1_p2 : BrLaw.Evidencia.escanearParte inc_dup_d4e3a12ad7e5edd1_s1 inc_dup_d4e3a12ad7e5edd1_c2 = some (inc_dup_d4e3a12ad7e5edd1_s2, [(.texto, false)]) := by decide +kernel
private def inc_dup_d4e3a12ad7e5edd1_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 537, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d4e3a12ad7e5edd1_p3 : BrLaw.Evidencia.escanearParte inc_dup_d4e3a12ad7e5edd1_s2 inc_dup_d4e3a12ad7e5edd1_c3 = some (inc_dup_d4e3a12ad7e5edd1_s3, [(.texto, false)]) := by decide +kernel
private def inc_dup_d4e3a12ad7e5edd1_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 47, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 117, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 98, Char.ofNat 109, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 78, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]], charCount := 680, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d4e3a12ad7e5edd1_p4 : BrLaw.Evidencia.escanearParte inc_dup_d4e3a12ad7e5edd1_s3 inc_dup_d4e3a12ad7e5edd1_c4 = some (inc_dup_d4e3a12ad7e5edd1_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_d4e3a12ad7e5edd1_fim : BrLaw.Evidencia.finalizarScan inc_dup_d4e3a12ad7e5edd1_s4 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_d4e3a12ad7e5edd1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_d4e3a12ad7e5edd1_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d4e3a12ad7e5edd1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d4e3a12ad7e5edd1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d4e3a12ad7e5edd1_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d4e3a12ad7e5edd1_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d4e3a12ad7e5edd1_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_d4e3a12ad7e5edd1_s4))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_d4e3a12ad7e5edd1_fim (by decide +kernel)

-- LO 1615/2008 | verificada_no_kernel | Inciso duplicado em Art. 1: I
private def inc_dup_f778528c72fcb040_c0 : String := "I - O orçamento Fiscal referente aos Poderes do Município, seus\nfundos, órgãos e entidades da administração municipal direta e indireta, inclusive fundações\n"
private def inc_dup_f778528c72fcb040_c1 : String := "instituídas e mantidas pelo poder público.\n\nI - O orçamento da seguridade social, abrangendo todas as"
def inc_dup_f778528c72fcb040_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2008-12-22;1615", sourceId := 2536, snapshot := "txt/2536.txt", sha256 := "fa3e87dadbcd174e78e54807cc02f0038ac26ed142cb6f56e22800982ac9061c", trechoExato := "", inicio := 683, fim := 941, linhaInicio := 27, linhaFim := 31, ponteiroJson := "", trechoPartes := [inc_dup_f778528c72fcb040_c0, inc_dup_f778528c72fcb040_c1] }
private def inc_dup_f778528c72fcb040_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 157, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f778528c72fcb040_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f778528c72fcb040_c0 = some (inc_dup_f778528c72fcb040_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f778528c72fcb040_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 111, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 103, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 114, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]], charCount := 258, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f778528c72fcb040_p1 : BrLaw.Evidencia.escanearParte inc_dup_f778528c72fcb040_s0 inc_dup_f778528c72fcb040_c1 = some (inc_dup_f778528c72fcb040_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_f778528c72fcb040_fim : BrLaw.Evidencia.finalizarScan inc_dup_f778528c72fcb040_s1 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_f778528c72fcb040 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f778528c72fcb040_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f778528c72fcb040_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f778528c72fcb040_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f778528c72fcb040_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f778528c72fcb040_fim (by decide +kernel)

end BrLaw.Achados.Gua
