import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2233/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: I seguido de IV
private def salto_inc_607814c58b71f8c2_c0 : String := "I — na concessão de alvarás de localização de usos e atividades urbanas;\n\nHI — na execução de planos, programas, projetos, obras e serviços referentes a\n"
private def salto_inc_607814c58b71f8c2_c1 : String := "edificações de qualquer natureza;\n\nIV — na urbanização de áreas;"
def salto_inc_607814c58b71f8c2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-09-16;2233", sourceId := 895, snapshot := "txt/895.txt", sha256 := "bb5f73257348eee83871838b4beb23ed374adc24ef87c3aef4b32fff66350d81", trechoExato := "", inicio := 2090, fim := 2307, linhaInicio := 57, linhaFim := 62, ponteiroJson := "", trechoPartes := [salto_inc_607814c58b71f8c2_c0, salto_inc_607814c58b71f8c2_c1] }
private def salto_inc_607814c58b71f8c2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 153, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_607814c58b71f8c2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_607814c58b71f8c2_c0 = some (salto_inc_607814c58b71f8c2_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_607814c58b71f8c2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 117, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 217, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_607814c58b71f8c2_p1 : BrLaw.Evidencia.escanearParte salto_inc_607814c58b71f8c2_s0 salto_inc_607814c58b71f8c2_c1 = some (salto_inc_607814c58b71f8c2_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_607814c58b71f8c2_fim : BrLaw.Evidencia.finalizarScan salto_inc_607814c58b71f8c2_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_607814c58b71f8c2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_607814c58b71f8c2_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_607814c58b71f8c2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_607814c58b71f8c2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_607814c58b71f8c2_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_607814c58b71f8c2_fim (by decide +kernel)

-- LO 2257/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_ba7cc886b253e2b4_c0 : String := "I - universalidade do direito de se deslocar e de usufruir da cidade;\n\nHI - acessibilidade à pessoa com deficiência ou com mobilidade\nreduzida;\n\n"
private def salto_inc_ba7cc886b253e2b4_c1 : String := "IV - desenvolvimento sustentável da cidade, nas dimensões"
def salto_inc_ba7cc886b253e2b4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-04-25;2257", sourceId := 1184, snapshot := "txt/1184.txt", sha256 := "03ea22cd6ffd1fb6fc5f3f48f75885e3801430d275449ce52e65d6a1fbb92410", trechoExato := "", inicio := 1314, fim := 1516, linhaInicio := 34, linhaFim := 39, ponteiroJson := "", trechoPartes := [salto_inc_ba7cc886b253e2b4_c0, salto_inc_ba7cc886b253e2b4_c1] }
private def salto_inc_ba7cc886b253e2b4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 145, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ba7cc886b253e2b4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_ba7cc886b253e2b4_c0 = some (salto_inc_ba7cc886b253e2b4_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ba7cc886b253e2b4_f1 : List Char := [Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 225, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 118, Char.ofNat 108, Char.ofNat 111, Char.ofNat 118, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_ba7cc886b253e2b4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_ba7cc886b253e2b4_f1 :: salto_inc_ba7cc886b253e2b4_s0.curFragsRev, charCount := 202, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ba7cc886b253e2b4_p1 : BrLaw.Evidencia.escanearParte salto_inc_ba7cc886b253e2b4_s0 salto_inc_ba7cc886b253e2b4_c1 = some (salto_inc_ba7cc886b253e2b4_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_ba7cc886b253e2b4_s0) (p := salto_inc_ba7cc886b253e2b4_c1) (frag := salto_inc_ba7cc886b253e2b4_f1) (n := 57) (by decide +kernel) rfl (by decide)
private theorem salto_inc_ba7cc886b253e2b4_fim : BrLaw.Evidencia.finalizarScan salto_inc_ba7cc886b253e2b4_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_ba7cc886b253e2b4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ba7cc886b253e2b4_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ba7cc886b253e2b4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ba7cc886b253e2b4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_ba7cc886b253e2b4_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_ba7cc886b253e2b4_fim (by decide +kernel)

end BrLaw.Achados.Tol
