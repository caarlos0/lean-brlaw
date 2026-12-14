import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1498/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 28: II seguido de IV
private def salto_inc_6d1fc5fd347f28a0_c0 : String := "II - analisar, sob o ponto de vista jurídico, os processos e consultas que lhe sejam\nsubmetidos pelo Presidente do CISCOPAR, emitindo parecer a respeito;\n\n"
private def salto_inc_6d1fc5fd347f28a0_c1 : String := "HI - realizar estudos sobre a legislação federal, estadual e municipal, cientificando o\nPresidente e demais órgãos, quando se tratar de assunto de interesse do CISCOPAR;\n\n"
private def salto_inc_6d1fc5fd347f28a0_c2 : String := "IV - prestar assistência jurídica necessária nos atos praticados pelo Presidente,"
def salto_inc_6d1fc5fd347f28a0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2018-05-08;1498", sourceId := 207879947734, snapshot := "txt/207879947734.txt", sha256 := "3b02bb0047b870d6e3011847a52fb962d4bf451441e9f3ff7ec682f342b6553a", trechoExato := "", inicio := 35929, fim := 36336, linhaInicio := 837, linhaFim := 843, ponteiroJson := "", trechoPartes := [salto_inc_6d1fc5fd347f28a0_c0, salto_inc_6d1fc5fd347f28a0_c1, salto_inc_6d1fc5fd347f28a0_c2] }
private def salto_inc_6d1fc5fd347f28a0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_6d1fc5fd347f28a0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_6d1fc5fd347f28a0_c0 = some (salto_inc_6d1fc5fd347f28a0_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_6d1fc5fd347f28a0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 326, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_6d1fc5fd347f28a0_p1 : BrLaw.Evidencia.escanearParte salto_inc_6d1fc5fd347f28a0_s0 salto_inc_6d1fc5fd347f28a0_c1 = some (salto_inc_6d1fc5fd347f28a0_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_6d1fc5fd347f28a0_f2 : List Char := [Char.ofNat 44, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 237, Char.ofNat 114, Char.ofNat 117, Char.ofNat 106, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_6d1fc5fd347f28a0_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_6d1fc5fd347f28a0_f2 :: salto_inc_6d1fc5fd347f28a0_s1.curFragsRev, charCount := 407, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_6d1fc5fd347f28a0_p2 : BrLaw.Evidencia.escanearParte salto_inc_6d1fc5fd347f28a0_s1 salto_inc_6d1fc5fd347f28a0_c2 = some (salto_inc_6d1fc5fd347f28a0_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_6d1fc5fd347f28a0_s1) (p := salto_inc_6d1fc5fd347f28a0_c2) (frag := salto_inc_6d1fc5fd347f28a0_f2) (n := 81) (by decide +kernel) rfl (by decide)
private theorem salto_inc_6d1fc5fd347f28a0_fim : BrLaw.Evidencia.finalizarScan salto_inc_6d1fc5fd347f28a0_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_6d1fc5fd347f28a0 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_6d1fc5fd347f28a0_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_6d1fc5fd347f28a0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_6d1fc5fd347f28a0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_6d1fc5fd347f28a0_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_6d1fc5fd347f28a0_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_6d1fc5fd347f28a0_fim (by decide +kernel)

-- LO 1203/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de IV
def salto_inc_9b2bb8e80980f074_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2013-03-01;1203", sourceId := 1099198294492, snapshot := "txt/1099198294492.txt", sha256 := "704a63647eaf746d3947280d6ca558fee28e85a440d699cbe74fe0302ee13253", trechoExato := "I - manicure e pedicure;\n\n      11 - corte de cabelo e penteados;\n\n      111 - depilaçM;\n\n\n      IV - massagem relaxante;", inicio := 1315, fim := 1436, linhaInicio := 31, linhaFim := 38, ponteiroJson := "" }
theorem salto_inc_9b2bb8e80980f074 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9b2bb8e80980f074_evidencia .inciso 100 400 := by decide +kernel

end BrLaw.Achados.Mer
