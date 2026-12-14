import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- DL 67/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 10: XXI seguido de XXIII
def salto_inc_00b159f72f66fd72_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2022-08-17;67", sourceId := 347, snapshot := "txt/347.txt", sha256 := "7274fe74ad146b7115e9d221d7f92c084caa192a38234f80157e643253edcd2d", trechoExato := "XXI - Silvio César Sampaio;\n)LYII - Simone Damasceno Gomes;\nXXIII - Vladimir Pavan l\\{argarido.", inicio := 2479, fim := 2574, linhaInicio := 55, linhaFim := 57, ponteiroJson := "" }
theorem salto_inc_00b159f72f66fd72 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_00b159f72f66fd72_evidencia .inciso 2100 2300 := by decide +kernel

-- RES 59/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 12: III seguido de V
private def salto_inc_2aa8fc66eaa326d3_c0 : String := "III - declaraqdes corn as segr.rintes infbnnac6es:\n         a) a inexistdncia de firto impeclitir.o para licitrrr or.r conrratar corrr ?'l Adrninistragrro Piblica;\n"
private def salto_inc_2aa8fc66eaa326d3_c1 : String := "       b) o encluadratnet:to na condiqiio de microempresa e empresa de pecl-reno porte, nos\ntetmos da Lei Complementar 1r\" 123, de 200(r, cluanclo couber;\n"
private def salto_inc_2aa8fc66eaa326d3_c2 : String := "         c) o pleno conhecimctlto c a aceitagiio clas rcgras e das condiqdcs eerzris cla contrztitgrio,\ncollst?ultes clo proceclin-)ellto;\n\n"
private def salto_inc_2aa8fc66eaa326d3_c3 : String := "         cl) o ctrrnpriurcntr> clas exis6ncias clc: resen-a cle cargc>s para pessoa cor:r clet-rci,incia e parir\n"
private def salto_inc_2aa8fc66eaa326d3_c4 : String := "reabilitaclo cla Prcvicidncia Social, cle clue trata o art.93 cla Lci n\" 8.213, cle 24 clc iulho c\"lc 1991, sc\ncoubcr; c\n"
private def salto_inc_2aa8fc66eaa326d3_c5 : String := "         e) o cumprimerlto clo disposto no inciso VI do art. (r8 da Lei n\" 1,4.1,33,de2021.\n\n        I\\,'- razao da escolha clo contrzrtado; e\n        V - atzr de habilitacilo."
def salto_inc_2aa8fc66eaa326d3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2025-12-19;59", sourceId := 501, snapshot := "txt/501.txt", sha256 := "b9e4fd5752e4d1df4ba8240aabc8f1bafa4ef158ef867f89428ec80a98e48c38", trechoExato := "", inicio := 16497, fim := 17366, linhaInicio := 268, linhaFim := 281, ponteiroJson := "", trechoPartes := [salto_inc_2aa8fc66eaa326d3_c0, salto_inc_2aa8fc66eaa326d3_c1, salto_inc_2aa8fc66eaa326d3_c2, salto_inc_2aa8fc66eaa326d3_c3, salto_inc_2aa8fc66eaa326d3_c4, salto_inc_2aa8fc66eaa326d3_c5] }
private def salto_inc_2aa8fc66eaa326d3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 164, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2aa8fc66eaa326d3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_2aa8fc66eaa326d3_c0 = some (salto_inc_2aa8fc66eaa326d3_s0, [(.cabecalho .inciso 300 false, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def salto_inc_2aa8fc66eaa326d3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 319, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2aa8fc66eaa326d3_p1 : BrLaw.Evidencia.escanearParte salto_inc_2aa8fc66eaa326d3_s0 salto_inc_2aa8fc66eaa326d3_c1 = some (salto_inc_2aa8fc66eaa326d3_s1, [(.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2aa8fc66eaa326d3_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 459, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2aa8fc66eaa326d3_p2 : BrLaw.Evidencia.escanearParte salto_inc_2aa8fc66eaa326d3_s1 salto_inc_2aa8fc66eaa326d3_c2 = some (salto_inc_2aa8fc66eaa326d3_s2, [(.cabecalho .alinea 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2aa8fc66eaa326d3_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 572, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2aa8fc66eaa326d3_p3 : BrLaw.Evidencia.escanearParte salto_inc_2aa8fc66eaa326d3_s2 salto_inc_2aa8fc66eaa326d3_c3 = some (salto_inc_2aa8fc66eaa326d3_s3, [(.texto, false)]) := by decide +kernel
private def salto_inc_2aa8fc66eaa326d3_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 693, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2aa8fc66eaa326d3_p4 : BrLaw.Evidencia.escanearParte salto_inc_2aa8fc66eaa326d3_s3 salto_inc_2aa8fc66eaa326d3_c4 = some (salto_inc_2aa8fc66eaa326d3_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2aa8fc66eaa326d3_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 108, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 122, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 869, lineCount := 13, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_2aa8fc66eaa326d3_p5 : BrLaw.Evidencia.escanearParte salto_inc_2aa8fc66eaa326d3_s4 salto_inc_2aa8fc66eaa326d3_c5 = some (salto_inc_2aa8fc66eaa326d3_s5, [(.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_2aa8fc66eaa326d3_fim : BrLaw.Evidencia.finalizarScan salto_inc_2aa8fc66eaa326d3_s5 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_2aa8fc66eaa326d3 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2aa8fc66eaa326d3_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2aa8fc66eaa326d3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2aa8fc66eaa326d3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2aa8fc66eaa326d3_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2aa8fc66eaa326d3_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2aa8fc66eaa326d3_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2aa8fc66eaa326d3_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_2aa8fc66eaa326d3_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_2aa8fc66eaa326d3_fim (by decide +kernel)

-- RES 52/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 16: III seguido de V
private def salto_inc_4c913ae7f889395b_c0 : String := "III - integtar os sewigos pfblicos is ferramentas de notif,cagio aos usu6d.os, e de emissio\nde documentos para pigamento digital, quando aplic6veis;\n"
private def salto_inc_4c913ae7f889395b_c1 : String := "        tV - eliminat, inclusive pot meio da interoperabilidade de dados, as exigdncias\ndesnecessidas ao usu6do quarito i apresentagio de informag5es e de documentos comprobat5dos\n"
private def salto_inc_4c913ae7f889395b_c2 : String := "prescindiveis;\n\n\n\n\n         Rua Pernambuco 1843 - Centro - CEP 85810-021 - cascavel - Parand Fone (45) 3321-8812\n"
private def salto_inc_4c913ae7f889395b_c3 : String := "       Fax (45) 3321-8881 - www.camaracascavel.pr.gov.br - E-mail: cecd@camaracascavel.pr.gov.br\n\x0c      ([&m$r$ Nluntrtsx[ be &xxcs$e[\n                                ESTADL) Dc) PAR.AnTA\n\n"
private def salto_inc_4c913ae7f889395b_c4 : String := "        V - eliminar a\" rephcaLglo de tegistros de dados, exceto pot ruz6es de desempenho ou de"
def salto_inc_4c913ae7f889395b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2025-05-28;52", sourceId := 479, snapshot := "txt/479.txt", sha256 := "d893679b70c53c0a2b0ab2c7d2be812b7e562f75e85ebbbaeafd3608f2f10524", trechoExato := "", inicio := 18448, fim := 19174, linhaInicio := 295, linhaFim := 309, ponteiroJson := "", trechoPartes := [salto_inc_4c913ae7f889395b_c0, salto_inc_4c913ae7f889395b_c1, salto_inc_4c913ae7f889395b_c2, salto_inc_4c913ae7f889395b_c3, salto_inc_4c913ae7f889395b_c4] }
private def salto_inc_4c913ae7f889395b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 149, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4c913ae7f889395b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_4c913ae7f889395b_c0 = some (salto_inc_4c913ae7f889395b_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4c913ae7f889395b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 329, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4c913ae7f889395b_p1 : BrLaw.Evidencia.escanearParte salto_inc_4c913ae7f889395b_s0 salto_inc_4c913ae7f889395b_c1 = some (salto_inc_4c913ae7f889395b_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4c913ae7f889395b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 442, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4c913ae7f889395b_p2 : BrLaw.Evidencia.escanearParte salto_inc_4c913ae7f889395b_s1 salto_inc_4c913ae7f889395b_c2 = some (salto_inc_4c913ae7f889395b_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4c913ae7f889395b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 631, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4c913ae7f889395b_p3 : BrLaw.Evidencia.escanearParte salto_inc_4c913ae7f889395b_s2 salto_inc_4c913ae7f889395b_c3 = some (salto_inc_4c913ae7f889395b_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4c913ae7f889395b_f4 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 54, Char.ofNat 122, Char.ofNat 117, Char.ofNat 114, Char.ofNat 32, Char.ofNat 116, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 99, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 103, Char.ofNat 76, Char.ofNat 97, Char.ofNat 99, Char.ofNat 104, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 34, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 105, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_4c913ae7f889395b_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_4c913ae7f889395b_f4 :: salto_inc_4c913ae7f889395b_s3.curFragsRev, charCount := 726, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4c913ae7f889395b_p4 : BrLaw.Evidencia.escanearParte salto_inc_4c913ae7f889395b_s3 salto_inc_4c913ae7f889395b_c4 = some (salto_inc_4c913ae7f889395b_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_4c913ae7f889395b_s3) (p := salto_inc_4c913ae7f889395b_c4) (frag := salto_inc_4c913ae7f889395b_f4) (n := 95) (by decide +kernel) rfl (by decide)
private theorem salto_inc_4c913ae7f889395b_fim : BrLaw.Evidencia.finalizarScan salto_inc_4c913ae7f889395b_s4 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_4c913ae7f889395b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_4c913ae7f889395b_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4c913ae7f889395b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4c913ae7f889395b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4c913ae7f889395b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4c913ae7f889395b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4c913ae7f889395b_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_4c913ae7f889395b_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_4c913ae7f889395b_fim (by decide +kernel)

-- RES 1/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: V seguido de VII
def salto_inc_da81ed03e10b496f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2015-02-05;1", sourceId := 37, snapshot := "txt/37.txt", sha256 := "87dcc245a500dadae63718ecf1b90b79e4c3b9e30ee7c5881831f336fc3c7bfe", trechoExato := "V - UNIDADE DE CONTROLE INTERNO.\n\n    VI-PRIMEIRO SECRETÁRIO.\n                a. Gabinete da Primeira Secretaria;\n\n    VII - VEREADORES.", inicio := 3845, fim := 3981, linhaInicio := 84, linhaFim := 89, ponteiroJson := "" }
theorem salto_inc_da81ed03e10b496f : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_da81ed03e10b496f_evidencia .inciso 500 700 := by decide +kernel

end BrLaw.Achados.Cac
