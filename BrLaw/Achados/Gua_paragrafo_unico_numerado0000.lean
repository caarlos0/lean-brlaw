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

-- LC 1/2015 | verificada_no_kernel | Art. 29 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_35f7148ae8d95aec_c0 : String := "Art. 29. O Município poderá conceder isenção ou redução do ISS devido por\n     microempresa ou empresa de pequeno porte, obedecendo à legislação tributária vigente.\n\n"
private def par_isolado_35f7148ae8d95aec_c1 : String := "                              § 1º A concessão dos benefícios de que trata o caput deste artigo poderá ser\n     realizada:\n"
private def par_isolado_35f7148ae8d95aec_c2 : String := "                              I - mediante deliberação exclusiva e unilateral do Município, por decreto do poder\n     executivo;\n"
private def par_isolado_35f7148ae8d95aec_c3 : String := "                              II - de modo diferenciado para cada ramo de atividade.\n\n"
private def par_isolado_35f7148ae8d95aec_c4 : String := "                               Art. 30. O Microempreendedor Individual - MEI poderá optar pelo recolhimento"
def par_isolado_35f7148ae8d95aec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2015-04-27;1", sourceId := 228, snapshot := "txt/228.txt", sha256 := "4b876519735514e650407b7b122adf2f192e9e8caa0a77914e3cd802bbaf285e", trechoExato := "", inicio := 41790, fim := 42401, linhaInicio := 642, linhaFim := 651, ponteiroJson := "", trechoPartes := [par_isolado_35f7148ae8d95aec_c0, par_isolado_35f7148ae8d95aec_c1, par_isolado_35f7148ae8d95aec_c2, par_isolado_35f7148ae8d95aec_c3, par_isolado_35f7148ae8d95aec_c4] }
private def par_isolado_35f7148ae8d95aec_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 166, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_35f7148ae8d95aec_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_35f7148ae8d95aec_c0 = some (par_isolado_35f7148ae8d95aec_s0, [(.cabecalho .artigo 2900 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_35f7148ae8d95aec_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 289, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_35f7148ae8d95aec_p1 : BrLaw.Evidencia.escanearParte par_isolado_35f7148ae8d95aec_s0 par_isolado_35f7148ae8d95aec_c1 = some (par_isolado_35f7148ae8d95aec_s1, [(.cabecalho .paragrafo 100 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_35f7148ae8d95aec_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 418, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_35f7148ae8d95aec_p2 : BrLaw.Evidencia.escanearParte par_isolado_35f7148ae8d95aec_s1 par_isolado_35f7148ae8d95aec_c2 = some (par_isolado_35f7148ae8d95aec_s2, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_35f7148ae8d95aec_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 504, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_35f7148ae8d95aec_p3 : BrLaw.Evidencia.escanearParte par_isolado_35f7148ae8d95aec_s2 par_isolado_35f7148ae8d95aec_c3 = some (par_isolado_35f7148ae8d95aec_s3, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_35f7148ae8d95aec_f4 : List Char := [Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 104, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 73, Char.ofNat 69, Char.ofNat 77, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 111, Char.ofNat 114, Char.ofNat 99, Char.ofNat 105, Char.ofNat 77, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 46, Char.ofNat 48, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def par_isolado_35f7148ae8d95aec_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_35f7148ae8d95aec_f4 :: par_isolado_35f7148ae8d95aec_s3.curFragsRev, charCount := 611, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_35f7148ae8d95aec_p4 : BrLaw.Evidencia.escanearParte par_isolado_35f7148ae8d95aec_s3 par_isolado_35f7148ae8d95aec_c4 = some (par_isolado_35f7148ae8d95aec_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_35f7148ae8d95aec_s3) (p := par_isolado_35f7148ae8d95aec_c4) (frag := par_isolado_35f7148ae8d95aec_f4) (n := 107) (by decide +kernel) rfl (by decide)
private theorem par_isolado_35f7148ae8d95aec_fim : BrLaw.Evidencia.finalizarScan par_isolado_35f7148ae8d95aec_s4 = some (.cabecalho .artigo 3000 false, false) := by decide +kernel
theorem par_isolado_35f7148ae8d95aec : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_35f7148ae8d95aec_evidencia 2900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_35f7148ae8d95aec_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_35f7148ae8d95aec_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_35f7148ae8d95aec_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_35f7148ae8d95aec_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_35f7148ae8d95aec_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_35f7148ae8d95aec_s4))))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_35f7148ae8d95aec_fim (by decide +kernel)

end BrLaw.Achados.Gua
