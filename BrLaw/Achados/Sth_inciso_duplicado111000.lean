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

-- LO 2870/2021 | verificada_no_kernel | Inciso duplicado em Art. 5: VII
private def inc_dup_be94863ca1536289_c0 : String := "VII- a demonstração da previsão dos recursos vinculado ao Fundo\nde Manutenção e Desenvolvimento da Educação Básica e de Valorização dos Profissionais\n"
private def inc_dup_be94863ca1536289_c1 : String := "da Educação - FUNDEB, de conformidade com a Emenda Constitucional nº. 53/2006;\n\nVII- a demonstração da previsão de aplicação de recursos na"
def inc_dup_be94863ca1536289_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2021-06-29;2870", sourceId := 2102, snapshot := "txt/2102.txt", sha256 := "78d6028689f7fff6f91f8e637ae8ef692bf3c1764bc4d9baad138b93a192749b", trechoExato := "", inicio := 5136, fim := 5425, linhaInicio := 156, linhaFim := 160, ponteiroJson := "", trechoPartes := [inc_dup_be94863ca1536289_c0, inc_dup_be94863ca1536289_c1] }
private def inc_dup_be94863ca1536289_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 150, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_be94863ca1536289_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_be94863ca1536289_c0 = some (inc_dup_be94863ca1536289_s0, [(.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_be94863ca1536289_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 289, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_be94863ca1536289_p1 : BrLaw.Evidencia.escanearParte inc_dup_be94863ca1536289_s0 inc_dup_be94863ca1536289_c1 = some (inc_dup_be94863ca1536289_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_be94863ca1536289_fim : BrLaw.Evidencia.finalizarScan inc_dup_be94863ca1536289_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_be94863ca1536289 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_be94863ca1536289_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_be94863ca1536289_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_be94863ca1536289_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_be94863ca1536289_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_be94863ca1536289_fim (by decide +kernel)

end BrLaw.Achados.Sth
