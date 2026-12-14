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

-- LO 105/1983 | verificada_no_kernel | Artigo duplicado: Art. 3
private def dup_510dce4973e39159_c0 : String := "Artigo 3º :- Fica o Executivo Municipal auto\nrizado & abrir no Orçamento Geral do corrente exercício Crédito Adi-\ncional Especial de tê 15.000.000,00 (Quinze milhões de cruzeiros) ,\n"
private def dup_510dce4973e39159_c1 : String := "destinados a cobrir as despesas com aquisição do terreno mencionado\nno Artigo 18, na seguinte dotação:\nÓRGÃO: 0600 - SERVIÇOS URBANOS E OBRAS PÚBLICAS\n\n"
private def dup_510dce4973e39159_c2 : String := "UNIDA DE ORÇAMENTÁRIA : 0602- SETOR DE PEDREIRA MUNICIPAL\nG0DoBol-Daspesas de Capital\n&o2eDol-Invorsões Financeiras\n\n 4,201.0- Aquisição de Imoveis..cccecer coco cc cB$  15.000.000,00\n\n"
private def dup_510dce4973e39159_c3 : String := "Artigo 4º :- Para dar cobertura ao Credito *\nAutorizado serao canceladas as seguintes dotações do Orçamento vigen\nEtGo\n\nBm - Rs Ê =! E a EE a\nUr HIENTUCICS! oe OVO é Giu LO XOSQ\n"
private def dup_510dce4973e39159_c4 : String := "ESTADO DO PARANÁ 1. n2\n\n= Gabinoto do Prefaito\n\nTABELA DE VENCIMENTOS\n\nSÍMBOLO E VENCIMENTO MENSAL\ncc-1 150.000\nEE = 2 135.000\nEE ='3 120.000\nCE - à 105.000\nEC -5 90.000\nERi= 6 75.000\n\n"
private def dup_510dce4973e39159_c5 : String := "Artigo 2º :- Fica assegurado também os bene-\n\nfícios do reajuste semestral e os direitos do Abono Natalino de con-\nformidade com a Lei nº 101 de 27.10.1982 e da Lei nº 092 de 11.11.81\n"
private def dup_510dce4973e39159_c6 : String := "“ vespectivamentes |\n\nArtigo 3º :- Os funcionários estatutários *"
def dup_510dce4973e39159_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1983-06-14;105", sourceId := 1795712784, snapshot := "txt/1795712784.txt", sha256 := "ce7d3b69bcd3e7b2b518ab99f621f6b80be74e630dfeb73c324ace67a6ee1867", trechoExato := "", inicio := 1156, fim := 2287, linhaInicio := 38, linhaFim := 77, ponteiroJson := "", trechoPartes := [dup_510dce4973e39159_c0, dup_510dce4973e39159_c1, dup_510dce4973e39159_c2, dup_510dce4973e39159_c3, dup_510dce4973e39159_c4, dup_510dce4973e39159_c5, dup_510dce4973e39159_c6] }
private def dup_510dce4973e39159_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 182, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem dup_510dce4973e39159_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_510dce4973e39159_c0 = some (dup_510dce4973e39159_s0, [(.cabecalho .artigo 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_510dce4973e39159_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 334, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem dup_510dce4973e39159_p1 : BrLaw.Evidencia.escanearParte dup_510dce4973e39159_s0 dup_510dce4973e39159_c1 = some (dup_510dce4973e39159_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_510dce4973e39159_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 519, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem dup_510dce4973e39159_p2 : BrLaw.Evidencia.escanearParte dup_510dce4973e39159_s1 dup_510dce4973e39159_c2 = some (dup_510dce4973e39159_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_510dce4973e39159_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 697, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem dup_510dce4973e39159_p3 : BrLaw.Evidencia.escanearParte dup_510dce4973e39159_s2 dup_510dce4973e39159_c3 = some (dup_510dce4973e39159_s3, [(.cabecalho .artigo 400 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_510dce4973e39159_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 882, lineCount := 33, prevRefArt := false, prevRefSub := false }
private theorem dup_510dce4973e39159_p4 : BrLaw.Evidencia.escanearParte dup_510dce4973e39159_s3 dup_510dce4973e39159_c4 = some (dup_510dce4973e39159_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_510dce4973e39159_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1066, lineCount := 37, prevRefArt := false, prevRefSub := false }
private theorem dup_510dce4973e39159_p5 : BrLaw.Evidencia.escanearParte dup_510dce4973e39159_s4 dup_510dce4973e39159_c5 = some (dup_510dce4973e39159_s5, [(.cabecalho .artigo 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_510dce4973e39159_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 42, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 117, Char.ofNat 116, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 117, Char.ofNat 102, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 58, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 1131, lineCount := 39, prevRefArt := false, prevRefSub := false }
private theorem dup_510dce4973e39159_p6 : BrLaw.Evidencia.escanearParte dup_510dce4973e39159_s5 dup_510dce4973e39159_c6 = some (dup_510dce4973e39159_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem dup_510dce4973e39159_fim : BrLaw.Evidencia.finalizarScan dup_510dce4973e39159_s6 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem dup_510dce4973e39159 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_510dce4973e39159_evidencia .artigo [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_510dce4973e39159_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_510dce4973e39159_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_510dce4973e39159_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_510dce4973e39159_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_510dce4973e39159_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_510dce4973e39159_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_510dce4973e39159_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_510dce4973e39159_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_510dce4973e39159_fim (by decide +kernel)

end BrLaw.Achados.Nsr
