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
def dup_c558001ada51d89d_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-08-20;3519", sourceId := 779, snapshot := "txt/779.txt", sha256 := "a6aa18b80d48676840e0dffecd3c37684ae803c6b954a31e3622c81695c97195", trechoExato := "Art. 7o O presente programa poderá atender, excepcionalmente, alunos que ", inicio := 2574, fim := 2647, linhaInicio := 48, linhaFim := 48, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-08-20;3519", sourceId := 779, snapshot := "txt/779.txt", sha256 := "a6aa18b80d48676840e0dffecd3c37684ae803c6b954a31e3622c81695c97195", trechoExato := "Art. 7o Fica o Poder Executivo Municipal, autorizado a incluir o Programa Criado ", inicio := 3166, fim := 3247, linhaInicio := 57, linhaFim := 57, ponteiroJson := "" }]
theorem dup_c558001ada51d89d : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_c558001ada51d89d_evidencias (BrLaw.todosDuplicados [200, 300, 400, 500, 600, 700, 700, 800, 900, 1000] [700] = true) := by decide +kernel

-- LO 3550/2025 | verificada_no_kernel | Artigo duplicado: Art. 46
private def dup_fcc31898acf4e074_c0 : String := "Art. 46 - O provimento dos cargos da Carreira do Magistério Público Municipal \ndar-se-á com os titulares de cargos efetivos de profissionais do magistério, atendida a \n"
private def dup_fcc31898acf4e074_c1 : String := "exigência mínima de habilitação prevista nesta Lei. \n \nSEÇÃO II \nDAS DISPOSIÇÕES FINAIS \n \nArt. 46 - As normas previstas neste Plano de Cargos, Carreira e Remuneração do "
def dup_fcc31898acf4e074_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-10-21;3550", sourceId := 810, snapshot := "txt/810.txt", sha256 := "868712a0874f5ab88055b2c42bf97c286b33ad2d6a9bc4d8cc9ea4e919930fe8", trechoExato := "", inicio := 37542, fim := 37880, linhaInicio := 785, linhaFim := 792, ponteiroJson := "", trechoPartes := [dup_fcc31898acf4e074_c0, dup_fcc31898acf4e074_c1] }
private def dup_fcc31898acf4e074_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 168, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem dup_fcc31898acf4e074_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_fcc31898acf4e074_c0 = some (dup_fcc31898acf4e074_s0, [(.cabecalho .artigo 4600 false, false), (.texto, false)]) := by decide +kernel
private def dup_fcc31898acf4e074_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 97, Char.ofNat 67, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 103, Char.ofNat 114, Char.ofNat 97, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 54, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 338, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem dup_fcc31898acf4e074_p1 : BrLaw.Evidencia.escanearParte dup_fcc31898acf4e074_s0 dup_fcc31898acf4e074_c1 = some (dup_fcc31898acf4e074_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem dup_fcc31898acf4e074_fim : BrLaw.Evidencia.finalizarScan dup_fcc31898acf4e074_s1 = some (.cabecalho .artigo 4600 false, false) := by decide +kernel
theorem dup_fcc31898acf4e074 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_fcc31898acf4e074_evidencia .artigo [4600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_fcc31898acf4e074_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_fcc31898acf4e074_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_fcc31898acf4e074_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_fcc31898acf4e074_fim (by decide +kernel)

end BrLaw.Achados.Ero
