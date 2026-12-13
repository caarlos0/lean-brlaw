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

-- LO 991/2010 | verificada_no_kernel | Alínea duplicada em Art. 36, inciso I: e)
private def ali_dup_19a1f066bb7c2117_c0 : String := "e) as despesas que eonslltuem obriga<;óes eonslllueionals e legals do\nMunicipio (Saude, Eduea<;ào, assistènela soeial, precatórios e servic;:os de utilidade publica):\n"
private def ali_dup_19a1f066bb7c2117_c1 : String := "d) as decerrentes de eonvènlos, aeordo e ajustes flrmados com o Governo\nFederal e Estadual;\ne) das obras em and amen to;"
def ali_dup_19a1f066bb7c2117_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-06-21;991", sourceId := 856395775679, snapshot := "txt/856395775679.txt", sha256 := "8be199aa9c6651dac5cf3dd67d8b4d4a3d599af69e07e83ec8cbb762545cadb1", trechoExato := "", inicio := 23374, fim := 23661, linhaInicio := 397, linhaFim := 401, ponteiroJson := "", trechoPartes := [ali_dup_19a1f066bb7c2117_c0, ali_dup_19a1f066bb7c2117_c1] }
private def ali_dup_19a1f066bb7c2117_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 167, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_19a1f066bb7c2117_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_19a1f066bb7c2117_c0 = some (ali_dup_19a1f066bb7c2117_s0, [(.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_19a1f066bb7c2117_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 111, Char.ofNat 116, Char.ofNat 32, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 32, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]], charCount := 287, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_19a1f066bb7c2117_p1 : BrLaw.Evidencia.escanearParte ali_dup_19a1f066bb7c2117_s0 ali_dup_19a1f066bb7c2117_c1 = some (ali_dup_19a1f066bb7c2117_s1, [(.cabecalho .alinea 400 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_19a1f066bb7c2117_fim : BrLaw.Evidencia.finalizarScan ali_dup_19a1f066bb7c2117_s1 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_19a1f066bb7c2117 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_19a1f066bb7c2117_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_19a1f066bb7c2117_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_19a1f066bb7c2117_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_19a1f066bb7c2117_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_19a1f066bb7c2117_fim (by decide +kernel)

-- LO 535/2006 | verificada_no_kernel | Alínea duplicada em Art. 10, inciso II: e)
def ali_dup_ac143dfc3c014c11_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2006-07-03;535", sourceId := 98224774876, snapshot := "txt/98224774876.txt", sha256 := "5f3b1d2973dc14c5db9732801dd662d2ca5cd94ac413f88890331bbdb23b55bd", trechoExato := "e) outras despesas correntes;\nd) investimentos;\ne) invers6es jinanceiras, e", inicio := 6089, fim := 6164, linhaInicio := 127, linhaFim := 129, ponteiroJson := "" }
theorem ali_dup_ac143dfc3c014c11 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_ac143dfc3c014c11_evidencia .alinea [500] := by decide +kernel

