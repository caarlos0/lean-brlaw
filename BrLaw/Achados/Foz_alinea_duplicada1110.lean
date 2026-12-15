import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- DEC 26437/2018 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso I: e)
def ali_dup_677c4826bac3eadf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:decreto:2018-06-05;26437", sourceId := 1889, snapshot := "txt/1889.txt", sha256 := "a47bd6ed0d55037ffa181ce55fecf0a50e778aed07f023244f391c1e72918d54", trechoExato := "e) Revogado pelo Art. 1º. - Decreto Executivo nº 28.577, de 30 de setembro de 2020.\ne) Secretaria Municipal de Assistência Social - SMAS:", inicio := 1657, fim := 1794, linhaInicio := 21, linhaFim := 22, ponteiroJson := "" }
theorem ali_dup_677c4826bac3eadf : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_677c4826bac3eadf_evidencia .alinea [500] := by decide +kernel

-- LO 2843/2003 | verificada_no_kernel | Alínea duplicada em Art. 2, inciso I: b)
private def ali_dup_6b8408d821df71c3_c0 : String := "b) Exame Médico na Validade.\n\n                 11- Documentação obrigatória para a aeronave:\n\n                 a)   Certificado de Autorização de Vôo - CAV;\n"
private def ali_dup_6b8408d821df71c3_c1 : String := "                 b)   Certificado de Marca Experimental - CME;"
def ali_dup_6b8408d821df71c3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-12-01;2843", sourceId := 5005, snapshot := "txt/5005.txt", sha256 := "632cb89383f3f232828613e11c1bca5e8ca5dc5318309f6de8151cf9af2616db", trechoExato := "", inicio := 1173, fim := 1392, linhaInicio := 26, linhaFim := 31, ponteiroJson := "", trechoPartes := [ali_dup_6b8408d821df71c3_c0, ali_dup_6b8408d821df71c3_c1] }
private def ali_dup_6b8408d821df71c3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 157, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_6b8408d821df71c3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_6b8408d821df71c3_c0 = some (ali_dup_6b8408d821df71c3_s0, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_6b8408d821df71c3_f1 : List Char := [Char.ofNat 59, Char.ofNat 69, Char.ofNat 77, Char.ofNat 67, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 77, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 101, Char.ofNat 67, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def ali_dup_6b8408d821df71c3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_6b8408d821df71c3_f1 :: ali_dup_6b8408d821df71c3_s0.curFragsRev, charCount := 219, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_6b8408d821df71c3_p1 : BrLaw.Evidencia.escanearParte ali_dup_6b8408d821df71c3_s0 ali_dup_6b8408d821df71c3_c1 = some (ali_dup_6b8408d821df71c3_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_6b8408d821df71c3_s0) (p := ali_dup_6b8408d821df71c3_c1) (frag := ali_dup_6b8408d821df71c3_f1) (n := 62) (by decide +kernel) rfl (by decide)
private theorem ali_dup_6b8408d821df71c3_fim : BrLaw.Evidencia.finalizarScan ali_dup_6b8408d821df71c3_s1 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_6b8408d821df71c3 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_6b8408d821df71c3_evidencia .alinea [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_6b8408d821df71c3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_6b8408d821df71c3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_6b8408d821df71c3_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_6b8408d821df71c3_fim (by decide +kernel)

-- LO 4171/2013 | verificada_no_kernel | Alínea duplicada em Art. 3, inciso II: e)
private def ali_dup_8364426ba8669f3d_c0 : String := "e) o nome da pessoa física ou jurídica, de direito público ou privado, que adotou a\nnascente;\n\nd) as informações com fins de educação ambiental, prestadas por técnicos\n\n"
private def ali_dup_8364426ba8669f3d_c1 : String := "devidamente habilitados, para registro em arquivo com fins de monitoramento ambiental,\ncaracterizando os recursos naturais da área como água, solo, fauna e flora;\n\n"
private def ali_dup_8364426ba8669f3d_c2 : String := "e) os nomes dos técnicos que prestaram as informações ambientais constantes da"
def ali_dup_8364426ba8669f3d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2013-12-12;4171", sourceId := 958, snapshot := "txt/958.txt", sha256 := "19000d222428784b01b61edfec8024886672406e98a24aff07971f3574962c4d", trechoExato := "", inicio := 1024, fim := 1435, linhaInicio := 38, linhaFim := 46, ponteiroJson := "", trechoPartes := [ali_dup_8364426ba8669f3d_c0, ali_dup_8364426ba8669f3d_c1, ali_dup_8364426ba8669f3d_c2] }
private def ali_dup_8364426ba8669f3d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 169, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_8364426ba8669f3d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_8364426ba8669f3d_c0 = some (ali_dup_8364426ba8669f3d_s0, [(.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 400 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_8364426ba8669f3d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 333, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_8364426ba8669f3d_p1 : BrLaw.Evidencia.escanearParte ali_dup_8364426ba8669f3d_s0 ali_dup_8364426ba8669f3d_c1 = some (ali_dup_8364426ba8669f3d_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_8364426ba8669f3d_f2 : List Char := [Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 98, Char.ofNat 109, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 99, Char.ofNat 233, Char.ofNat 116, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 109, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]
private def ali_dup_8364426ba8669f3d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_8364426ba8669f3d_f2 :: ali_dup_8364426ba8669f3d_s1.curFragsRev, charCount := 411, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_8364426ba8669f3d_p2 : BrLaw.Evidencia.escanearParte ali_dup_8364426ba8669f3d_s1 ali_dup_8364426ba8669f3d_c2 = some (ali_dup_8364426ba8669f3d_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_8364426ba8669f3d_s1) (p := ali_dup_8364426ba8669f3d_c2) (frag := ali_dup_8364426ba8669f3d_f2) (n := 78) (by decide +kernel) rfl (by decide)
private theorem ali_dup_8364426ba8669f3d_fim : BrLaw.Evidencia.finalizarScan ali_dup_8364426ba8669f3d_s2 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_8364426ba8669f3d : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_8364426ba8669f3d_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_8364426ba8669f3d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_8364426ba8669f3d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_8364426ba8669f3d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_8364426ba8669f3d_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_8364426ba8669f3d_fim (by decide +kernel)

-- LC 170/2011 | verificada_no_kernel | Alínea duplicada em Art. 10, inciso II: e)
def ali_dup_a554e30ae378cc80_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2011-06-01;170", sourceId := 3698, snapshot := "txt/3698.txt", sha256 := "d78f2dee8cbe21772c48779d55b8dcdd2380401f54166bccdb93dce501aef58b", trechoExato := "e) meio-fio e pavimentação asfáltica;\n\nd) rede de drenagem e escoamento de águas pluviais;\n\ne) arborização;", inicio := 15333, fim := 15440, linhaInicio := 356, linhaFim := 360, ponteiroJson := "" }
theorem ali_dup_a554e30ae378cc80 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_a554e30ae378cc80_evidencia .alinea [500] := by decide +kernel

-- LC 107/2006 | nao_verificada | Alínea duplicada em Art. 65, inciso I: c)
def ali_dup_f9ab0b60c28a911a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2006-04-19;107", sourceId := 1825, snapshot := "txt/1825.txt", sha256 := "bde9dfe5f7aef4c3533111e8b0f10618c7e0abe57d28c0ffc3b1394b30f5d0f0", trechoExato := "c) os demais documentos contábeis e financeiros exigidos pela legislação nacional aplicável à", inicio := 64980, fim := 65073, linhaInicio := 1271, linhaFim := 1271, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2006-04-19;107", sourceId := 1825, snapshot := "txt/1825.txt", sha256 := "bde9dfe5f7aef4c3533111e8b0f10618c7e0abe57d28c0ffc3b1394b30f5d0f0", trechoExato := "c) o Orçamento Anual;", inicio := 65294, fim := 65315, linhaInicio := 1279, linhaFim := 1279, ponteiroJson := "" }]
theorem ali_dup_f9ab0b60c28a911a : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_f9ab0b60c28a911a_evidencias (BrLaw.todosDuplicados [100, 200, 300, 300] [300] = true) := by decide +kernel

end BrLaw.Achados.Foz
