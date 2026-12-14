import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 866/2004 | verificada_no_kernel | Inciso duplicado em Art. 1: I
private def inc_dup_5ba739550dd61c72_c0 : String := "I. As metas fiscais;\n            II.       As prioridades e metas da administração municipal extraídas do Plano\n               Plurianual 2002 a 2005;\n"
private def inc_dup_5ba739550dd61c72_c1 : String := "            III.      A estrutura dos orçamentos;\n            IV.       As diretrizes para a elaboração e a execução dos orçamentos do\n               Município;\n"
private def inc_dup_5ba739550dd61c72_c2 : String := "            V.        As disposições sobre a dívida pública municipal;\n            VI.       As disposições sobre despesas com pessoal;\n"
private def inc_dup_5ba739550dd61c72_c3 : String := "            VII.      As disposições sobre alterações na legislação tributária; e\n            VIII.     As disposições gerais.\n\n"
private def inc_dup_5ba739550dd61c72_c4 : String := "                                     I – DAS METAS FISCAIS"
def inc_dup_5ba739550dd61c72_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-06-30;866", sourceId := 1439112593, snapshot := "txt/1439112593.txt", sha256 := "678d8a07c7ded983cfc07fcb9ce9250f5d8821639d6e5e1aa3873662b4ecc427", trechoExato := "", inicio := 774, fim := 1408, linhaInicio := 26, linhaFim := 37, ponteiroJson := "", trechoPartes := [inc_dup_5ba739550dd61c72_c0, inc_dup_5ba739550dd61c72_c1, inc_dup_5ba739550dd61c72_c2, inc_dup_5ba739550dd61c72_c3, inc_dup_5ba739550dd61c72_c4] }
private def inc_dup_5ba739550dd61c72_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_5ba739550dd61c72_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_5ba739550dd61c72_c0 = some (inc_dup_5ba739550dd61c72_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_5ba739550dd61c72_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 312, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_5ba739550dd61c72_p1 : BrLaw.Evidencia.escanearParte inc_dup_5ba739550dd61c72_s0 inc_dup_5ba739550dd61c72_c1 = some (inc_dup_5ba739550dd61c72_s1, [(.cabecalho .inciso 300 false, false), (.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_5ba739550dd61c72_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 448, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_5ba739550dd61c72_p2 : BrLaw.Evidencia.escanearParte inc_dup_5ba739550dd61c72_s1 inc_dup_5ba739550dd61c72_c2 = some (inc_dup_5ba739550dd61c72_s2, [(.cabecalho .inciso 500 false, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_5ba739550dd61c72_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 576, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_5ba739550dd61c72_p3 : BrLaw.Evidencia.escanearParte inc_dup_5ba739550dd61c72_s2 inc_dup_5ba739550dd61c72_c3 = some (inc_dup_5ba739550dd61c72_s3, [(.cabecalho .inciso 700 false, false), (.cabecalho .inciso 800 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_5ba739550dd61c72_f4 : List Char := [Char.ofNat 83, Char.ofNat 73, Char.ofNat 65, Char.ofNat 67, Char.ofNat 83, Char.ofNat 73, Char.ofNat 70, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 84, Char.ofNat 69, Char.ofNat 77, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 68, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def inc_dup_5ba739550dd61c72_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_5ba739550dd61c72_f4 :: inc_dup_5ba739550dd61c72_s3.curFragsRev, charCount := 634, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_5ba739550dd61c72_p4 : BrLaw.Evidencia.escanearParte inc_dup_5ba739550dd61c72_s3 inc_dup_5ba739550dd61c72_c4 = some (inc_dup_5ba739550dd61c72_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_5ba739550dd61c72_s3) (p := inc_dup_5ba739550dd61c72_c4) (frag := inc_dup_5ba739550dd61c72_f4) (n := 58) (by decide +kernel) rfl (by decide)
private theorem inc_dup_5ba739550dd61c72_fim : BrLaw.Evidencia.finalizarScan inc_dup_5ba739550dd61c72_s4 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_5ba739550dd61c72 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_5ba739550dd61c72_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_5ba739550dd61c72_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_5ba739550dd61c72_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_5ba739550dd61c72_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_5ba739550dd61c72_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_5ba739550dd61c72_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_5ba739550dd61c72_s4))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_5ba739550dd61c72_fim (by decide +kernel)

-- LO 1411/2011 | verificada_no_kernel | Inciso duplicado em Art. 7: I
def inc_dup_a01d0e08e48a0467_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2011-12-07;1411", sourceId := 249896929, snapshot := "txt/249896929.txt", sha256 := "eb225b9704005b42a37f533b0cd087edc72cb1445430f6b4bb159912497cdabc", trechoExato := "I - receber atribuições, funções ou cargos não previstos no respectivo\ncontrato;\n\nI - ser nomeado ou designado, ainda que a título precário ou em", inicio := 6181, fim := 6326, linhaInicio := 134, linhaFim := 137, ponteiroJson := "" }
theorem inc_dup_a01d0e08e48a0467 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a01d0e08e48a0467_evidencia .inciso [100] := by decide +kernel

-- LO 1101/2007 | verificada_no_kernel | Inciso duplicado em Art. 9: VII
def inc_dup_e012ecb8cca6c2bc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-12-05;1101", sourceId := 200938460, snapshot := "txt/200938460.txt", sha256 := "5e13e5ceae17e2ba2b79951f71557cb9e4a1aacdecab73f1d5274fb78b799d5c", trechoExato := "VII — Cartão do Cadastro Geral de Contribuinte (CGC) ou Cadastro Nacional de Pessoa\nJurídica (CNPJ);\n\nVII — Contrato de trabalho do responsável técnico.", inicio := 4197, fim := 4349, linhaInicio := 100, linhaFim := 103, ponteiroJson := "" }
theorem inc_dup_e012ecb8cca6c2bc : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e012ecb8cca6c2bc_evidencia .inciso [700] := by decide +kernel

end BrLaw.Achados.Nsr
