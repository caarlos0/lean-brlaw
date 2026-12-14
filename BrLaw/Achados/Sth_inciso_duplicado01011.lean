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

-- LO 2977/2022 | verificada_no_kernel | Inciso duplicado em Art. 4: I
private def inc_dup_8fe63c62893b4ea0_c0 : String := "I- Despesas Correntes; e\nII- Despesas de Capital. PR\n\n8 2º Nos grupos de natureza da despesa será observado o\nseguinte detalhamento:\n\nI- pessoal e encargos sociais;\n\n"
private def inc_dup_8fe63c62893b4ea0_c1 : String := "H- juros e encargos da dívida;\n\nW- outras despesas correntes;\n\nIV- investimentos;\n\nV- inversões financeiras, incluídas quaisquer despesas\n"
private def inc_dup_8fe63c62893b4ea0_c2 : String := "referentes à constituição ou ao aumento de capital de empresas; e\n\nVI- amortização da dívida.\n\n"
private def inc_dup_8fe63c62893b4ea0_c3 : String := "Rua Paraguai, 1401 - Caixa Postal 03 - Fone/Fax (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\nHome Page: http://wmww.santahelena.pr.gov.br\n\nA Município de Santa Helena\n\n"
private def inc_dup_8fe63c62893b4ea0_c4 : String := "Estado do Paraná - CNPJ - 76.206.457/0001-19\n\nSanga HELENA\n\n8 3º Na especificação das modalidades de aplicação será\nobservado, no mínimo, o seguinte detalhamento:\n"
private def inc_dup_8fe63c62893b4ea0_c5 : String := "I- Transferências a Instituições Privadas sem Fins"
def inc_dup_8fe63c62893b4ea0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-06-28;2977", sourceId := 1995, snapshot := "txt/1995.txt", sha256 := "c5f7e16dd9fb611ff1e0bab3ea1660067781c5ae76f90b274b68443c4ef258c0", trechoExato := "", inicio := 3523, fim := 4313, linhaInicio := 91, linhaFim := 121, ponteiroJson := "", trechoPartes := [inc_dup_8fe63c62893b4ea0_c0, inc_dup_8fe63c62893b4ea0_c1, inc_dup_8fe63c62893b4ea0_c2, inc_dup_8fe63c62893b4ea0_c3, inc_dup_8fe63c62893b4ea0_c4, inc_dup_8fe63c62893b4ea0_c5] }
private def inc_dup_8fe63c62893b4ea0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 166, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8fe63c62893b4ea0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_8fe63c62893b4ea0_c0 = some (inc_dup_8fe63c62893b4ea0_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8fe63c62893b4ea0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 304, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8fe63c62893b4ea0_p1 : BrLaw.Evidencia.escanearParte inc_dup_8fe63c62893b4ea0_s0 inc_dup_8fe63c62893b4ea0_c1 = some (inc_dup_8fe63c62893b4ea0_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 400 false, false), (.texto, false), (.cabecalho .inciso 500 false, false)]) := by decide +kernel
private def inc_dup_8fe63c62893b4ea0_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 399, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8fe63c62893b4ea0_p2 : BrLaw.Evidencia.escanearParte inc_dup_8fe63c62893b4ea0_s1 inc_dup_8fe63c62893b4ea0_c2 = some (inc_dup_8fe63c62893b4ea0_s2, [(.texto, false), (.texto, false), (.cabecalho .inciso 600 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8fe63c62893b4ea0_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 577, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8fe63c62893b4ea0_p3 : BrLaw.Evidencia.escanearParte inc_dup_8fe63c62893b4ea0_s2 inc_dup_8fe63c62893b4ea0_c3 = some (inc_dup_8fe63c62893b4ea0_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8fe63c62893b4ea0_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 740, lineCount := 30, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8fe63c62893b4ea0_p4 : BrLaw.Evidencia.escanearParte inc_dup_8fe63c62893b4ea0_s3 inc_dup_8fe63c62893b4ea0_c4 = some (inc_dup_8fe63c62893b4ea0_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8fe63c62893b4ea0_f5 : List Char := [Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 115, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 84, Char.ofNat 32, Char.ofNat 45, Char.ofNat 73]
private def inc_dup_8fe63c62893b4ea0_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_8fe63c62893b4ea0_f5 :: inc_dup_8fe63c62893b4ea0_s4.curFragsRev, charCount := 790, lineCount := 30, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8fe63c62893b4ea0_p5 : BrLaw.Evidencia.escanearParte inc_dup_8fe63c62893b4ea0_s4 inc_dup_8fe63c62893b4ea0_c5 = some (inc_dup_8fe63c62893b4ea0_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_8fe63c62893b4ea0_s4) (p := inc_dup_8fe63c62893b4ea0_c5) (frag := inc_dup_8fe63c62893b4ea0_f5) (n := 50) (by decide +kernel) rfl (by decide)
private theorem inc_dup_8fe63c62893b4ea0_fim : BrLaw.Evidencia.finalizarScan inc_dup_8fe63c62893b4ea0_s5 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_8fe63c62893b4ea0 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8fe63c62893b4ea0_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8fe63c62893b4ea0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8fe63c62893b4ea0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8fe63c62893b4ea0_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8fe63c62893b4ea0_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8fe63c62893b4ea0_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8fe63c62893b4ea0_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_8fe63c62893b4ea0_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_8fe63c62893b4ea0_fim (by decide +kernel)

-- LO 3278/2025 | verificada_no_kernel | Inciso duplicado em Art. 5: IV
private def inc_dup_f950a81098a284bc_c0 : String := "IV — 01 (um) representante de Entidade que atua na área de deficiência\nintelectual;\n\n8 3º Não havendo no município Entidades representativas dos\n"
private def inc_dup_f950a81098a284bc_c1 : String := "segmentos estabelecidos nas alíneas a, b, c ou d, do inciso |, a representação no\nConselho Municipal dos Direitos da Pessoa com Deficiência poderá ser ocupada por\n"
private def inc_dup_f950a81098a284bc_c2 : String := "pessoa com deficiência (pessoa física), da respectiva área faltante.\n\n8 4º O representante da Entidade deverá, preferencialmente, ser pessoa\ncom deficiência.\n\n"
private def inc_dup_f950a81098a284bc_c3 : String := "8 5º O Poder Executivo indicará representantes governamentais das\nseguintes pastas:\n\n!— 01 (um) da Secretaria Municipal de Assistência Social;\n\n"
private def inc_dup_f950a81098a284bc_c4 : String := "H — 01 (um) da Secretaria Municipal de Saúde;\n\nHi — 01 (um) da Secretaria Municipal de Educação e Cultura;\n\nIV — 01 (um) da Secretaria Municipal de Esportes e Lazer."
def inc_dup_f950a81098a284bc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-02-26;3278", sourceId := 34, snapshot := "txt/34.txt", sha256 := "57aa97ad03c0f576c971b88437227be0e5f9b0bbc9e961ab043fc562def219ac", trechoExato := "", inicio := 7838, fim := 8614, linhaInicio := 181, linhaFim := 201, ponteiroJson := "", trechoPartes := [inc_dup_f950a81098a284bc_c0, inc_dup_f950a81098a284bc_c1, inc_dup_f950a81098a284bc_c2, inc_dup_f950a81098a284bc_c3, inc_dup_f950a81098a284bc_c4] }
private def inc_dup_f950a81098a284bc_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 145, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f950a81098a284bc_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f950a81098a284bc_c0 = some (inc_dup_f950a81098a284bc_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f950a81098a284bc_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 308, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f950a81098a284bc_p1 : BrLaw.Evidencia.escanearParte inc_dup_f950a81098a284bc_s0 inc_dup_f950a81098a284bc_c1 = some (inc_dup_f950a81098a284bc_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f950a81098a284bc_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 467, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f950a81098a284bc_p2 : BrLaw.Evidencia.escanearParte inc_dup_f950a81098a284bc_s1 inc_dup_f950a81098a284bc_c2 = some (inc_dup_f950a81098a284bc_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f950a81098a284bc_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 611, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f950a81098a284bc_p3 : BrLaw.Evidencia.escanearParte inc_dup_f950a81098a284bc_s2 inc_dup_f950a81098a284bc_c3 = some (inc_dup_f950a81098a284bc_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f950a81098a284bc_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 114, Char.ofNat 101, Char.ofNat 122, Char.ofNat 97, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 109, Char.ofNat 117, Char.ofNat 40, Char.ofNat 32, Char.ofNat 49, Char.ofNat 48, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 776, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f950a81098a284bc_p4 : BrLaw.Evidencia.escanearParte inc_dup_f950a81098a284bc_s3 inc_dup_f950a81098a284bc_c4 = some (inc_dup_f950a81098a284bc_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_f950a81098a284bc_fim : BrLaw.Evidencia.finalizarScan inc_dup_f950a81098a284bc_s4 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_f950a81098a284bc : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f950a81098a284bc_evidencia .inciso [400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f950a81098a284bc_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f950a81098a284bc_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f950a81098a284bc_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f950a81098a284bc_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f950a81098a284bc_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f950a81098a284bc_s4))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f950a81098a284bc_fim (by decide +kernel)

end BrLaw.Achados.Sth
