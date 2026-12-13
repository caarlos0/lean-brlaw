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

-- LO 437/2005 | verificada_no_kernel | Salto na numeração de artigos: Art. 15 seguido de Art. 17
private def salto_art_cf15339a4f1819ac_c0 : String := "Art. 15. Na оlаЬо,а9ЭО da P,oposla O'93montaria, а. roceita5 е de5pe5a5 5е,ао\norc;:adas segundo as disроsi'fбеs desta Lei, podendo ainda ser corrigidas, 5е\n"
private def salto_art_cf15339a4f1819ac_c1 : String := "necessario, duгante а execu\x1fo orfYamentaria, сот base па vагiщ:ао do IGPM,\napurada по pe'iodo comp,eendido enl'e l' de Ag0510 а 31 de Dezemb,o de 2005,\n"
private def salto_art_cf15339a4f1819ac_c2 : String := "atгaves de ato pr6prio do Poder Executivo.\ncAPirULO IV\nDas Receitas\nАп. 16. Na estimativa das receitas observaгa as normas tecnicas е legais,\n"
private def salto_art_cf15339a4f1819ac_c3 : String := "considerara 05 efeitos das аltеГЗ'fоеs па legislac;:ao, da vaгiac;:ao do indice de\npre9Qs, do crescimento есопбmiсо ои de outro fator relevante е sera\n"
private def salto_art_cf15339a4f1819ac_c4 : String := "acompanhada de demonstгativDs de sua evoluc;ao nos exercicios de 2002. 2003 е\n2004, da Proje9ao ра'а 05 exercici05 de 2005 е 2006, е da melodologia de calculo\nе premissas utШzаdаs.\n"
private def salto_art_cf15339a4f1819ac_c5 : String := "Рап!йgгаfо Unico - А concessao de beneficios fiscais de carater geral serao\nconsiderados па previsao da Receita Or-;:amentaria de forma а assegurar о\n"
private def salto_art_cf15339a4f1819ac_c6 : String := "cumprimento das metas fiscais previstas рага о exercicio.\nArt. 17. No P,ojeto de Lei O'9amenla,ia, о montante p,evi510 ра,а а5 ,eceilas de"
def salto_art_cf15339a4f1819ac_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2005-06-16;437", sourceId := 618159090477, snapshot := "txt/618159090477.txt", sha256 := "dd5e40e4cb0b3daf700547092be419cd5d3aab13ae0e72b750d007769ee31f16", trechoExato := "", inicio := 9519, fim := 10589, linhaInicio := 195, linhaFim := 211, ponteiroJson := "", trechoPartes := [salto_art_cf15339a4f1819ac_c0, salto_art_cf15339a4f1819ac_c1, salto_art_cf15339a4f1819ac_c2, salto_art_cf15339a4f1819ac_c3, salto_art_cf15339a4f1819ac_c4, salto_art_cf15339a4f1819ac_c5, salto_art_cf15339a4f1819ac_c6] }
private def salto_art_cf15339a4f1819ac_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cf15339a4f1819ac_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_cf15339a4f1819ac_c0 = some (salto_art_cf15339a4f1819ac_s0, [(.cabecalho .artigo 1500 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_cf15339a4f1819ac_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 308, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem salto_art_cf15339a4f1819ac_p1 : BrLaw.Evidencia.escanearParte salto_art_cf15339a4f1819ac_s0 salto_art_cf15339a4f1819ac_c1 = some (salto_art_cf15339a4f1819ac_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cf15339a4f1819ac_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 450, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem salto_art_cf15339a4f1819ac_p2 : BrLaw.Evidencia.escanearParte salto_art_cf15339a4f1819ac_s1 salto_art_cf15339a4f1819ac_c2 = some (salto_art_cf15339a4f1819ac_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cf15339a4f1819ac_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 601, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cf15339a4f1819ac_p3 : BrLaw.Evidencia.escanearParte salto_art_cf15339a4f1819ac_s2 salto_art_cf15339a4f1819ac_c3 = some (salto_art_cf15339a4f1819ac_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cf15339a4f1819ac_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 782, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cf15339a4f1819ac_p4 : BrLaw.Evidencia.escanearParte salto_art_cf15339a4f1819ac_s3 salto_art_cf15339a4f1819ac_c4 = some (salto_art_cf15339a4f1819ac_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cf15339a4f1819ac_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 932, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cf15339a4f1819ac_p5 : BrLaw.Evidencia.escanearParte salto_art_cf15339a4f1819ac_s4 salto_art_cf15339a4f1819ac_c5 = some (salto_art_cf15339a4f1819ac_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_cf15339a4f1819ac_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 44, Char.ofNat 32, Char.ofNat 53, Char.ofNat 1072, Char.ofNat 32, Char.ofNat 1072, Char.ofNat 44, Char.ofNat 1072, Char.ofNat 1088, Char.ofNat 32, Char.ofNat 48, Char.ofNat 49, Char.ofNat 53, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 44, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 1086, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 105, Char.ofNat 44, Char.ofNat 97, Char.ofNat 108, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 57, Char.ofNat 39, Char.ofNat 79, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 44, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 78, Char.ofNat 32, Char.ofNat 46, Char.ofNat 55, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 1070, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem salto_art_cf15339a4f1819ac_p6 : BrLaw.Evidencia.escanearParte salto_art_cf15339a4f1819ac_s5 salto_art_cf15339a4f1819ac_c6 = some (salto_art_cf15339a4f1819ac_s6, [(.texto, false)]) := by decide +kernel
private theorem salto_art_cf15339a4f1819ac_fim : BrLaw.Evidencia.finalizarScan salto_art_cf15339a4f1819ac_s6 = some (.cabecalho .artigo 1700 false, false) := by decide +kernel
theorem salto_art_cf15339a4f1819ac : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_cf15339a4f1819ac_evidencia .artigo 1500 1700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cf15339a4f1819ac_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cf15339a4f1819ac_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cf15339a4f1819ac_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cf15339a4f1819ac_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cf15339a4f1819ac_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cf15339a4f1819ac_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_cf15339a4f1819ac_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_cf15339a4f1819ac_s6))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_cf15339a4f1819ac_fim (by decide +kernel)

end BrLaw.Achados.Mer