-- LO 882/2009 | verificada_no_kernel | Alínea duplicada em Art. 36, inciso I: e)
private def ali_dup_d055c40eac987241_c0 : String := "e) as despesas que constituem obrigaryóes constitucionais e legais do Municipio\n(Saude, Edueal'30, assisteneia social, precat6rios e servil'OS de utilidade publiea);\n"
private def ali_dup_d055c40eac987241_c1 : String := "d) as decorrentes de convenios, acordo e ajustes firmados com o Governo\nFederal e Estadual;\ne) das obras em andamento;"
def ali_dup_d055c40eac987241_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-06-25;882", sourceId := 800521644980, snapshot := "txt/800521644980.txt", sha256 := "712cbc53b21b6e39d56eadd85adcc9c0e3f477339cce00efdc81fc956e07c9fc", trechoExato := "", inicio := 22953, fim := 23237, linhaInicio := 378, linhaFim := 382, ponteiroJson := "", trechoPartes := [ali_dup_d055c40eac987241_c0, ali_dup_d055c40eac987241_c1] }
private def ali_dup_d055c40eac987241_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 166, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d055c40eac987241_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_d055c40eac987241_c0 = some (ali_dup_d055c40eac987241_s0, [(.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_d055c40eac987241_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]], charCount := 284, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_d055c40eac987241_p1 : BrLaw.Evidencia.escanearParte ali_dup_d055c40eac987241_s0 ali_dup_d055c40eac987241_c1 = some (ali_dup_d055c40eac987241_s1, [(.cabecalho .alinea 400 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_d055c40eac987241_fim : BrLaw.Evidencia.finalizarScan ali_dup_d055c40eac987241_s1 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_d055c40eac987241 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_d055c40eac987241_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d055c40eac987241_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_d055c40eac987241_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_d055c40eac987241_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_d055c40eac987241_fim (by decide +kernel)

-- LO 690/2007 | verificada_no_kernel | Alínea duplicada em Art. 6, inciso I: a), b)
private def ali_dup_e2fc12033891ec99_c0 : String := "a) em nivel superior, em curso de gradua9ao plena em Pedagogia com habilita9ao\naa magisterio da educa\x1fao infantil ou anos iniciais do ensino fundamental; ou\nb) Curso Norrnal Superior; ou\n"
private def ali_dup_e2fc12033891ec99_c1 : String := "e) em nivel superior. em curso de licenciatura plena, precedida de forma\x1fo de\nmagisterio em nivel medio, na modalidade Normal.\n"
private def ali_dup_e2fc12033891ec99_c2 : String := "11 - para atuayao em campos especificos do conhecimento ou componente curricular:\na) em nivel superior em curso de licenciatura plena especifica; ou\n"
private def ali_dup_e2fc12033891ec99_c3 : String := "b) outra gradua9ao correspondente a areas do conhecimento,. especificas do"
def ali_dup_e2fc12033891ec99_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-11-08;690", sourceId := 954430145779, snapshot := "txt/954430145779.txt", sha256 := "7d772c267436fecd5b1a404f7802ea44a70de0de434445244ddb457fa8c8d6c9", trechoExato := "", inicio := 4091, fim := 4628, linhaInicio := 79, linhaFim := 86, ponteiroJson := "", trechoPartes := [ali_dup_e2fc12033891ec99_c0, ali_dup_e2fc12033891ec99_c1, ali_dup_e2fc12033891ec99_c2, ali_dup_e2fc12033891ec99_c3] }
private def ali_dup_e2fc12033891ec99_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 187, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e2fc12033891ec99_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_e2fc12033891ec99_c0 = some (ali_dup_e2fc12033891ec99_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def ali_dup_e2fc12033891ec99_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 314, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e2fc12033891ec99_p1 : BrLaw.Evidencia.escanearParte ali_dup_e2fc12033891ec99_s0 ali_dup_e2fc12033891ec99_c1 = some (ali_dup_e2fc12033891ec99_s1, [(.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e2fc12033891ec99_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 463, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e2fc12033891ec99_p2 : BrLaw.Evidencia.escanearParte ali_dup_e2fc12033891ec99_s1 ali_dup_e2fc12033891ec99_c2 = some (ali_dup_e2fc12033891ec99_s2, [(.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_e2fc12033891ec99_f3 : List Char := [Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 46, Char.ofNat 44, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 104, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 57, Char.ofNat 97, Char.ofNat 117, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 41, Char.ofNat 98]
private def ali_dup_e2fc12033891ec99_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_e2fc12033891ec99_f3 :: ali_dup_e2fc12033891ec99_s2.curFragsRev, charCount := 537, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e2fc12033891ec99_p3 : BrLaw.Evidencia.escanearParte ali_dup_e2fc12033891ec99_s2 ali_dup_e2fc12033891ec99_c3 = some (ali_dup_e2fc12033891ec99_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_e2fc12033891ec99_s2) (p := ali_dup_e2fc12033891ec99_c3) (frag := ali_dup_e2fc12033891ec99_f3) (n := 74) (by decide +kernel) rfl (by decide)
private theorem ali_dup_e2fc12033891ec99_fim : BrLaw.Evidencia.finalizarScan ali_dup_e2fc12033891ec99_s3 = some (.cabecalho .alinea 200 false, false) := by decide +kernel
theorem ali_dup_e2fc12033891ec99 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_e2fc12033891ec99_evidencia .alinea [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e2fc12033891ec99_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e2fc12033891ec99_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e2fc12033891ec99_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e2fc12033891ec99_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_e2fc12033891ec99_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_e2fc12033891ec99_fim (by decide +kernel)

-- LO 728/2008 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso I: a), b), c), d)
private def ali_dup_e4bc4ea07a300276_c0 : String := "a) área minima de 230,00 m';\nb) testada mínima de 11,00 m;\nc) recuo mlnimo frontal de 3,00 m;\nPUBLICADO\nDat. A'! .f-..2iLf2o.QL\nO\x1f\"o Q p\\Uy Yitg.\nPagina\" 03\nNO E.içOo, \x1f 75\n"
private def ali_dup_e4bc4ea07a300276_c1 : String := "d) afastamento mlnimo lateral de 1,50 m.\n11- Em se tratando de lotes de esquina:\na) área mlnima de 250,00 m';\nb) testada minima de 12,00 m;\nc) recuo mínimo frontal de 3,00 m;\n"
private def ali_dup_e4bc4ea07a300276_c2 : String := "d) afastamento mlnimo lateral interno de 1,50 m."
def ali_dup_e4bc4ea07a300276_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-01-31;728", sourceId := 638411513931, snapshot := "txt/638411513931.txt", sha256 := "0b5f6c4bb98a5cdc106e061f816e8b1f4dfbf3942eb1d3dfd12d00ed04daf517", trechoExato := "", inicio := 597, fim := 993, linhaInicio := 15, linhaFim := 28, ponteiroJson := "", trechoPartes := [ali_dup_e4bc4ea07a300276_c0, ali_dup_e4bc4ea07a300276_c1, ali_dup_e4bc4ea07a300276_c2] }
private def ali_dup_e4bc4ea07a300276_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 173, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e4bc4ea07a300276_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_e4bc4ea07a300276_c0 = some (ali_dup_e4bc4ea07a300276_s0, [(.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.cabecalho .alinea 300 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e4bc4ea07a300276_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 348, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e4bc4ea07a300276_p1 : BrLaw.Evidencia.escanearParte ali_dup_e4bc4ea07a300276_s0 ali_dup_e4bc4ea07a300276_c1 = some (ali_dup_e4bc4ea07a300276_s1, [(.cabecalho .alinea 400 false, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.cabecalho .alinea 300 false, false)]) := by decide +kernel
private def ali_dup_e4bc4ea07a300276_f2 : List Char := [Char.ofNat 46, Char.ofNat 109, Char.ofNat 32, Char.ofNat 48, Char.ofNat 53, Char.ofNat 44, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 105, Char.ofNat 110, Char.ofNat 108, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 97, Char.ofNat 102, Char.ofNat 97, Char.ofNat 32, Char.ofNat 41, Char.ofNat 100]
private def ali_dup_e4bc4ea07a300276_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_e4bc4ea07a300276_f2 :: ali_dup_e4bc4ea07a300276_s1.curFragsRev, charCount := 396, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e4bc4ea07a300276_p2 : BrLaw.Evidencia.escanearParte ali_dup_e4bc4ea07a300276_s1 ali_dup_e4bc4ea07a300276_c2 = some (ali_dup_e4bc4ea07a300276_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_e4bc4ea07a300276_s1) (p := ali_dup_e4bc4ea07a300276_c2) (frag := ali_dup_e4bc4ea07a300276_f2) (n := 48) (by decide +kernel) rfl (by decide)
private theorem ali_dup_e4bc4ea07a300276_fim : BrLaw.Evidencia.finalizarScan ali_dup_e4bc4ea07a300276_s2 = some (.cabecalho .alinea 400 false, false) := by decide +kernel
theorem ali_dup_e4bc4ea07a300276 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_e4bc4ea07a300276_evidencia .alinea [100, 200, 300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e4bc4ea07a300276_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e4bc4ea07a300276_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e4bc4ea07a300276_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_e4bc4ea07a300276_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_e4bc4ea07a300276_fim (by decide +kernel)

end BrLaw.Achados.Mer
