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

-- LO 4617/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 20: I seguido de IV
private def salto_inc_596e22074276bbbe_c0 : String := "I - após 60 (sessenta) dias consecutivos em situação de atraso no pagamento do preço previsto\nno Termo de Permissão de Uso;\n\n"
private def salto_inc_596e22074276bbbe_c1 : String := "HI - quando a Permissionária promover a transferência da Permissão sem autorização prévia da\nPermitente;\n\nIV - quando a Permissionária descumprir os prazos fixados pelo Permitente."
def salto_inc_596e22074276bbbe_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-05-17;4617", sourceId := 70, snapshot := "txt/70.txt", sha256 := "c3ba672122daa3cd39a106ed301e9dc4d9e5ede9f71c3c3ccbd274e2b55b8d42", trechoExato := "", inicio := 15851, fim := 16156, linhaInicio := 311, linhaFim := 317, ponteiroJson := "", trechoPartes := [salto_inc_596e22074276bbbe_c0, salto_inc_596e22074276bbbe_c1] }
private def salto_inc_596e22074276bbbe_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 125, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_596e22074276bbbe_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_596e22074276bbbe_c0 = some (salto_inc_596e22074276bbbe_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_596e22074276bbbe_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 120, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 122, Char.ofNat 97, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 105, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 305, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_596e22074276bbbe_p1 : BrLaw.Evidencia.escanearParte salto_inc_596e22074276bbbe_s0 salto_inc_596e22074276bbbe_c1 = some (salto_inc_596e22074276bbbe_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_596e22074276bbbe_fim : BrLaw.Evidencia.finalizarScan salto_inc_596e22074276bbbe_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_596e22074276bbbe : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_596e22074276bbbe_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_596e22074276bbbe_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_596e22074276bbbe_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_596e22074276bbbe_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_596e22074276bbbe_fim (by decide +kernel)

-- LO 4598/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: II seguido de IV
private def salto_inc_89ae7226e29072db_c0 : String := "II - Controle Interno: o conjunto de recursos, métodos, processos e procedimentos\nadotados pela administração pública municipal com a finalidade de verificar, analisar e relatar sobre\n"
private def salto_inc_89ae7226e29072db_c1 : String := "fatos ocorridos e atos praticados nos setores e órgãos públicos municipais, visando impedir erros,\nirregularidades, ilegalidades e ineficiência;\n\n"
private def salto_inc_89ae7226e29072db_c2 : String := "HI - Sistema de Controle Interno: conjunto de unidades técnicas orientadas para o\ndesempenho das atribuições de controle interno;\n\n"
private def salto_inc_89ae7226e29072db_c3 : String := "IV - Auditoria: minucioso exame total, parcial ou pontual dos atos administrativos e fatos"
def salto_inc_89ae7226e29072db_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-03-14;4598", sourceId := 68, snapshot := "txt/68.txt", sha256 := "bb1b0764fefdacf1ee4fcc1e28b90077baf284c2bf2dae2ab2da1251137a060c", trechoExato := "", inicio := 1901, fim := 2452, linhaInicio := 45, linhaFim := 53, ponteiroJson := "", trechoPartes := [salto_inc_89ae7226e29072db_c0, salto_inc_89ae7226e29072db_c1, salto_inc_89ae7226e29072db_c2, salto_inc_89ae7226e29072db_c3] }
private def salto_inc_89ae7226e29072db_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 184, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_89ae7226e29072db_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_89ae7226e29072db_c0 = some (salto_inc_89ae7226e29072db_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_89ae7226e29072db_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 330, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_89ae7226e29072db_p1 : BrLaw.Evidencia.escanearParte salto_inc_89ae7226e29072db_s0 salto_inc_89ae7226e29072db_c1 = some (salto_inc_89ae7226e29072db_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_89ae7226e29072db_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 461, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_89ae7226e29072db_p2 : BrLaw.Evidencia.escanearParte salto_inc_89ae7226e29072db_s1 salto_inc_89ae7226e29072db_c2 = some (salto_inc_89ae7226e29072db_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_89ae7226e29072db_f3 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 111, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 117, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 32, Char.ofNat 58, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 100, Char.ofNat 117, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_89ae7226e29072db_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_89ae7226e29072db_f3 :: salto_inc_89ae7226e29072db_s2.curFragsRev, charCount := 551, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_89ae7226e29072db_p3 : BrLaw.Evidencia.escanearParte salto_inc_89ae7226e29072db_s2 salto_inc_89ae7226e29072db_c3 = some (salto_inc_89ae7226e29072db_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_89ae7226e29072db_s2) (p := salto_inc_89ae7226e29072db_c3) (frag := salto_inc_89ae7226e29072db_f3) (n := 90) (by decide +kernel) rfl (by decide)
private theorem salto_inc_89ae7226e29072db_fim : BrLaw.Evidencia.finalizarScan salto_inc_89ae7226e29072db_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_89ae7226e29072db : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_89ae7226e29072db_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_89ae7226e29072db_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_89ae7226e29072db_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_89ae7226e29072db_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_89ae7226e29072db_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_89ae7226e29072db_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_89ae7226e29072db_fim (by decide +kernel)

end BrLaw.Achados.Foz
