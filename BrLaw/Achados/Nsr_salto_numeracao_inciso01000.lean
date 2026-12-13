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

-- LO 1533/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: III seguido de V
private def salto_inc_7ae0cd0f541c1b9e_c0 : String := "III – Chefe de Setor do Gabinete do Prefeito – uma vaga – simbologia de\nvencimentos: CC-05, na Assessoria do Gabinete do Prefeito;\n\n\n\n"
private def salto_inc_7ae0cd0f541c1b9e_c1 : String := "       Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_7ae0cd0f541c1b9e_c2 : String := "     www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n"
private def salto_inc_7ae0cd0f541c1b9e_c3 : String := "\x0c             IV – Chefe de Unidade do Contra Turno Social – uma vaga – simbologia\nde vencimentos: CC-06, na Secretaria de Assistência Social;\n"
private def salto_inc_7ae0cd0f541c1b9e_c4 : String := "             V – Chefe da Unidade de Obras Públicas – uma vaga – simbologia de"
def salto_inc_7ae0cd0f541c1b9e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2013-04-10;1533", sourceId := 2053499950, snapshot := "txt/2053499950.txt", sha256 := "849e9f0448cc46be63fd19518c3d8adf1e1f1d6d5c913626eeff08e1cc7b352c", trechoExato := "", inicio := 1963, fim := 2515, linhaInicio := 42, linhaFim := 51, ponteiroJson := "", trechoPartes := [salto_inc_7ae0cd0f541c1b9e_c0, salto_inc_7ae0cd0f541c1b9e_c1, salto_inc_7ae0cd0f541c1b9e_c2, salto_inc_7ae0cd0f541c1b9e_c3, salto_inc_7ae0cd0f541c1b9e_c4] }
private def salto_inc_7ae0cd0f541c1b9e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 134, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7ae0cd0f541c1b9e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_7ae0cd0f541c1b9e_c0 = some (salto_inc_7ae0cd0f541c1b9e_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_7ae0cd0f541c1b9e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 231, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7ae0cd0f541c1b9e_p1 : BrLaw.Evidencia.escanearParte salto_inc_7ae0cd0f541c1b9e_s0 salto_inc_7ae0cd0f541c1b9e_c1 = some (salto_inc_7ae0cd0f541c1b9e_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_7ae0cd0f541c1b9e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 331, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7ae0cd0f541c1b9e_p2 : BrLaw.Evidencia.escanearParte salto_inc_7ae0cd0f541c1b9e_s1 salto_inc_7ae0cd0f541c1b9e_c2 = some (salto_inc_7ae0cd0f541c1b9e_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_7ae0cd0f541c1b9e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 474, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7ae0cd0f541c1b9e_p3 : BrLaw.Evidencia.escanearParte salto_inc_7ae0cd0f541c1b9e_s2 salto_inc_7ae0cd0f541c1b9e_c3 = some (salto_inc_7ae0cd0f541c1b9e_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_7ae0cd0f541c1b9e_f4 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 103, Char.ofNat 111, Char.ofNat 108, Char.ofNat 111, Char.ofNat 98, Char.ofNat 109, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 97, Char.ofNat 103, Char.ofNat 97, Char.ofNat 118, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 117, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 80, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 79, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 85, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 104, Char.ofNat 67, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_7ae0cd0f541c1b9e_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_7ae0cd0f541c1b9e_f4 :: salto_inc_7ae0cd0f541c1b9e_s3.curFragsRev, charCount := 552, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7ae0cd0f541c1b9e_p4 : BrLaw.Evidencia.escanearParte salto_inc_7ae0cd0f541c1b9e_s3 salto_inc_7ae0cd0f541c1b9e_c4 = some (salto_inc_7ae0cd0f541c1b9e_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_7ae0cd0f541c1b9e_s3) (p := salto_inc_7ae0cd0f541c1b9e_c4) (frag := salto_inc_7ae0cd0f541c1b9e_f4) (n := 78) (by decide +kernel) rfl (by decide)
private theorem salto_inc_7ae0cd0f541c1b9e_fim : BrLaw.Evidencia.finalizarScan salto_inc_7ae0cd0f541c1b9e_s4 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_7ae0cd0f541c1b9e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7ae0cd0f541c1b9e_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7ae0cd0f541c1b9e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7ae0cd0f541c1b9e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7ae0cd0f541c1b9e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7ae0cd0f541c1b9e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7ae0cd0f541c1b9e_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_7ae0cd0f541c1b9e_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_7ae0cd0f541c1b9e_fim (by decide +kernel)

end BrLaw.Achados.Nsr
