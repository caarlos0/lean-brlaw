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

-- LO 3295/2025 | verificada_no_kernel | Inciso duplicado em Art. 29: VI
private def inc_dup_621240acdc636ce0_c0 : String := "VI- instalação de sinais sonoros para a travessia de Pessoas com\nDeficiência;\n\nVII - utilização de vagas especiais de estacionamento;\n\n"
private def inc_dup_621240acdc636ce0_c1 : String := "VI - implantação de Sinalização do mobiliário urbano ou quaisquer"
def inc_dup_621240acdc636ce0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-04-17;3295", sourceId := 50, snapshot := "txt/50.txt", sha256 := "ad5f961d17ee40b2c47bbb4020018667b7ae52c8c53a5306ce1c77dd88a25e40", trechoExato := "", inicio := 25363, fim := 25563, linhaInicio := 772, linhaFim := 777, ponteiroJson := "", trechoPartes := [inc_dup_621240acdc636ce0_c0, inc_dup_621240acdc636ce0_c1] }
private def inc_dup_621240acdc636ce0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 135, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_621240acdc636ce0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_621240acdc636ce0_c0 = some (inc_dup_621240acdc636ce0_s0, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false), (.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_621240acdc636ce0_f1 : List Char := [Char.ofNat 114, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 117, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 111, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 83, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_621240acdc636ce0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_621240acdc636ce0_f1 :: inc_dup_621240acdc636ce0_s0.curFragsRev, charCount := 200, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_621240acdc636ce0_p1 : BrLaw.Evidencia.escanearParte inc_dup_621240acdc636ce0_s0 inc_dup_621240acdc636ce0_c1 = some (inc_dup_621240acdc636ce0_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_621240acdc636ce0_s0) (p := inc_dup_621240acdc636ce0_c1) (frag := inc_dup_621240acdc636ce0_f1) (n := 65) (by decide +kernel) rfl (by decide)
private theorem inc_dup_621240acdc636ce0_fim : BrLaw.Evidencia.finalizarScan inc_dup_621240acdc636ce0_s1 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_621240acdc636ce0 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_621240acdc636ce0_evidencia .inciso [600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_621240acdc636ce0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_621240acdc636ce0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_621240acdc636ce0_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_621240acdc636ce0_fim (by decide +kernel)

end BrLaw.Achados.Sth
