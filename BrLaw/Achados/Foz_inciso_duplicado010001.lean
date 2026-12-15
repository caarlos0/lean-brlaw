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

-- LO 4981/2021 | verificada_no_kernel | Inciso duplicado em Art. 13: II
def inc_dup_30d7652ff5bf998e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2021-04-27;4981", sourceId := 1097, snapshot := "txt/1097.txt", sha256 := "d96426c57bf306bc62e4d793762d554a82312db885a832cbef3a10a52befd849", trechoExato := "II - rompimento do vínculo formal com o segmento que representa; e\n\nII - situação de impedimento previsto no art. 10 desta Lei.", inicio := 9471, fim := 9598, linhaInicio := 246, linhaFim := 248, ponteiroJson := "" }
theorem inc_dup_30d7652ff5bf998e : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_30d7652ff5bf998e_evidencia .inciso [200] := by decide +kernel

-- LO 4648/2018 | verificada_no_kernel | Inciso duplicado em Art. 2: II
private def inc_dup_8608cbaa33f12d8b_c0 : String := "II - área correspondente a 3,69% (três vírgula, sessenta e nove por cento) situado no\nLoteamento denominado Jardim Buenos Aires, no Quadro Urbano deste Município e Comarca de\n"
private def inc_dup_8608cbaa33f12d8b_c1 : String := "Foz do Iguaçu — Estado do Paraná — equivalente a 851,60m? (oitocentos e cinquenta e um metros e\n"
private def inc_dup_8608cbaa33f12d8b_c2 : String := "sessenta decímetros quadrados), do total constante da Matrícula nº 43.577, do Livro 02, do 1º\n"
private def inc_dup_8608cbaa33f12d8b_c3 : String := "Ofício, do Cartório de Registro de Imóveis desta Comarca, com as seguintes medidas, rumos e\nconfrontações: «\n\nas\n\nDefstera do Henicfrio do Fipe Fovaço\n\nESTADO DO PARANÁ\n\nTR —\n"
private def inc_dup_8608cbaa33f12d8b_c4 : String := "LIMITES RUMOS MEDIDAS CONFRONTAÇÕES\nNORTE SW38º42\"58\"NE 46,98m Lote nº 0676(10.4.33.07) R.B.N.\nSUL SW86º50\"03”NE 21,65m Lote 40-A\nLESTE NW03º09\"57\"SE 46,40m Parte do mesmo lote\n"
private def inc_dup_8608cbaa33f12d8b_c5 : String := "OESTE NW43º31º52”SE 15,00m Lote nº 1511(10.4.33.06) A.P P.\n\nII - área correspondente a 89,18% (oitenta e nove vírgula dezoito por cento) da Quadra nê"
def inc_dup_8608cbaa33f12d8b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-08-20;4648", sourceId := 62, snapshot := "txt/62.txt", sha256 := "8d23df56d01cd16fcb7c4e6b40031e802d04b0942b062b94c825ec7c94341263", trechoExato := "", inicio := 2578, fim := 3444, linhaInicio := 48, linhaFim := 68, ponteiroJson := "", trechoPartes := [inc_dup_8608cbaa33f12d8b_c0, inc_dup_8608cbaa33f12d8b_c1, inc_dup_8608cbaa33f12d8b_c2, inc_dup_8608cbaa33f12d8b_c3, inc_dup_8608cbaa33f12d8b_c4, inc_dup_8608cbaa33f12d8b_c5] }
private def inc_dup_8608cbaa33f12d8b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 175, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8608cbaa33f12d8b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_8608cbaa33f12d8b_c0 = some (inc_dup_8608cbaa33f12d8b_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8608cbaa33f12d8b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 271, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_8608cbaa33f12d8b_p1 : BrLaw.Evidencia.escanearParte inc_dup_8608cbaa33f12d8b_s0 inc_dup_8608cbaa33f12d8b_c1 = some (inc_dup_8608cbaa33f12d8b_s1, [(.texto, false)]) := by decide +kernel
private def inc_dup_8608cbaa33f12d8b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 365, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8608cbaa33f12d8b_p2 : BrLaw.Evidencia.escanearParte inc_dup_8608cbaa33f12d8b_s1 inc_dup_8608cbaa33f12d8b_c2 = some (inc_dup_8608cbaa33f12d8b_s2, [(.texto, false)]) := by decide +kernel
private def inc_dup_8608cbaa33f12d8b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 540, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8608cbaa33f12d8b_p3 : BrLaw.Evidencia.escanearParte inc_dup_8608cbaa33f12d8b_s2 inc_dup_8608cbaa33f12d8b_c3 = some (inc_dup_8608cbaa33f12d8b_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8608cbaa33f12d8b_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 717, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8608cbaa33f12d8b_p4 : BrLaw.Evidencia.escanearParte inc_dup_8608cbaa33f12d8b_s3 inc_dup_8608cbaa33f12d8b_c4 = some (inc_dup_8608cbaa33f12d8b_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8608cbaa33f12d8b_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 234, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 81, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 111, Char.ofNat 122, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 103, Char.ofNat 114, Char.ofNat 237, Char.ofNat 118, Char.ofNat 32, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 105, Char.ofNat 111, Char.ofNat 40, Char.ofNat 32, Char.ofNat 37, Char.ofNat 56, Char.ofNat 49, Char.ofNat 44, Char.ofNat 57, Char.ofNat 56, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 866, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8608cbaa33f12d8b_p5 : BrLaw.Evidencia.escanearParte inc_dup_8608cbaa33f12d8b_s4 inc_dup_8608cbaa33f12d8b_c5 = some (inc_dup_8608cbaa33f12d8b_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_8608cbaa33f12d8b_fim : BrLaw.Evidencia.finalizarScan inc_dup_8608cbaa33f12d8b_s5 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_8608cbaa33f12d8b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8608cbaa33f12d8b_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8608cbaa33f12d8b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8608cbaa33f12d8b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8608cbaa33f12d8b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8608cbaa33f12d8b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8608cbaa33f12d8b_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8608cbaa33f12d8b_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_8608cbaa33f12d8b_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_8608cbaa33f12d8b_fim (by decide +kernel)

-- LC 229/2014 | verificada_no_kernel | Inciso duplicado em Art. 65: II
def inc_dup_9490bb72dace3c81_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2014-12-23;229", sourceId := 1083, snapshot := "txt/1083.txt", sha256 := "4e4bec844d787caa5a7d906d74914a55dcffe631c78994cf14f5176cf74f39b4", trechoExato := "II - o fornecimento de serviços integrados de qualificação e orientação;\n\nII - a produção de conteúdo digital e não-digital para capacitação e informação das", inicio := 62296, fim := 62453, linhaInicio := 1311, linhaFim := 1313, ponteiroJson := "" }
theorem inc_dup_9490bb72dace3c81 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_9490bb72dace3c81_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Foz
