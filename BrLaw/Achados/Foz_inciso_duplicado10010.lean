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

-- LO 4493/2016 | verificada_no_kernel | Inciso duplicado em Art. 25: II
def inc_dup_56167d62a36d0eee_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2016-12-21;4493", sourceId := 426, snapshot := "txt/426.txt", sha256 := "ab6d1f718901c83f26643f725aedbe89ab0039cc7b8266f1fa4985a6e697f0b7", trechoExato := "II - 1 (um) representante dos profissionais não docentes;\n\nII - 1 (um) representante dos pais de alunos;", inicio := 12147, fim := 12251, linhaInicio := 300, linhaFim := 302, ponteiroJson := "" }
theorem inc_dup_56167d62a36d0eee : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_56167d62a36d0eee_evidencia .inciso [200] := by decide +kernel

-- LO 3025/2005 | verificada_no_kernel | Inciso duplicado em Art. 20: II
def inc_dup_c53c52c54010125f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-01-18;3025", sourceId := 2032, snapshot := "txt/2032.txt", sha256 := "67babb07f082f947ac6a6e3ea4889e37451e0d88360b7fa35875b706bc7ec5d1", trechoExato := "II — Departamento de Apoio Governamental;\n\nII — Departamento de Convênios e Subvenções;", inicio := 14869, fim := 14956, linhaInicio := 396, linhaFim := 398, ponteiroJson := "" }
theorem inc_dup_c53c52c54010125f : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c53c52c54010125f_evidencia .inciso [200] := by decide +kernel

-- LO 4939/2020 | verificada_no_kernel | Inciso duplicado em Art. 1: II
private def inc_dup_e21445a5157ef872_c0 : String := "II - ampliar a capacidade de emplacamento de logradouros, em parceria com empresas\nprivadas, entidades sociais e pessoas físicas;\n\n"
private def inc_dup_e21445a5157ef872_c1 : String := "II — contemplar locais carentes de sinalização e acrescentar emplacamento com"
def inc_dup_e21445a5157ef872_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-12-14;4939", sourceId := 829, snapshot := "txt/829.txt", sha256 := "9af386a211d48d3df242fb970709b23378a832a3ff692eea1aa4adfe18371156", trechoExato := "", inicio := 737, fim := 945, linhaInicio := 22, linhaFim := 25, ponteiroJson := "", trechoPartes := [inc_dup_e21445a5157ef872_c0, inc_dup_e21445a5157ef872_c1] }
private def inc_dup_e21445a5157ef872_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 131, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e21445a5157ef872_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_e21445a5157ef872_c0 = some (inc_dup_e21445a5157ef872_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e21445a5157ef872_f1 : List Char := [Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 99, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_e21445a5157ef872_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_e21445a5157ef872_f1 :: inc_dup_e21445a5157ef872_s0.curFragsRev, charCount := 208, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e21445a5157ef872_p1 : BrLaw.Evidencia.escanearParte inc_dup_e21445a5157ef872_s0 inc_dup_e21445a5157ef872_c1 = some (inc_dup_e21445a5157ef872_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_e21445a5157ef872_s0) (p := inc_dup_e21445a5157ef872_c1) (frag := inc_dup_e21445a5157ef872_f1) (n := 77) (by decide +kernel) rfl (by decide)
private theorem inc_dup_e21445a5157ef872_fim : BrLaw.Evidencia.finalizarScan inc_dup_e21445a5157ef872_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_e21445a5157ef872 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e21445a5157ef872_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e21445a5157ef872_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e21445a5157ef872_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_e21445a5157ef872_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_e21445a5157ef872_fim (by decide +kernel)

-- LO 4833/2019 | verificada_no_kernel | Inciso duplicado em Art. 5: II
def inc_dup_fa3dcfce11cab34e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-12-20;4833", sourceId := 505, snapshot := "txt/505.txt", sha256 := "51ce226a4bd6fb448e69b17c0fa306e100bc6d22d4d9edf93e86920605a20bef", trechoExato := "II - cópia de documento de identificação válido dos proprietários, com foto;\nII - comprovante de endereço atualizado:", inicio := 6655, fim := 6772, linhaInicio := 167, linhaFim := 168, ponteiroJson := "" }
theorem inc_dup_fa3dcfce11cab34e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_fa3dcfce11cab34e_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Foz
