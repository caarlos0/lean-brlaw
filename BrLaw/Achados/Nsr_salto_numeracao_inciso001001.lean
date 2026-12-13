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

-- LC 37/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 66: II seguido de IV
private def salto_inc_56da3ca6bd4ee5a3_c0 : String := "II -   pelo menos 1 (um) dos elevadores em cada pavilhão terá capacidade para o\ntransporte de macas, com dimensões internas mínimas de 1,20m x 2,20m (um metro e vinte\n"
private def salto_inc_56da3ca6bd4ee5a3_c1 : String := "centímetros por dois metros e vinte centímetros), com portas situadas na face de menor\ndimensão;\n\n\n\n"
private def salto_inc_56da3ca6bd4ee5a3_c2 : String := "          Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_56da3ca6bd4ee5a3_c3 : String := "        www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n"
private def salto_inc_56da3ca6bd4ee5a3_c4 : String := "\x0c        III -  o patamar do elevador em cada pavimento não poderá apresentar dimensão\ninferior a 3,00m (três metros), medidos perpendicularmente às portas do elevador;\n"
private def salto_inc_56da3ca6bd4ee5a3_c5 : String := "        IV -  a disposição das escadas, rampas ou elevadores deverá ser tal que nenhum"
def salto_inc_56da3ca6bd4ee5a3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2018-12-27;37", sourceId := 1593216288, snapshot := "txt/1593216288.txt", sha256 := "f429db5d1523e568aed84d582735cd968461b75e87b2d56bc9ceb997bce5208f", trechoExato := "", inicio := 55895, fim := 56617, linhaInicio := 830, linhaFim := 841, ponteiroJson := "", trechoPartes := [salto_inc_56da3ca6bd4ee5a3_c0, salto_inc_56da3ca6bd4ee5a3_c1, salto_inc_56da3ca6bd4ee5a3_c2, salto_inc_56da3ca6bd4ee5a3_c3, salto_inc_56da3ca6bd4ee5a3_c4, salto_inc_56da3ca6bd4ee5a3_c5] }
private def salto_inc_56da3ca6bd4ee5a3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 167, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_56da3ca6bd4ee5a3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_56da3ca6bd4ee5a3_c0 = some (salto_inc_56da3ca6bd4ee5a3_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_56da3ca6bd4ee5a3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 267, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_56da3ca6bd4ee5a3_p1 : BrLaw.Evidencia.escanearParte salto_inc_56da3ca6bd4ee5a3_s0 salto_inc_56da3ca6bd4ee5a3_c1 = some (salto_inc_56da3ca6bd4ee5a3_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_56da3ca6bd4ee5a3_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 366, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_56da3ca6bd4ee5a3_p2 : BrLaw.Evidencia.escanearParte salto_inc_56da3ca6bd4ee5a3_s1 salto_inc_56da3ca6bd4ee5a3_c2 = some (salto_inc_56da3ca6bd4ee5a3_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_56da3ca6bd4ee5a3_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 467, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_56da3ca6bd4ee5a3_p3 : BrLaw.Evidencia.escanearParte salto_inc_56da3ca6bd4ee5a3_s2 salto_inc_56da3ca6bd4ee5a3_c3 = some (salto_inc_56da3ca6bd4ee5a3_s3, [(.texto, false)]) := by decide +kernel
private def salto_inc_56da3ca6bd4ee5a3_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 636, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_56da3ca6bd4ee5a3_p4 : BrLaw.Evidencia.escanearParte salto_inc_56da3ca6bd4ee5a3_s3 salto_inc_56da3ca6bd4ee5a3_c4 = some (salto_inc_56da3ca6bd4ee5a3_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_56da3ca6bd4ee5a3_f5 : List Char := [Char.ofNat 109, Char.ofNat 117, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 118, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_56da3ca6bd4ee5a3_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_56da3ca6bd4ee5a3_f5 :: salto_inc_56da3ca6bd4ee5a3_s4.curFragsRev, charCount := 722, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_56da3ca6bd4ee5a3_p5 : BrLaw.Evidencia.escanearParte salto_inc_56da3ca6bd4ee5a3_s4 salto_inc_56da3ca6bd4ee5a3_c5 = some (salto_inc_56da3ca6bd4ee5a3_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_56da3ca6bd4ee5a3_s4) (p := salto_inc_56da3ca6bd4ee5a3_c5) (frag := salto_inc_56da3ca6bd4ee5a3_f5) (n := 86) (by decide +kernel) rfl (by decide)
private theorem salto_inc_56da3ca6bd4ee5a3_fim : BrLaw.Evidencia.finalizarScan salto_inc_56da3ca6bd4ee5a3_s5 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_56da3ca6bd4ee5a3 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_56da3ca6bd4ee5a3_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_56da3ca6bd4ee5a3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_56da3ca6bd4ee5a3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_56da3ca6bd4ee5a3_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_56da3ca6bd4ee5a3_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_56da3ca6bd4ee5a3_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_56da3ca6bd4ee5a3_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_56da3ca6bd4ee5a3_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_56da3ca6bd4ee5a3_fim (by decide +kernel)

-- LO 1674/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 23, § 1º: IV seguido de VI
private def salto_inc_60926291fc421f2c_c0 : String := "IV - Evolução do Patrimônio Líquido;\n\n       Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_60926291fc421f2c_c1 : String := "     www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n\x0c              V – Origem e Aplicação dos Recursos com a Alienação de Ativos;\n"
private def salto_inc_60926291fc421f2c_c2 : String := "              VI – Estimativa e Compensação da Renúncia de Receita;"
def salto_inc_60926291fc421f2c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-10-01;1674", sourceId := 834254950, snapshot := "txt/834254950.txt", sha256 := "04b857b187c84838bd57ecd3b14020f8d0d2ef104b86d53a75b1eb853e40cc06", trechoExato := "", inicio := 18162, fim := 18539, linhaInicio := 342, linhaFim := 347, ponteiroJson := "", trechoPartes := [salto_inc_60926291fc421f2c_c0, salto_inc_60926291fc421f2c_c1, salto_inc_60926291fc421f2c_c2] }
private def salto_inc_60926291fc421f2c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 134, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_60926291fc421f2c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_60926291fc421f2c_c0 = some (salto_inc_60926291fc421f2c_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_60926291fc421f2c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 310, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_60926291fc421f2c_p1 : BrLaw.Evidencia.escanearParte salto_inc_60926291fc421f2c_s0 salto_inc_60926291fc421f2c_c1 = some (salto_inc_60926291fc421f2c_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_60926291fc421f2c_f2 : List Char := [Char.ofNat 59, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 250, Char.ofNat 110, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 109, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_60926291fc421f2c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_60926291fc421f2c_f2 :: salto_inc_60926291fc421f2c_s1.curFragsRev, charCount := 377, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_60926291fc421f2c_p2 : BrLaw.Evidencia.escanearParte salto_inc_60926291fc421f2c_s1 salto_inc_60926291fc421f2c_c2 = some (salto_inc_60926291fc421f2c_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_60926291fc421f2c_s1) (p := salto_inc_60926291fc421f2c_c2) (frag := salto_inc_60926291fc421f2c_f2) (n := 67) (by decide +kernel) rfl (by decide)
private theorem salto_inc_60926291fc421f2c_fim : BrLaw.Evidencia.finalizarScan salto_inc_60926291fc421f2c_s2 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_60926291fc421f2c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_60926291fc421f2c_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_60926291fc421f2c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_60926291fc421f2c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_60926291fc421f2c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_60926291fc421f2c_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_60926291fc421f2c_fim (by decide +kernel)

end BrLaw.Achados.Nsr
