import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 2949/2022 | verificada_no_kernel | Inciso duplicado em Art. 6: VII
private def inc_dup_7a65559d0bc5400b_c0 : String := "VII - recorrer, no prazo de 15 (quinze) dias após sua ciência, com direito a ampla\ndefesa, de ato considerado lesivo ao direito ou contrário a este Contrato de Consórcio, emanado\n"
private def inc_dup_7a65559d0bc5400b_c1 : String := "pela Diretoria Executiva;\n\nVII - retirar-se do Consórcio, atendidas as disposições aqui descritas."
def inc_dup_7a65559d0bc5400b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-03-30;2949", sourceId := 1964, snapshot := "txt/1964.txt", sha256 := "93d32d14b54f05753630f11362515fb514544bb239b6193ce67c03caa1cc2fb1", trechoExato := "", inicio := 15984, fim := 16261, linhaInicio := 321, linhaFim := 325, ponteiroJson := "", trechoPartes := [inc_dup_7a65559d0bc5400b_c0, inc_dup_7a65559d0bc5400b_c1] }
private def inc_dup_7a65559d0bc5400b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7a65559d0bc5400b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_7a65559d0bc5400b_c0 = some (inc_dup_7a65559d0bc5400b_s0, [(.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7a65559d0bc5400b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 114, Char.ofNat 243, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 45, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 105, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 277, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7a65559d0bc5400b_p1 : BrLaw.Evidencia.escanearParte inc_dup_7a65559d0bc5400b_s0 inc_dup_7a65559d0bc5400b_c1 = some (inc_dup_7a65559d0bc5400b_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_7a65559d0bc5400b_fim : BrLaw.Evidencia.finalizarScan inc_dup_7a65559d0bc5400b_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_7a65559d0bc5400b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_7a65559d0bc5400b_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7a65559d0bc5400b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7a65559d0bc5400b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_7a65559d0bc5400b_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_7a65559d0bc5400b_fim (by decide +kernel)

-- LO 2949/2022 | verificada_no_kernel | Inciso duplicado em Art. 21: VII, IX
private def inc_dup_f64820d94266a297_c0 : String := "VII - homologar as licitações realizadas pelo Consórcio;\n\nVII - praticar outras ações e atividades compatíveis com seu cargo, se\n"
private def inc_dup_f64820d94266a297_c1 : String := "delegadas pela Assembleia Geral, inclusive representar o Consórcio perante Instituições\nFinanceiras, juntamente com o Secretário Executivo, procedendo à movimentação de recursos\n"
private def inc_dup_f64820d94266a297_c2 : String := "financeiros, aplicações financeiras e investimentos;\n\nIX - editar instruções normativas, expedir portarias e promulgar resoluções,\n"
private def inc_dup_f64820d94266a297_c3 : String := "devendo esta última ser referendada na próxima Assembleia Geral subsequente ao ato;\n\nIX - cumprir e fazer cumprir as determinações contidas neste Contrato de"
def inc_dup_f64820d94266a297_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-03-30;2949", sourceId := 1964, snapshot := "txt/1964.txt", sha256 := "93d32d14b54f05753630f11362515fb514544bb239b6193ce67c03caa1cc2fb1", trechoExato := "", inicio := 33026, fim := 33621, linhaInicio := 744, linhaFim := 754, ponteiroJson := "", trechoPartes := [inc_dup_f64820d94266a297_c0, inc_dup_f64820d94266a297_c1, inc_dup_f64820d94266a297_c2, inc_dup_f64820d94266a297_c3] }
private def inc_dup_f64820d94266a297_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 129, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f64820d94266a297_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f64820d94266a297_c0 = some (inc_dup_f64820d94266a297_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.cabecalho .inciso 700 false, false)]) := by decide +kernel
private def inc_dup_f64820d94266a297_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 307, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f64820d94266a297_p1 : BrLaw.Evidencia.escanearParte inc_dup_f64820d94266a297_s0 inc_dup_f64820d94266a297_c1 = some (inc_dup_f64820d94266a297_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f64820d94266a297_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 438, lineCount := 8, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_f64820d94266a297_p2 : BrLaw.Evidencia.escanearParte inc_dup_f64820d94266a297_s1 inc_dup_f64820d94266a297_c2 = some (inc_dup_f64820d94266a297_s2, [(.texto, false), (.texto, false), (.cabecalho .inciso 900 false, false)]) := by decide +kernel
private def inc_dup_f64820d94266a297_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 122, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73]], charCount := 595, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f64820d94266a297_p3 : BrLaw.Evidencia.escanearParte inc_dup_f64820d94266a297_s2 inc_dup_f64820d94266a297_c3 = some (inc_dup_f64820d94266a297_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_f64820d94266a297_fim : BrLaw.Evidencia.finalizarScan inc_dup_f64820d94266a297_s3 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem inc_dup_f64820d94266a297 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f64820d94266a297_evidencia .inciso [700, 900] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f64820d94266a297_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f64820d94266a297_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f64820d94266a297_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f64820d94266a297_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f64820d94266a297_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f64820d94266a297_fim (by decide +kernel)

-- LC 11/2022 | verificada_no_kernel | Inciso duplicado em Art. 49: II
def inc_dup_f83722f06e90acac_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei.complementar:2022-11-29;11", sourceId := 874, snapshot := "txt/874.txt", sha256 := "bdf16a1282438540d3b28d9e6d0595c57a20ca4c7720a79b2b0cb5ea8a2a6c60", trechoExato := "II - os imóveis localizados na área rural do Municipio;\n\nII - as atividades econômicas, sociais, assistenciais e religiosas, com ou sem finalidade", inicio := 36978, fim := 37124, linhaInicio := 832, linhaFim := 834, ponteiroJson := "" }
theorem inc_dup_f83722f06e90acac : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f83722f06e90acac_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Sth
