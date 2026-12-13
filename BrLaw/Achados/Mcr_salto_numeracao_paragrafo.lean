import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LO 5293/2021 | verificada_no_kernel | Salto na numeração de parágrafos em Art. 14: § 13 seguido de § 15
private def salto_par_b3d782954360d363_c0 : String := "§ 13. Na Secretaria Municipal de Assistência Social:\n1 - 01 (um) cargo de Diretor Geral;\nII - 01 (um) cargo de Diretor de Secretaria;\nIII - 01 (um) cargo de Diretor de Departamento;\n"
private def salto_par_b3d782954360d363_c1 : String := "I - 04 (quatro) cargos de Chefe de Setor;\nV - 03 (três) cargos de Assessor de Secretaria;\nVI - 03 (três) cargos de Assessor de Departamento;\nVII - 01 (um) cargo de Assessor de Setor.\n"
private def salto_par_b3d782954360d363_c2 : String := "§ 15. Na Secretaria Municipal de Cultura:"
def salto_par_b3d782954360d363_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2021-12-13;5293", sourceId := 10477, snapshot := "txt/10477.txt", sha256 := "1734aed6211d23b24e4be6da8b0f79a34c8b8b7332a045e38e3401bdf727115a", trechoExato := "", inicio := 8748, fim := 9154, linhaInicio := 178, linhaFim := 186, ponteiroJson := "", trechoPartes := [salto_par_b3d782954360d363_c0, salto_par_b3d782954360d363_c1, salto_par_b3d782954360d363_c2] }
private def salto_par_b3d782954360d363_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 182, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_par_b3d782954360d363_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_par_b3d782954360d363_c0 = some (salto_par_b3d782954360d363_s0, [(.cabecalho .paragrafo 1300 false, false), (.texto, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def salto_par_b3d782954360d363_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 365, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_par_b3d782954360d363_p1 : BrLaw.Evidencia.escanearParte salto_par_b3d782954360d363_s0 salto_par_b3d782954360d363_c1 = some (salto_par_b3d782954360d363_s1, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false), (.cabecalho .inciso 700 false, false)]) := by decide +kernel
private def salto_par_b3d782954360d363_f2 : List Char := [Char.ofNat 58, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 108, Char.ofNat 117, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 78, Char.ofNat 32, Char.ofNat 46, Char.ofNat 53, Char.ofNat 49, Char.ofNat 32, Char.ofNat 167]
private def salto_par_b3d782954360d363_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_par_b3d782954360d363_f2 :: salto_par_b3d782954360d363_s1.curFragsRev, charCount := 406, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_par_b3d782954360d363_p2 : BrLaw.Evidencia.escanearParte salto_par_b3d782954360d363_s1 salto_par_b3d782954360d363_c2 = some (salto_par_b3d782954360d363_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_par_b3d782954360d363_s1) (p := salto_par_b3d782954360d363_c2) (frag := salto_par_b3d782954360d363_f2) (n := 41) (by decide +kernel) rfl (by decide)
private theorem salto_par_b3d782954360d363_fim : BrLaw.Evidencia.finalizarScan salto_par_b3d782954360d363_s2 = some (.cabecalho .paragrafo 1500 false, false) := by decide +kernel
theorem salto_par_b3d782954360d363 : BrLaw.Evidencia.SaltoExtraidoConfere salto_par_b3d782954360d363_evidencia .paragrafo 1300 1500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_b3d782954360d363_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_b3d782954360d363_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_b3d782954360d363_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_par_b3d782954360d363_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_par_b3d782954360d363_fim (by decide +kernel)

end BrLaw.Achados.Mcr
