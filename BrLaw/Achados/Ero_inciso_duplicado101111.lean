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

-- LO 3469/2025 | nao_verificada | Inciso duplicado em Art. 2: I, II
def inc_dup_5c76bc9c3cb898aa_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-04-08;3469", sourceId := 728, snapshot := "txt/728.txt", sha256 := "b56b3838b7a88b556f42563caccf8032bf096db46206dfe9fda0dbe9b2e17931", trechoExato := "I - Subsidiar, em forma de reembolso, a aquisição de cama de aviário ", inicio := 2250, fim := 2319, linhaInicio := 40, linhaFim := 40, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-04-08;3469", sourceId := 728, snapshot := "txt/728.txt", sha256 := "b56b3838b7a88b556f42563caccf8032bf096db46206dfe9fda0dbe9b2e17931", trechoExato := "I - O gerenciamento do Programa será efetuado pela Secretaria Municipal ", inicio := 3163, fim := 3235, linhaInicio := 57, linhaFim := 57, ponteiroJson := "" }]
theorem inc_dup_5c76bc9c3cb898aa : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_5c76bc9c3cb898aa_evidencias (BrLaw.todosDuplicados [100, 200, 100, 200] [100, 200] = true) := by decide +kernel

-- LO 3444/2025 | verificada_no_kernel | Inciso duplicado em Art. 17, § 2º: III, IV
private def inc_dup_d3f0cf27488af126_c0 : String := "III- assessorar o Secretário na definição dos planos, programas e projetos setoriais da \nSecretaria; \n"
private def inc_dup_d3f0cf27488af126_c1 : String := "IV – dirigir, orientar e supervisionar a execução das atividades de competência do \nrespectivo Departamento; \n"
private def inc_dup_d3f0cf27488af126_c2 : String := "III – opinar sobre os assuntos que dependam de decisão superior e propor as \nnecessárias providências; \n"
private def inc_dup_d3f0cf27488af126_c3 : String := "IV - propor ao superior imediato a programação de trabalho da respectiva unidade; "
def inc_dup_d3f0cf27488af126_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-01-16;3444", sourceId := 698, snapshot := "txt/698.txt", sha256 := "8209db7de0050e27b97e877b26b3640ff860c142c459b5080c0194630fcd9363", trechoExato := "", inicio := 39084, fim := 39482, linhaInicio := 732, linhaFim := 738, ponteiroJson := "", trechoPartes := [inc_dup_d3f0cf27488af126_c0, inc_dup_d3f0cf27488af126_c1, inc_dup_d3f0cf27488af126_c2, inc_dup_d3f0cf27488af126_c3] }
private def inc_dup_d3f0cf27488af126_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 102, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d3f0cf27488af126_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_d3f0cf27488af126_c0 = some (inc_dup_d3f0cf27488af126_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_d3f0cf27488af126_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 212, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d3f0cf27488af126_p1 : BrLaw.Evidencia.escanearParte inc_dup_d3f0cf27488af126_s0 inc_dup_d3f0cf27488af126_c1 = some (inc_dup_d3f0cf27488af126_s1, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_d3f0cf27488af126_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 316, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d3f0cf27488af126_p2 : BrLaw.Evidencia.escanearParte inc_dup_d3f0cf27488af126_s1 inc_dup_d3f0cf27488af126_c2 = some (inc_dup_d3f0cf27488af126_s2, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_d3f0cf27488af126_f3 : List Char := [Char.ofNat 32, Char.ofNat 59, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 104, Char.ofNat 108, Char.ofNat 97, Char.ofNat 98, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def inc_dup_d3f0cf27488af126_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_d3f0cf27488af126_f3 :: inc_dup_d3f0cf27488af126_s2.curFragsRev, charCount := 398, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_d3f0cf27488af126_p3 : BrLaw.Evidencia.escanearParte inc_dup_d3f0cf27488af126_s2 inc_dup_d3f0cf27488af126_c3 = some (inc_dup_d3f0cf27488af126_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_d3f0cf27488af126_s2) (p := inc_dup_d3f0cf27488af126_c3) (frag := inc_dup_d3f0cf27488af126_f3) (n := 82) (by decide +kernel) rfl (by decide)
private theorem inc_dup_d3f0cf27488af126_fim : BrLaw.Evidencia.finalizarScan inc_dup_d3f0cf27488af126_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_d3f0cf27488af126 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_d3f0cf27488af126_evidencia .inciso [300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d3f0cf27488af126_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d3f0cf27488af126_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d3f0cf27488af126_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_d3f0cf27488af126_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_d3f0cf27488af126_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_d3f0cf27488af126_fim (by decide +kernel)

end BrLaw.Achados.Ero
