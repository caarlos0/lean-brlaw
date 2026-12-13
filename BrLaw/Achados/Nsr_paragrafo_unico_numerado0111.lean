import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1092/2007 | verificada_no_kernel | Art. 3 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_89f9dda3d910bff6_c0 : String := "Art. 3° - Os proprietários de imóveis com vegetação rasteira com\naltura superior a 30 (trinta) centímetros, ou com detritos em seu interior\n"
private def par_isolado_89f9dda3d910bff6_c1 : String := "serão notificados para procederem à limpeza no prazo de 15 (quinze) dias.\n§ 1° - Esgotado o prazo inicial o mesmo estará sujeito à multa\n"
private def par_isolado_89f9dda3d910bff6_c2 : String := "de 01 (uma) Unidade de Referência do Município de Nova Santa Rosa, tendo\nentão, prazo adicional de 15 (quinze) dias para execução dos serviços de\nlimpeza. \n"
private def par_isolado_89f9dda3d910bff6_c3 : String := "Art. 4° - A fiscalização será exercida através do órgão da"
def par_isolado_89f9dda3d910bff6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-10-24;1092", sourceId := 989945446, snapshot := "txt/989945446.txt", sha256 := "ab811a43a0d4ee9599da652a3c4f876ae20a470dd0da75cf02a35a5e901e20cc", trechoExato := "", inicio := 1076, fim := 1567, linhaInicio := 19, linhaFim := 26, ponteiroJson := "", trechoPartes := [par_isolado_89f9dda3d910bff6_c0, par_isolado_89f9dda3d910bff6_c1, par_isolado_89f9dda3d910bff6_c2, par_isolado_89f9dda3d910bff6_c3] }
private def par_isolado_89f9dda3d910bff6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 140, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_89f9dda3d910bff6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_89f9dda3d910bff6_c0 = some (par_isolado_89f9dda3d910bff6_s0, [(.cabecalho .artigo 300 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_89f9dda3d910bff6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 277, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_89f9dda3d910bff6_p1 : BrLaw.Evidencia.escanearParte par_isolado_89f9dda3d910bff6_s0 par_isolado_89f9dda3d910bff6_c1 = some (par_isolado_89f9dda3d910bff6_s1, [(.texto, false), (.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_isolado_89f9dda3d910bff6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 433, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_89f9dda3d910bff6_p2 : BrLaw.Evidencia.escanearParte par_isolado_89f9dda3d910bff6_s1 par_isolado_89f9dda3d910bff6_c2 = some (par_isolado_89f9dda3d910bff6_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_89f9dda3d910bff6_f3 : List Char := [Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 103, Char.ofNat 114, Char.ofNat 243, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 233, Char.ofNat 118, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 114, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 176, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def par_isolado_89f9dda3d910bff6_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_89f9dda3d910bff6_f3 :: par_isolado_89f9dda3d910bff6_s2.curFragsRev, charCount := 491, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_89f9dda3d910bff6_p3 : BrLaw.Evidencia.escanearParte par_isolado_89f9dda3d910bff6_s2 par_isolado_89f9dda3d910bff6_c3 = some (par_isolado_89f9dda3d910bff6_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_89f9dda3d910bff6_s2) (p := par_isolado_89f9dda3d910bff6_c3) (frag := par_isolado_89f9dda3d910bff6_f3) (n := 58) (by decide +kernel) rfl (by decide)
private theorem par_isolado_89f9dda3d910bff6_fim : BrLaw.Evidencia.finalizarScan par_isolado_89f9dda3d910bff6_s3 = some (.cabecalho .artigo 400 false, false) := by decide +kernel
theorem par_isolado_89f9dda3d910bff6 : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_89f9dda3d910bff6_evidencia 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_89f9dda3d910bff6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_89f9dda3d910bff6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_89f9dda3d910bff6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_89f9dda3d910bff6_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_89f9dda3d910bff6_s3)))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_89f9dda3d910bff6_fim (by decide +kernel)

end BrLaw.Achados.Nsr
