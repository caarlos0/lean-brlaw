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

-- LO 4570/2017 | nao_verificada | Inciso duplicado em Art. 4: I
def inc_dup_636ad525a146e395_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-12-19;4570", sourceId := 282, snapshot := "txt/282.txt", sha256 := "39860027b11db9e57cee8f867a13281d6275aa7525853e1fba003d094b9507a6", trechoExato := "I - Programa Temático: aquele que expressa á agenda de governo por meio de políticas", inicio := 2873, fim := 2957, linhaInicio := 59, linhaFim := 59, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-12-19;4570", sourceId := 282, snapshot := "txt/282.txt", sha256 := "39860027b11db9e57cee8f867a13281d6275aa7525853e1fba003d094b9507a6", trechoExato := "I - Indicador: é o instrumento que permite identificar e aferir, periodicamente,   aspectos", inicio := 3387, fim := 3478, linhaInicio := 68, linhaFim := 68, ponteiroJson := "" }]
theorem inc_dup_636ad525a146e395 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_636ad525a146e395_evidencias (BrLaw.todosDuplicados [100, 100, 400, 500, 600] [100] = true) := by decide +kernel

-- LO 4600/2018 | verificada_no_kernel | Inciso duplicado em Art. 2: II
private def inc_dup_a5d084698f169e21_c0 : String := "II - definir os parâmetros de composição, organização e funcionamento da Conferência\nMunicipal de Segurança Alimentar e Nutricional;\n\n"
private def inc_dup_a5d084698f169e21_c1 : String := "II - propor ao Poder Executivo as diretrizes e as prioridades do Plano Municipal de"
def inc_dup_a5d084698f169e21_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-03-15;4600", sourceId := 199, snapshot := "txt/199.txt", sha256 := "ca6c61e530f13628accb3738c4c76cfb14094ecc422c5fa7ee11be4d9a3d6254", trechoExato := "", inicio := 1059, fim := 1276, linhaInicio := 29, linhaFim := 32, ponteiroJson := "", trechoPartes := [inc_dup_a5d084698f169e21_c0, inc_dup_a5d084698f169e21_c1] }
private def inc_dup_a5d084698f169e21_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 134, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a5d084698f169e21_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_a5d084698f169e21_c0 = some (inc_dup_a5d084698f169e21_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_a5d084698f169e21_f1 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_a5d084698f169e21_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_a5d084698f169e21_f1 :: inc_dup_a5d084698f169e21_s0.curFragsRev, charCount := 217, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_a5d084698f169e21_p1 : BrLaw.Evidencia.escanearParte inc_dup_a5d084698f169e21_s0 inc_dup_a5d084698f169e21_c1 = some (inc_dup_a5d084698f169e21_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_a5d084698f169e21_s0) (p := inc_dup_a5d084698f169e21_c1) (frag := inc_dup_a5d084698f169e21_f1) (n := 83) (by decide +kernel) rfl (by decide)
private theorem inc_dup_a5d084698f169e21_fim : BrLaw.Evidencia.finalizarScan inc_dup_a5d084698f169e21_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_a5d084698f169e21 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a5d084698f169e21_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a5d084698f169e21_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_a5d084698f169e21_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_a5d084698f169e21_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_a5d084698f169e21_fim (by decide +kernel)

-- LO 4953/2020 | verificada_no_kernel | Inciso duplicado em Art. 55: I, II
private def inc_dup_f91579767fe1b2d1_c0 : String := "I- notificação preliminar;\nII - auto de infração ambiental.\n\n$ 1º O auto de infração ambiental será lavrado para aplicação de multa em conjunto ou\nnão com as seguintes penalidades:\n"
private def inc_dup_f91579767fe1b2d1_c1 : String := "\nI - apreensão de bens, objetos e coisas;\n\nII - embargo de obra;"
def inc_dup_f91579767fe1b2d1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-12-18;4953", sourceId := 819, snapshot := "txt/819.txt", sha256 := "9b42be8626fae75b9b1706b948dca2583b0d8244884ca9a6888d563b9cc1d779", trechoExato := "", inicio := 33238, fim := 33483, linhaInicio := 799, linhaFim := 807, ponteiroJson := "", trechoPartes := [inc_dup_f91579767fe1b2d1_c0, inc_dup_f91579767fe1b2d1_c1] }
private def inc_dup_f91579767fe1b2d1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f91579767fe1b2d1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f91579767fe1b2d1_c0 = some (inc_dup_f91579767fe1b2d1_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f91579767fe1b2d1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 114, Char.ofNat 97, Char.ofNat 98, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 245, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f91579767fe1b2d1_p1 : BrLaw.Evidencia.escanearParte inc_dup_f91579767fe1b2d1_s0 inc_dup_f91579767fe1b2d1_c1 = some (inc_dup_f91579767fe1b2d1_s1, [(.texto, false), (.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_f91579767fe1b2d1_fim : BrLaw.Evidencia.finalizarScan inc_dup_f91579767fe1b2d1_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_f91579767fe1b2d1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f91579767fe1b2d1_evidencia .inciso [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f91579767fe1b2d1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f91579767fe1b2d1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f91579767fe1b2d1_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f91579767fe1b2d1_fim (by decide +kernel)

end BrLaw.Achados.Foz
