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

-- LO 3298/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: XVII seguido de XX
private def salto_inc_44fbc30892f11c61_c0 : String := "XVII - gleba: área de terra que não foi objeto de\nparcelamento urbano;\n\nXIX -infraestrutura básica: equipamentos urbanos de\n\n"
private def salto_inc_44fbc30892f11c61_c1 : String := "escoamento de águas pluviais, iluminação pública, redes de esgoto sanitário,\n\nRua Paraguai, 1401 - Caixa Postal 03 - Fone/Fax (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\n"
private def salto_inc_44fbc30892f11c61_c2 : String := "Home Page: http://www .santahelena.pr.gov.br a\n\n& «1: Município de Santa Helena\n\ni\ner -\"\nARE\n\nRic dh Estado do Paraná - CNPJ - 76.206.457/0001-19\n\ne\n"
private def salto_inc_44fbc30892f11c61_c3 : String := "de abastecimento de água potável e de energia elétrica pública e domiciliar, e\nas vias de circulação pavimentadas;\n\nXX - lote: parcela de terra delimitada, resultante de loteamento"
def salto_inc_44fbc30892f11c61_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-04-17;3298", sourceId := 53, snapshot := "txt/53.txt", sha256 := "de7d98731ace5f8c5053b08f5012d8ac5b8bfae144e4a945824c7fe00c3ad842", trechoExato := "", inicio := 4584, fim := 5219, linhaInicio := 136, linhaFim := 158, ponteiroJson := "", trechoPartes := [salto_inc_44fbc30892f11c61_c0, salto_inc_44fbc30892f11c61_c1, salto_inc_44fbc30892f11c61_c2, salto_inc_44fbc30892f11c61_c3] }
private def salto_inc_44fbc30892f11c61_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 125, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_44fbc30892f11c61_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_44fbc30892f11c61_c0 = some (salto_inc_44fbc30892f11c61_s0, [(.cabecalho .inciso 1700 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_44fbc30892f11c61_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_44fbc30892f11c61_p1 : BrLaw.Evidencia.escanearParte salto_inc_44fbc30892f11c61_s0 salto_inc_44fbc30892f11c61_c1 = some (salto_inc_44fbc30892f11c61_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_44fbc30892f11c61_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 455, lineCount := 19, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_44fbc30892f11c61_p2 : BrLaw.Evidencia.escanearParte salto_inc_44fbc30892f11c61_s1 salto_inc_44fbc30892f11c61_c2 = some (salto_inc_44fbc30892f11c61_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_44fbc30892f11c61_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 108, Char.ofNat 117, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 105, Char.ofNat 108, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 58, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 88]], charCount := 635, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_44fbc30892f11c61_p3 : BrLaw.Evidencia.escanearParte salto_inc_44fbc30892f11c61_s2 salto_inc_44fbc30892f11c61_c3 = some (salto_inc_44fbc30892f11c61_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_44fbc30892f11c61_fim : BrLaw.Evidencia.finalizarScan salto_inc_44fbc30892f11c61_s3 = some (.cabecalho .inciso 2000 false, false) := by decide +kernel
theorem salto_inc_44fbc30892f11c61 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_44fbc30892f11c61_evidencia .inciso 1700 2000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_44fbc30892f11c61_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_44fbc30892f11c61_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_44fbc30892f11c61_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_44fbc30892f11c61_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_44fbc30892f11c61_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_44fbc30892f11c61_fim (by decide +kernel)

-- LO 3084/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 41: VI seguido de VIII
private def salto_inc_5ea6c975d2d6eb88_c0 : String := "VI- desempenhar demais atribuições correlatas que fojem\ndeterminadas pelo Prefeito Municipal;\n16\n\n"
private def salto_inc_5ea6c975d2d6eb88_c1 : String := "Rua Paraguai, 1401 - Caixa Postal 03 - Fone/Fax (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\nHome Page: hitp:/Avww.santahelena.pr.gov.br\n\n“Município de Santa Helena\n\n"
private def salto_inc_5ea6c975d2d6eb88_c2 : String := "Estado do Paraná - CNPJ - 76.206.457/0001-19\n\nVIII- auxiliar o diretor no atendimento aos munícipes e autoridades,"
def salto_inc_5ea6c975d2d6eb88_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-05-25;3084", sourceId := 771, snapshot := "txt/771.txt", sha256 := "025ea65b78b2bfbdcfce42bf8ea44744a1cb5b920b254197d3f03dbabf55c035", trechoExato := "", inicio := 31648, fim := 32036, linhaInicio := 863, linhaFim := 874, ponteiroJson := "", trechoPartes := [salto_inc_5ea6c975d2d6eb88_c0, salto_inc_5ea6c975d2d6eb88_c1, salto_inc_5ea6c975d2d6eb88_c2] }
private def salto_inc_5ea6c975d2d6eb88_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 98, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5ea6c975d2d6eb88_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5ea6c975d2d6eb88_c0 = some (salto_inc_5ea6c975d2d6eb88_s0, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5ea6c975d2d6eb88_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 274, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5ea6c975d2d6eb88_p1 : BrLaw.Evidencia.escanearParte salto_inc_5ea6c975d2d6eb88_s0 salto_inc_5ea6c975d2d6eb88_c1 = some (salto_inc_5ea6c975d2d6eb88_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5ea6c975d2d6eb88_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 237, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 120, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 388, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5ea6c975d2d6eb88_p2 : BrLaw.Evidencia.escanearParte salto_inc_5ea6c975d2d6eb88_s1 salto_inc_5ea6c975d2d6eb88_c2 = some (salto_inc_5ea6c975d2d6eb88_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_5ea6c975d2d6eb88_fim : BrLaw.Evidencia.finalizarScan salto_inc_5ea6c975d2d6eb88_s2 = some (.cabecalho .inciso 800 false, false) := by decide +kernel
theorem salto_inc_5ea6c975d2d6eb88 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5ea6c975d2d6eb88_evidencia .inciso 600 800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5ea6c975d2d6eb88_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5ea6c975d2d6eb88_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5ea6c975d2d6eb88_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5ea6c975d2d6eb88_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5ea6c975d2d6eb88_fim (by decide +kernel)

-- LO 3299/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 43: III seguido de V
private def salto_inc_fce4dede90b374c9_c0 : String := "III - inserir quebra-molas, redutores de velocidades ou quaisquer\nobjetos afins, no leito das vias públicas, sem autorização prévia do Município;\n\n"
private def salto_inc_fce4dede90b374c9_c1 : String := "IV -depositar contêineres, caçambas ou similares;\n\nV - lavar veículos;"
def salto_inc_fce4dede90b374c9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-04-17;3299", sourceId := 54, snapshot := "txt/54.txt", sha256 := "56ede6ac0315f764c414592f89f596e5311aa53263d63cc29a2e664b123cdb22", trechoExato := "", inicio := 21152, fim := 21369, linhaInicio := 657, linhaFim := 662, ponteiroJson := "", trechoPartes := [salto_inc_fce4dede90b374c9_c0, salto_inc_fce4dede90b374c9_c1] }
private def salto_inc_fce4dede90b374c9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 147, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_fce4dede90b374c9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_fce4dede90b374c9_c0 = some (salto_inc_fce4dede90b374c9_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_fce4dede90b374c9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 111, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 237, Char.ofNat 101, Char.ofNat 118, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 97, Char.ofNat 108, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]], charCount := 217, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_fce4dede90b374c9_p1 : BrLaw.Evidencia.escanearParte salto_inc_fce4dede90b374c9_s0 salto_inc_fce4dede90b374c9_c1 = some (salto_inc_fce4dede90b374c9_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_fce4dede90b374c9_fim : BrLaw.Evidencia.finalizarScan salto_inc_fce4dede90b374c9_s1 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_fce4dede90b374c9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_fce4dede90b374c9_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_fce4dede90b374c9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_fce4dede90b374c9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_fce4dede90b374c9_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_fce4dede90b374c9_fim (by decide +kernel)

end BrLaw.Achados.Sth
