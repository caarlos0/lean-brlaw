import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1845/2013 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso II: q)
private def ali_dup_2a9c5bb35f4d7ceb_c0 : String := "q) Lote Urbano nº 07 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.374;\nh) Lote Urbano nº 08 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.375;\n\n"
private def ali_dup_2a9c5bb35f4d7ceb_c1 : String := ") Lote Urbano nº 09 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.376;\n\nESTADO DO PARANÁ\nMUNICIPIO DE GUAIRA\n\n"
private def ali_dup_2a9c5bb35f4d7ceb_c2 : String := "j) Lote Urbano nº 10 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.377;\nk) Lote Urbano nº 11 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.378;\n\n"
private def ali_dup_2a9c5bb35f4d7ceb_c3 : String := "|) Lote Urbano nº 12 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.379:\n\nm) Lote Urbano nº 13 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.380;\n\n"
private def ali_dup_2a9c5bb35f4d7ceb_c4 : String := "n) Lote Urbano nº 14 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.381;\n0) Lote Urbano nº 16 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.383;\n"
private def ali_dup_2a9c5bb35f4d7ceb_c5 : String := "p) Lote Urbano nº 17 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.384;\n\nq) Lote Urbano nº 18 da Subdivisão Área Espaço e Lazer 4 — Matricula 14.385."
def ali_dup_2a9c5bb35f4d7ceb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-09-23;1845", sourceId := 77, snapshot := "txt/77.txt", sha256 := "fa19464234f13403562a187eeb70660ea1206b642230590c84af7037265287c9", trechoExato := "", inicio := 1804, fim := 2693, linhaInicio := 37, linhaFim := 56, ponteiroJson := "", trechoPartes := [ali_dup_2a9c5bb35f4d7ceb_c0, ali_dup_2a9c5bb35f4d7ceb_c1, ali_dup_2a9c5bb35f4d7ceb_c2, ali_dup_2a9c5bb35f4d7ceb_c3, ali_dup_2a9c5bb35f4d7ceb_c4, ali_dup_2a9c5bb35f4d7ceb_c5] }
private def ali_dup_2a9c5bb35f4d7ceb_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2a9c5bb35f4d7ceb_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_2a9c5bb35f4d7ceb_c0 = some (ali_dup_2a9c5bb35f4d7ceb_s0, [(.cabecalho .alinea 1700 false, false), (.cabecalho .alinea 800 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2a9c5bb35f4d7ceb_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 270, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2a9c5bb35f4d7ceb_p1 : BrLaw.Evidencia.escanearParte ali_dup_2a9c5bb35f4d7ceb_s0 ali_dup_2a9c5bb35f4d7ceb_c1 = some (ali_dup_2a9c5bb35f4d7ceb_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2a9c5bb35f4d7ceb_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 425, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2a9c5bb35f4d7ceb_p2 : BrLaw.Evidencia.escanearParte ali_dup_2a9c5bb35f4d7ceb_s1 ali_dup_2a9c5bb35f4d7ceb_c2 = some (ali_dup_2a9c5bb35f4d7ceb_s2, [(.cabecalho .alinea 1000 false, false), (.cabecalho .alinea 1100 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2a9c5bb35f4d7ceb_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 581, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2a9c5bb35f4d7ceb_p3 : BrLaw.Evidencia.escanearParte ali_dup_2a9c5bb35f4d7ceb_s2 ali_dup_2a9c5bb35f4d7ceb_c3 = some (ali_dup_2a9c5bb35f4d7ceb_s3, [(.texto, false), (.texto, false), (.cabecalho .alinea 1300 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2a9c5bb35f4d7ceb_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 735, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2a9c5bb35f4d7ceb_p4 : BrLaw.Evidencia.escanearParte ali_dup_2a9c5bb35f4d7ceb_s3 ali_dup_2a9c5bb35f4d7ceb_c4 = some (ali_dup_2a9c5bb35f4d7ceb_s4, [(.cabecalho .alinea 1400 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_2a9c5bb35f4d7ceb_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 53, Char.ofNat 56, Char.ofNat 51, Char.ofNat 46, Char.ofNat 52, Char.ofNat 49, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 77, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 52, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 122, Char.ofNat 97, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 231, Char.ofNat 97, Char.ofNat 112, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 193, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 100, Char.ofNat 98, Char.ofNat 117, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 56, Char.ofNat 49, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 85, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 76, Char.ofNat 32, Char.ofNat 41, Char.ofNat 113]], charCount := 889, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_2a9c5bb35f4d7ceb_p5 : BrLaw.Evidencia.escanearParte ali_dup_2a9c5bb35f4d7ceb_s4 ali_dup_2a9c5bb35f4d7ceb_c5 = some (ali_dup_2a9c5bb35f4d7ceb_s5, [(.cabecalho .alinea 1600 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_2a9c5bb35f4d7ceb_fim : BrLaw.Evidencia.finalizarScan ali_dup_2a9c5bb35f4d7ceb_s5 = some (.cabecalho .alinea 1700 false, false) := by decide +kernel
theorem ali_dup_2a9c5bb35f4d7ceb : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_2a9c5bb35f4d7ceb_evidencia .alinea [1700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2a9c5bb35f4d7ceb_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2a9c5bb35f4d7ceb_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2a9c5bb35f4d7ceb_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2a9c5bb35f4d7ceb_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2a9c5bb35f4d7ceb_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_2a9c5bb35f4d7ceb_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_2a9c5bb35f4d7ceb_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_2a9c5bb35f4d7ceb_fim (by decide +kernel)

-- LC 7/2025 | verificada_no_kernel | Alínea duplicada em Art. 39, inciso I: a)
def ali_dup_b4190161e1f6837b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-12-18;7", sourceId := 2082, snapshot := "txt/2082.txt", sha256 := "b6ca55a5abf779c7434b4f0ff7248ecb9640e46df8fe2effee833777e183ec1a", trechoExato := "a) Vias Coletoras.\n\nHI. Classe 3 - Tráfego Leve (exceto nos loteamentos industriais e comerciais),\ncompreendendo:\n\na) Vias Locais.", inicio := 50925, fim := 51055, linhaInicio := 1025, linhaFim := 1030, ponteiroJson := "" }
theorem ali_dup_b4190161e1f6837b : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_b4190161e1f6837b_evidencia .alinea [100] := by decide +kernel

end BrLaw.Achados.Gua
