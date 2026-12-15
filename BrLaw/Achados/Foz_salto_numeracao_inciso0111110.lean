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

-- LO 4609/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 23: II seguido de IV
def salto_inc_21ea17ed6a1949ba_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-04-20;4609", sourceId := 80, snapshot := "txt/80.txt", sha256 := "e730450974667f6623b90547b78b36c5957cac6392b875f865a79bdb824eb6d3", trechoExato := "II - estudo preliminar das desconformidades e da situação jurídica, urbanística e ambiental;\nIV - projeto urbanístico;", inicio := 16760, fim := 16878, linhaInicio := 358, linhaFim := 359, ponteiroJson := "" }
theorem salto_inc_21ea17ed6a1949ba : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_21ea17ed6a1949ba_evidencia .inciso 200 400 := by decide +kernel

-- LO 4492/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_b49f1010416d07d9_c0 : String := "II - estimular a participação das mulheres nos organismos públicos e em outros espaços de\nparticipação e controle social;\n\n"
private def salto_inc_b49f1010416d07d9_c1 : String := "IV - impulsionar a transversalidade das políticas públicas municipais, de forma a"
def salto_inc_b49f1010416d07d9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2016-12-21;4492", sourceId := 425, snapshot := "txt/425.txt", sha256 := "cbc6ae796dcc5863d9c56031f55c1cdc051f249cd715d69d580fa7a297d28ae5", trechoExato := "", inicio := 912, fim := 1116, linhaInicio := 26, linhaFim := 29, ponteiroJson := "", trechoPartes := [salto_inc_b49f1010416d07d9_c0, salto_inc_b49f1010416d07d9_c1] }
private def salto_inc_b49f1010416d07d9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 123, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b49f1010416d07d9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_b49f1010416d07d9_c0 = some (salto_inc_b49f1010416d07d9_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_b49f1010416d07d9_f1 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 237, Char.ofNat 108, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 115, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 115, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 115, Char.ofNat 108, Char.ofNat 117, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_b49f1010416d07d9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_b49f1010416d07d9_f1 :: salto_inc_b49f1010416d07d9_s0.curFragsRev, charCount := 204, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_b49f1010416d07d9_p1 : BrLaw.Evidencia.escanearParte salto_inc_b49f1010416d07d9_s0 salto_inc_b49f1010416d07d9_c1 = some (salto_inc_b49f1010416d07d9_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_b49f1010416d07d9_s0) (p := salto_inc_b49f1010416d07d9_c1) (frag := salto_inc_b49f1010416d07d9_f1) (n := 81) (by decide +kernel) rfl (by decide)
private theorem salto_inc_b49f1010416d07d9_fim : BrLaw.Evidencia.finalizarScan salto_inc_b49f1010416d07d9_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_b49f1010416d07d9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_b49f1010416d07d9_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b49f1010416d07d9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_b49f1010416d07d9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_b49f1010416d07d9_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_b49f1010416d07d9_fim (by decide +kernel)

end BrLaw.Achados.Foz
