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

-- LO 2594/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
def salto_inc_53cf25cead87f6aa_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-05-22;2594", sourceId := 2453, snapshot := "txt/2453.txt", sha256 := "89e944dec68a45916cba5149c8405b4550ca7a45079cf1c24049ed0a9e649d0c", trechoExato := "II - os veículos das Polícias Civile Militar;\n\nIV - outros veículos no desempenho de serviços de utilidade pública,", inicio := 1469, fim := 1584, linhaInicio := 43, linhaFim := 45, ponteiroJson := "" }
theorem salto_inc_53cf25cead87f6aa : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_53cf25cead87f6aa_evidencia .inciso 200 400 := by decide +kernel

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 84: I seguido de IV
private def salto_inc_83b7e01f19f89a73_c0 : String := "I — a modificação de índices e características de parcelamento, uso e\nocupação do solo e subsolo, bem como alterações das normas edilícias, considerado o\n"
private def salto_inc_83b7e01f19f89a73_c1 : String := "impacto ambiental delas decorrente ou o impacto de vizinhança;\n\nN — a regularização de construções, reformas ou ampliações executadas em\ndesacordo com a legislação vigente;\n\n"
private def salto_inc_83b7e01f19f89a73_c2 : String := "NI — a ampliação dos espaços públicos e implantação de equipamentos\nurbanos e comunitários;\n\nIV — a garantia da proteção de áreas de matas, reservas particulares, através"
def salto_inc_83b7e01f19f89a73_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 66360, fim := 66858, linhaInicio := 1697, linhaFim := 1707, ponteiroJson := "", trechoPartes := [salto_inc_83b7e01f19f89a73_c0, salto_inc_83b7e01f19f89a73_c1, salto_inc_83b7e01f19f89a73_c2] }
private def salto_inc_83b7e01f19f89a73_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_83b7e01f19f89a73_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_83b7e01f19f89a73_c0 = some (salto_inc_83b7e01f19f89a73_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_83b7e01f19f89a73_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 328, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_83b7e01f19f89a73_p1 : BrLaw.Evidencia.escanearParte salto_inc_83b7e01f19f89a73_s0 salto_inc_83b7e01f19f89a73_c1 = some (salto_inc_83b7e01f19f89a73_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_83b7e01f19f89a73_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 233, Char.ofNat 118, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 103, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 498, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_83b7e01f19f89a73_p2 : BrLaw.Evidencia.escanearParte salto_inc_83b7e01f19f89a73_s1 salto_inc_83b7e01f19f89a73_c2 = some (salto_inc_83b7e01f19f89a73_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_83b7e01f19f89a73_fim : BrLaw.Evidencia.finalizarScan salto_inc_83b7e01f19f89a73_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_83b7e01f19f89a73 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_83b7e01f19f89a73_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_83b7e01f19f89a73_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_83b7e01f19f89a73_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_83b7e01f19f89a73_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_83b7e01f19f89a73_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_83b7e01f19f89a73_fim (by decide +kernel)

end BrLaw.Achados.Tol
