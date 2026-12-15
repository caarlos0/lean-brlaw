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

-- DEC 24725/2016 | verificada_no_kernel | Inciso duplicado em Art. 3: XVIII
private def inc_dup_37ef814409e4e589_c0 : String := "XVIII – (Revogado) Revogado pelo Art. 1º. - Decreto Executivo nº 26.090, de 18 de dezembro de 2017.\n"
private def inc_dup_37ef814409e4e589_c1 : String := "XVIII – Associação de Pais, Mestres e Funcionários das Escolas Municipais - APMF`s - 01 representante. Alteração feita pelo Art. 1º. - Decreto Executivo nº 30.347, de 09 de junho de 2"
private def inc_dup_37ef814409e4e589_c2 : String := "022."
def inc_dup_37ef814409e4e589_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:decreto:2016-07-19;24725", sourceId := 2458, snapshot := "txt/2458.txt", sha256 := "fbe8f6319f2ffcbac43c6dce7790b0cf79641aa64f8a8761aec682b94ce70699", trechoExato := "", inicio := 4633, fim := 4920, linhaInicio := 36, linhaFim := 37, ponteiroJson := "", trechoPartes := [inc_dup_37ef814409e4e589_c0, inc_dup_37ef814409e4e589_c1, inc_dup_37ef814409e4e589_c2] }
private def inc_dup_37ef814409e4e589_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 100, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_37ef814409e4e589_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_37ef814409e4e589_c0 = some (inc_dup_37ef814409e4e589_s0, [(.cabecalho .inciso 1800 true, true)]) := by decide +kernel
private def inc_dup_37ef814409e4e589_f1 : List Char := [Char.ofNat 50, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 104, Char.ofNat 110, Char.ofNat 117, Char.ofNat 106, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 57, Char.ofNat 48, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 55, Char.ofNat 52, Char.ofNat 51, Char.ofNat 46, Char.ofNat 48, Char.ofNat 51, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 46, Char.ofNat 186, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 108, Char.ofNat 65, Char.ofNat 32, Char.ofNat 46, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 49, Char.ofNat 48, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 115, Char.ofNat 96, Char.ofNat 70, Char.ofNat 77, Char.ofNat 80, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 117, Char.ofNat 70, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 77, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86, Char.ofNat 88]
private def inc_dup_37ef814409e4e589_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_37ef814409e4e589_f1 :: inc_dup_37ef814409e4e589_s0.curFragsRev, charCount := 283, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_37ef814409e4e589_p1 : BrLaw.Evidencia.escanearParte inc_dup_37ef814409e4e589_s0 inc_dup_37ef814409e4e589_c1 = some (inc_dup_37ef814409e4e589_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_37ef814409e4e589_s0) (p := inc_dup_37ef814409e4e589_c1) (frag := inc_dup_37ef814409e4e589_f1) (n := 183) (by decide +kernel) rfl (by decide)
private def inc_dup_37ef814409e4e589_f2 : List Char := [Char.ofNat 46, Char.ofNat 50, Char.ofNat 50, Char.ofNat 48]
private def inc_dup_37ef814409e4e589_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_37ef814409e4e589_f2 :: inc_dup_37ef814409e4e589_s1.curFragsRev, charCount := 287, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_37ef814409e4e589_p2 : BrLaw.Evidencia.escanearParte inc_dup_37ef814409e4e589_s1 inc_dup_37ef814409e4e589_c2 = some (inc_dup_37ef814409e4e589_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_37ef814409e4e589_s1) (p := inc_dup_37ef814409e4e589_c2) (frag := inc_dup_37ef814409e4e589_f2) (n := 4) (by decide +kernel) rfl (by decide)
private theorem inc_dup_37ef814409e4e589_fim : BrLaw.Evidencia.finalizarScan inc_dup_37ef814409e4e589_s2 = some (.cabecalho .inciso 1800 false, false) := by decide +kernel
theorem inc_dup_37ef814409e4e589 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_37ef814409e4e589_evidencia .inciso [1800] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_37ef814409e4e589_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_37ef814409e4e589_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_37ef814409e4e589_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_37ef814409e4e589_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_37ef814409e4e589_fim (by decide +kernel)

-- LO 4041/2012 | verificada_no_kernel | Inciso duplicado em Art. 20: VII
def inc_dup_f6ffdc226b069bda_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2012-11-12;4041", sourceId := 2273, snapshot := "txt/2273.txt", sha256 := "d070e52ba568bbc947bc634ea4ca9cafaea7915422ad1029eb7f3a8e19e093b4", trechoExato := "VII - Empresa Brasileira de Infraestrutura Aeronáutica —- INFRAERO;\n\nVII - Fundação Cultural de Foz do Iguaçu;", inicio := 17144, fim := 17254, linhaInicio := 482, linhaFim := 484, ponteiroJson := "" }
theorem inc_dup_f6ffdc226b069bda : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f6ffdc226b069bda_evidencia .inciso [700] := by decide +kernel

end BrLaw.Achados.Foz
