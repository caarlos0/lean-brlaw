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

-- LO 3444/2025 | verificada_no_kernel | Inciso duplicado em Art. 17, § 2º: III, IV
private def inc_dup_1f90ffad8904fa48_c0 : String := "III- assessorar o Secretário na definição dos planos, programas e projetos setoriais da\nSecretaria;\nIV – dirigir, orientar e supervisionar a execução das atividades de competência do\n"
private def inc_dup_1f90ffad8904fa48_c1 : String := "respectivo Departamento;\nIII – opinar sobre os assuntos que dependam de decisão superior e propor as\nnecessárias providências;\n"
private def inc_dup_1f90ffad8904fa48_c2 : String := "IV - propor ao superior imediato a programação de trabalho da respectiva unidade;"
def inc_dup_1f90ffad8904fa48_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-01-16;3444", sourceId := 698, snapshot := "txt/698.txt", sha256 := "d76d941de8938c8c5620f8ca2a92d32a85f3e946b3f2dc4e2362c89896563796", trechoExato := "", inicio := 40472, fim := 40863, linhaInicio := 670, linhaFim := 676, ponteiroJson := "", trechoPartes := [inc_dup_1f90ffad8904fa48_c0, inc_dup_1f90ffad8904fa48_c1, inc_dup_1f90ffad8904fa48_c2] }
private def inc_dup_1f90ffad8904fa48_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 3, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_1f90ffad8904fa48_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_1f90ffad8904fa48_c0 = some (inc_dup_1f90ffad8904fa48_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_1f90ffad8904fa48_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 310, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_1f90ffad8904fa48_p1 : BrLaw.Evidencia.escanearParte inc_dup_1f90ffad8904fa48_s0 inc_dup_1f90ffad8904fa48_c1 = some (inc_dup_1f90ffad8904fa48_s1, [(.texto, false), (.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_1f90ffad8904fa48_f2 : List Char := [Char.ofNat 59, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 104, Char.ofNat 108, Char.ofNat 97, Char.ofNat 98, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def inc_dup_1f90ffad8904fa48_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_1f90ffad8904fa48_f2 :: inc_dup_1f90ffad8904fa48_s1.curFragsRev, charCount := 391, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_1f90ffad8904fa48_p2 : BrLaw.Evidencia.escanearParte inc_dup_1f90ffad8904fa48_s1 inc_dup_1f90ffad8904fa48_c2 = some (inc_dup_1f90ffad8904fa48_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_1f90ffad8904fa48_s1) (p := inc_dup_1f90ffad8904fa48_c2) (frag := inc_dup_1f90ffad8904fa48_f2) (n := 81) (by decide +kernel) rfl (by decide)
private theorem inc_dup_1f90ffad8904fa48_fim : BrLaw.Evidencia.finalizarScan inc_dup_1f90ffad8904fa48_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_1f90ffad8904fa48 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1f90ffad8904fa48_evidencia .inciso [300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1f90ffad8904fa48_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1f90ffad8904fa48_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1f90ffad8904fa48_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_1f90ffad8904fa48_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_1f90ffad8904fa48_fim (by decide +kernel)

-- LO 3651/2026 | verificada_no_kernel | Inciso duplicado em Art. 50: II
def inc_dup_dc6785052baa373a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-07-01;3651", sourceId := 932, snapshot := "txt/932.txt", sha256 := "2c8c1834f5b76fb4a7391f3cd422c4eb764c0e2ceff026c05b3cd72638038ec2", trechoExato := "II- o monitoramento e a avaliação da execução/concessão dos benefícios\n          eventuais.\n               II - o acompanhamento, avaliação e fiscalização do financiamento.", inicio := 27740, fim := 27912, linhaInicio := 429, linhaFim := 431, ponteiroJson := "" }
theorem inc_dup_dc6785052baa373a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_dc6785052baa373a_evidencia .inciso [200] := by decide +kernel

-- LO 3469/2025 | nao_verificada | Inciso duplicado em Art. 2: I, II
def inc_dup_ee3bcb22c6bf30fc_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-04-08;3469", sourceId := 728, snapshot := "txt/728.txt", sha256 := "2f66e80826a8e9b00d2e6562a481f3a6513406d686ddf26828fce6d5da2ce353", trechoExato := "I - Subsidiar, em forma de reembolso, a aquisição de cama de aviário", inicio := 2690, fim := 2758, linhaInicio := 46, linhaFim := 46, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-04-08;3469", sourceId := 728, snapshot := "txt/728.txt", sha256 := "2f66e80826a8e9b00d2e6562a481f3a6513406d686ddf26828fce6d5da2ce353", trechoExato := "I - O gerenciamento do Programa será efetuado pela Secretaria Municipal", inicio := 3822, fim := 3893, linhaInicio := 66, linhaFim := 66, ponteiroJson := "" }]
theorem inc_dup_ee3bcb22c6bf30fc : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_ee3bcb22c6bf30fc_evidencias (BrLaw.todosDuplicados [100, 200, 100, 200] [100, 200] = true) := by decide +kernel

end BrLaw.Achados.Ero
