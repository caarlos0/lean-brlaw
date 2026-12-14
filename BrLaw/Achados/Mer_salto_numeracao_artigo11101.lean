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

-- LC 52/2019 | verificada_no_kernel | Salto na numeração de artigos: Art. 74 seguido de Art. 76
private def salto_art_e4c0070fff88a1ec_c0 : String := "Art. 74. No caso de emprego de rampas, em substituição às escadas da\nedificação, aplicam-se as mesmas exigências relativas ao dimensionamento fixadas\npara as escadas.\n\n"
private def salto_art_e4c0070fff88a1ec_c1 : String := "81º As rampas poderão apresentar inclinação máxima de 22% (vinte e dois\npor cento) para uso de veículos e de 8,33% (oito e trinta e três por cento) para uso\nde pedestres.\n\n"
private def salto_art_e4c0070fff88a1ec_c2 : String := "82º Se a inclinação das rampas exceder a 6% (seis por cento) o piso deverá\nser revestido com material antiderrapante.\n\n"
private def salto_art_e4c0070fff88a1ec_c3 : String := "Rua Dr. Oswaldo Cruz, 555 - Fone/Faz (45) 3256-8000 - CEP 85.998-000 - Mercedes - PR.\ne-mail: mercedes (Qmercedes.pr.gov.br - CNPJ 95.719.373/0001-23\nwww.mercedes.pr.gov.br\n\n"
private def salto_art_e4c0070fff88a1ec_c4 : String := "Município de Mercedes\nEstado do Paraná\n\n83º As rampas de acesso para veículos deverão ter seu início, no mínimo,\n"
private def salto_art_e4c0070fff88a1ec_c5 : String := "3,50m (três metros e cinquenta centímetros) do alinhamento predial, no caso de\n\nhabitação coletiva ou comercial e 1,50m (um metro e cinquenta centímetros) no caso\n"
private def salto_art_e4c0070fff88a1ec_c6 : String := "de habitação unifamiliar.\n\n84º A fim de permitir o acesso, circulação e utilização por pessoas\nportadoras de deficiência, os logradouros públicos e edificações, exceto aquelas\n"
private def salto_art_e4c0070fff88a1ec_c7 : String := "destinadas à habitação de caráter permanente unifamiliar e multifamiliar, deverão\n\nseguir as orientações previstas em regulamento, obedecendo a NBR 9050/2015 da\nABNT.\n\n"
private def salto_art_e4c0070fff88a1ec_c8 : String := "85º As escadas e rampas deverão observar todas as exigências da\nlegislação pertinente do Corpo de Bombeiros, diferenciadas em função do número\nde pavimentos da edificação.\n\n"
private def salto_art_e4c0070fff88a1ec_c9 : String := "RO Art. 75. A existência de escada ou esteira rolante não dispensa, nem\n; substitui qualquer escada ou elevador exigido pela legislação.\n\nSEÇÃO VII\n"
private def salto_art_e4c0070fff88a1ec_c10 : String := "DOS PÉS-DIREITOS, SOBRELOJAS E MEZANINO OU JIRAU\n\nArt. 76. As edificações em geral deverão ter pé-direito mínimo de:"
def salto_art_e4c0070fff88a1ec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;52", sourceId := 534137720587, snapshot := "txt/534137720587.txt", sha256 := "2774098fe0981fd91e6715a303ad111456904836eeaa3a3027a4ee26b92388da", trechoExato := "", inicio := 44306, fim := 45996, linhaInicio := 1119, linhaFim := 1160, ponteiroJson := "", trechoPartes := [salto_art_e4c0070fff88a1ec_c0, salto_art_e4c0070fff88a1ec_c1, salto_art_e4c0070fff88a1ec_c2, salto_art_e4c0070fff88a1ec_c3, salto_art_e4c0070fff88a1ec_c4, salto_art_e4c0070fff88a1ec_c5, salto_art_e4c0070fff88a1ec_c6, salto_art_e4c0070fff88a1ec_c7, salto_art_e4c0070fff88a1ec_c8, salto_art_e4c0070fff88a1ec_c9, salto_art_e4c0070fff88a1ec_c10] }
private def salto_art_e4c0070fff88a1ec_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 168, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_e4c0070fff88a1ec_c0 = some (salto_art_e4c0070fff88a1ec_s0, [(.cabecalho .artigo 7400 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 340, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p1 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s0 salto_art_e4c0070fff88a1ec_c1 = some (salto_art_e4c0070fff88a1ec_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 459, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p2 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s1 salto_art_e4c0070fff88a1ec_c2 = some (salto_art_e4c0070fff88a1ec_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 633, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p3 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s2 salto_art_e4c0070fff88a1ec_c3 = some (salto_art_e4c0070fff88a1ec_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 746, lineCount := 19, prevRefArt := true, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p4 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s3 salto_art_e4c0070fff88a1ec_c4 = some (salto_art_e4c0070fff88a1ec_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 909, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p5 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s4 salto_art_e4c0070fff88a1ec_c5 = some (salto_art_e4c0070fff88a1ec_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1085, lineCount := 26, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p6 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s5 salto_art_e4c0070fff88a1ec_c6 = some (salto_art_e4c0070fff88a1ec_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1253, lineCount := 31, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p7 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s6 salto_art_e4c0070fff88a1ec_c7 = some (salto_art_e4c0070fff88a1ec_s7, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1426, lineCount := 35, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p8 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s7 salto_art_e4c0070fff88a1ec_c8 = some (salto_art_e4c0070fff88a1ec_s8, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1574, lineCount := 39, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p9 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s8 salto_art_e4c0070fff88a1ec_c9 = some (salto_art_e4c0070fff88a1ec_s9, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_e4c0070fff88a1ec_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 105, Char.ofNat 110, Char.ofNat 237, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 45, Char.ofNat 233, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 46, Char.ofNat 54, Char.ofNat 55, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 1690, lineCount := 41, prevRefArt := false, prevRefSub := false }
private theorem salto_art_e4c0070fff88a1ec_p10 : BrLaw.Evidencia.escanearParte salto_art_e4c0070fff88a1ec_s9 salto_art_e4c0070fff88a1ec_c10 = some (salto_art_e4c0070fff88a1ec_s10, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_e4c0070fff88a1ec_fim : BrLaw.Evidencia.finalizarScan salto_art_e4c0070fff88a1ec_s10 = some (.cabecalho .artigo 7600 false, false) := by decide +kernel
theorem salto_art_e4c0070fff88a1ec : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_e4c0070fff88a1ec_evidencia .artigo 7400 7600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_e4c0070fff88a1ec_p10 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_e4c0070fff88a1ec_s10))))))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_e4c0070fff88a1ec_fim (by decide +kernel)

end BrLaw.Achados.Mer
