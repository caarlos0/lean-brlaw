import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3519/2025 | nao_verificada | Artigo duplicado: Art. 7
def dup_bd9c867897b3469f_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-08-20;3519", sourceId := 779, snapshot := "txt/779.txt", sha256 := "6976ee7acd39ce4f98f9593c94af711d070d0b991eacc11a42de7e292bbfb7d6", trechoExato := "Art. 7o O presente programa poderá atender, excepcionalmente, alunos que", inicio := 3290, fim := 3362, linhaInicio := 53, linhaFim := 53, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-08-20;3519", sourceId := 779, snapshot := "txt/779.txt", sha256 := "6976ee7acd39ce4f98f9593c94af711d070d0b991eacc11a42de7e292bbfb7d6", trechoExato := "Art. 7o Fica o Poder Executivo Municipal, autorizado a incluir o Programa Criado", inicio := 3952, fim := 4032, linhaInicio := 64, linhaFim := 64, ponteiroJson := "" }]
theorem dup_bd9c867897b3469f : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_bd9c867897b3469f_evidencias (BrLaw.todosDuplicados [200, 300, 400, 500, 600, 700, 700, 800, 900, 1000] [700] = true) := by decide +kernel

-- LO 3550/2025 | verificada_no_kernel | Artigo duplicado: Art. 46
private def dup_ded343cb4994e8dc_c0 : String := "Art. 46 - O provimento dos cargos da Carreira do Magistério Público Municipal\ndar-se-á com os titulares de cargos efetivos de profissionais do magistério, atendida a\n"
private def dup_ded343cb4994e8dc_c1 : String := "exigência mínima de habilitação prevista nesta Lei.\n                                 SEÇÃO II\n                          DAS DISPOSIÇÕES FINAIS\n"
private def dup_ded343cb4994e8dc_c2 : String := "      Art. 46 - As normas previstas neste Plano de Cargos, Carreira e Remuneração do"
def dup_ded343cb4994e8dc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-10-21;3550", sourceId := 810, snapshot := "txt/810.txt", sha256 := "07336f9be189862e3cf67beda6f78c933e1f7d4397e30174a9bb430645f49ffa", trechoExato := "", inicio := 40587, fim := 40980, linhaInicio := 680, linhaFim := 685, ponteiroJson := "", trechoPartes := [dup_ded343cb4994e8dc_c0, dup_ded343cb4994e8dc_c1, dup_ded343cb4994e8dc_c2] }
private def dup_ded343cb4994e8dc_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 166, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem dup_ded343cb4994e8dc_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_ded343cb4994e8dc_c0 = some (dup_ded343cb4994e8dc_s0, [(.cabecalho .artigo 4600 false, false), (.texto, false)]) := by decide +kernel
private def dup_ded343cb4994e8dc_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 309, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem dup_ded343cb4994e8dc_p1 : BrLaw.Evidencia.escanearParte dup_ded343cb4994e8dc_s0 dup_ded343cb4994e8dc_c1 = some (dup_ded343cb4994e8dc_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_ded343cb4994e8dc_f2 : List Char := [Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 97, Char.ofNat 67, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 103, Char.ofNat 114, Char.ofNat 97, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 54, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def dup_ded343cb4994e8dc_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_ded343cb4994e8dc_f2 :: dup_ded343cb4994e8dc_s1.curFragsRev, charCount := 393, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem dup_ded343cb4994e8dc_p2 : BrLaw.Evidencia.escanearParte dup_ded343cb4994e8dc_s1 dup_ded343cb4994e8dc_c2 = some (dup_ded343cb4994e8dc_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_ded343cb4994e8dc_s1) (p := dup_ded343cb4994e8dc_c2) (frag := dup_ded343cb4994e8dc_f2) (n := 84) (by decide +kernel) rfl (by decide)
private theorem dup_ded343cb4994e8dc_fim : BrLaw.Evidencia.finalizarScan dup_ded343cb4994e8dc_s2 = some (.cabecalho .artigo 4600 false, false) := by decide +kernel
theorem dup_ded343cb4994e8dc : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_ded343cb4994e8dc_evidencia .artigo [4600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_ded343cb4994e8dc_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_ded343cb4994e8dc_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_ded343cb4994e8dc_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_ded343cb4994e8dc_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_ded343cb4994e8dc_fim (by decide +kernel)

end BrLaw.Achados.Ero
