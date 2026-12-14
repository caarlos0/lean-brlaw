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

-- LO 73/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de IV
private def salto_inc_1a7edeb7fadae5e5_c0 : String := "I— as prioridades e metas da administração pública municipal;\n\nN — a estrutura e organização dos orçamentos;\n\n"
private def salto_inc_1a7edeb7fadae5e5_c1 : String := "HI — as diretrizes gerais para a elaboração dos orçamentos do Município;\n\nIV — as diretrizes gerais para a execução dos orçamentos;"
def salto_inc_1a7edeb7fadae5e5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2019-09-12;73", sourceId := 1473, snapshot := "txt/1473.txt", sha256 := "9daddf8ecc64c9831e1a40ca158031263abcecb9b2048a5f01afda555a7c09cb", trechoExato := "", inicio := 951, fim := 1192, linhaInicio := 29, linhaFim := 35, ponteiroJson := "", trechoPartes := [salto_inc_1a7edeb7fadae5e5_c0, salto_inc_1a7edeb7fadae5e5_c1] }
private def salto_inc_1a7edeb7fadae5e5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 110, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1a7edeb7fadae5e5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_1a7edeb7fadae5e5_c0 = some (salto_inc_1a7edeb7fadae5e5_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1a7edeb7fadae5e5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 241, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1a7edeb7fadae5e5_p1 : BrLaw.Evidencia.escanearParte salto_inc_1a7edeb7fadae5e5_s0 salto_inc_1a7edeb7fadae5e5_c1 = some (salto_inc_1a7edeb7fadae5e5_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_1a7edeb7fadae5e5_fim : BrLaw.Evidencia.finalizarScan salto_inc_1a7edeb7fadae5e5_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_1a7edeb7fadae5e5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1a7edeb7fadae5e5_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1a7edeb7fadae5e5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1a7edeb7fadae5e5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_1a7edeb7fadae5e5_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_1a7edeb7fadae5e5_fim (by decide +kernel)

-- LC 11/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: IV seguido de VI
private def salto_inc_3c99dcc5f63f1aaa_c0 : String := "IV - promover a articula^ao do Prefeito com institui^oes\npiiblicas ou privadas;\n                      V        proper medidas destinadas ao aperfeiipoamento ou\n"
private def salto_inc_3c99dcc5f63f1aaa_c1 : String := "redirecionamento de programas. projetos e atividades em execu^ao, com vistas a sua\notimizafao;\n                       VI - fazer verifica9oes em servifos e obras municipals;"
def salto_inc_3c99dcc5f63f1aaa_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2009-06-25;11", sourceId := 2196, snapshot := "txt/2196.txt", sha256 := "c7afedf1e7cbf9b7fab1e8d9e69099595be43e627fa384b136c6bab57cf92e1c", trechoExato := "", inicio := 1083, fim := 1416, linhaInicio := 24, linhaFim := 29, ponteiroJson := "", trechoPartes := [salto_inc_3c99dcc5f63f1aaa_c0, salto_inc_3c99dcc5f63f1aaa_c1] }
private def salto_inc_3c99dcc5f63f1aaa_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3c99dcc5f63f1aaa_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_3c99dcc5f63f1aaa_c0 = some (salto_inc_3c99dcc5f63f1aaa_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3c99dcc5f63f1aaa_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 102, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 111, Char.ofNat 57, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 122, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 333, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3c99dcc5f63f1aaa_p1 : BrLaw.Evidencia.escanearParte salto_inc_3c99dcc5f63f1aaa_s0 salto_inc_3c99dcc5f63f1aaa_c1 = some (salto_inc_3c99dcc5f63f1aaa_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_3c99dcc5f63f1aaa_fim : BrLaw.Evidencia.finalizarScan salto_inc_3c99dcc5f63f1aaa_s1 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem salto_inc_3c99dcc5f63f1aaa : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3c99dcc5f63f1aaa_evidencia .inciso 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3c99dcc5f63f1aaa_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3c99dcc5f63f1aaa_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_3c99dcc5f63f1aaa_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_3c99dcc5f63f1aaa_fim (by decide +kernel)

end BrLaw.Achados.Tol
