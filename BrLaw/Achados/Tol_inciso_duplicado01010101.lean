import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LC 14/2009 | verificada_no_kernel | Inciso duplicado em Art. 5: I
private def inc_dup_4059ff0c532937eb_c0 : String := "I — quando o grau de risco da atividade não for considerado alto,\nconforme definido em regulamento, será emitido Alvará de Funcionamento Provisório,\n"
private def inc_dup_4059ff0c532937eb_c1 : String := "válido por até cento e oitenta dias, que permitirá o início de operação do estabelecimento\nimediatamente após o ato de registro;\n\n"
private def inc_dup_4059ff0c532937eb_c2 : String := "1H — sendo o grau de risco da atividade considerado alto, a licença\npara localização será concedida após a vistoria inicial das instalações consubstanciadas no\n"
private def inc_dup_4059ff0c532937eb_c3 : String := "alvará, decorrente das atividades sujeitas à fiscalização municipal nas suas zonas urbana e\nrural, mediante o recolhimento da respectiva taxa.\n\n"
private def inc_dup_4059ff0c532937eb_c4 : String := "$ 1º — Na hipótese do inciso I do caput deste artigo. deverão ser\nrespeitadas as condições abaixo especificadas:\n\nI — o Alvará de Funcionamento Provisório será acompanhado de"
def inc_dup_4059ff0c532937eb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2009-12-28;14", sourceId := 2199, snapshot := "txt/2199.txt", sha256 := "d7cf59269ea7a1adad6d9e74d05c199fbbae955f17a45ae340b5dba9f06f8d39", trechoExato := "", inicio := 7136, fim := 7893, linhaInicio := 169, linhaFim := 182, ponteiroJson := "", trechoPartes := [inc_dup_4059ff0c532937eb_c0, inc_dup_4059ff0c532937eb_c1, inc_dup_4059ff0c532937eb_c2, inc_dup_4059ff0c532937eb_c3, inc_dup_4059ff0c532937eb_c4] }
private def inc_dup_4059ff0c532937eb_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 149, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_4059ff0c532937eb_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_4059ff0c532937eb_c0 = some (inc_dup_4059ff0c532937eb_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_4059ff0c532937eb_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 279, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_4059ff0c532937eb_p1 : BrLaw.Evidencia.escanearParte inc_dup_4059ff0c532937eb_s0 inc_dup_4059ff0c532937eb_c1 = some (inc_dup_4059ff0c532937eb_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_4059ff0c532937eb_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 439, lineCount := 7, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_4059ff0c532937eb_p2 : BrLaw.Evidencia.escanearParte inc_dup_4059ff0c532937eb_s1 inc_dup_4059ff0c532937eb_c2 = some (inc_dup_4059ff0c532937eb_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_4059ff0c532937eb_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 583, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_4059ff0c532937eb_p3 : BrLaw.Evidencia.escanearParte inc_dup_4059ff0c532937eb_s2 inc_dup_4059ff0c532937eb_c3 = some (inc_dup_4059ff0c532937eb_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_4059ff0c532937eb_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 243, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 117, Char.ofNat 70, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 108, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73]], charCount := 757, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_4059ff0c532937eb_p4 : BrLaw.Evidencia.escanearParte inc_dup_4059ff0c532937eb_s3 inc_dup_4059ff0c532937eb_c4 = some (inc_dup_4059ff0c532937eb_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_4059ff0c532937eb_fim : BrLaw.Evidencia.finalizarScan inc_dup_4059ff0c532937eb_s4 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_4059ff0c532937eb : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_4059ff0c532937eb_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_4059ff0c532937eb_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_4059ff0c532937eb_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_4059ff0c532937eb_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_4059ff0c532937eb_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_4059ff0c532937eb_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_4059ff0c532937eb_s4))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_4059ff0c532937eb_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Inciso duplicado em Art. 48: II
def inc_dup_5dd5889f46bf723c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "II — Macrozonas Rurais;\n\nII — Macrozonas de Preservação Permanente;", inicio := 41011, fim := 41078, linhaInicio := 1026, linhaFim := 1028, ponteiroJson := "" }
theorem inc_dup_5dd5889f46bf723c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_5dd5889f46bf723c_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Tol
