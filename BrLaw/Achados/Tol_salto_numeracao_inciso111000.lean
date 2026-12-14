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

-- LO 2257/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: I seguido de IV
private def salto_inc_7fecb2a2e3245c85_c0 : String := "I - os objetivos estratégicos coerentes com os princípios e as\ndiretrizes da Política Municipal de M obilidade Urbana;\n\nIH - as metas de curto, médio e longo prazos;\n\n"
private def salto_inc_7fecb2a2e3245c85_c1 : String := "SAE: MUNICIPIO DE TOLEDO\nEL Ea ;\nJus Estado do Paraná\nHI - os indicadores de desempenho e de monitoramento do sistema\nde mobilidade urbana de transporte público;\n"
private def salto_inc_7fecb2a2e3245c85_c2 : String := "IV - ações e medidas para alcançar as diretrizes estabelecidas pela"
def salto_inc_7fecb2a2e3245c85_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-04-25;2257", sourceId := 1184, snapshot := "txt/1184.txt", sha256 := "03ea22cd6ffd1fb6fc5f3f48f75885e3801430d275449ce52e65d6a1fbb92410", trechoExato := "", inicio := 3853, fim := 4249, linhaInicio := 108, linhaFim := 118, ponteiroJson := "", trechoPartes := [salto_inc_7fecb2a2e3245c85_c0, salto_inc_7fecb2a2e3245c85_c1, salto_inc_7fecb2a2e3245c85_c2] }
private def salto_inc_7fecb2a2e3245c85_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 167, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7fecb2a2e3245c85_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_7fecb2a2e3245c85_c0 = some (salto_inc_7fecb2a2e3245c85_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_7fecb2a2e3245c85_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 329, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7fecb2a2e3245c85_p1 : BrLaw.Evidencia.escanearParte salto_inc_7fecb2a2e3245c85_s0 salto_inc_7fecb2a2e3245c85_c1 = some (salto_inc_7fecb2a2e3245c85_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_7fecb2a2e3245c85_f2 : List Char := [Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 99, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_7fecb2a2e3245c85_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_7fecb2a2e3245c85_f2 :: salto_inc_7fecb2a2e3245c85_s1.curFragsRev, charCount := 396, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_7fecb2a2e3245c85_p2 : BrLaw.Evidencia.escanearParte salto_inc_7fecb2a2e3245c85_s1 salto_inc_7fecb2a2e3245c85_c2 = some (salto_inc_7fecb2a2e3245c85_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_7fecb2a2e3245c85_s1) (p := salto_inc_7fecb2a2e3245c85_c2) (frag := salto_inc_7fecb2a2e3245c85_f2) (n := 67) (by decide +kernel) rfl (by decide)
private theorem salto_inc_7fecb2a2e3245c85_fim : BrLaw.Evidencia.finalizarScan salto_inc_7fecb2a2e3245c85_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_7fecb2a2e3245c85 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_7fecb2a2e3245c85_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7fecb2a2e3245c85_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7fecb2a2e3245c85_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_7fecb2a2e3245c85_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_7fecb2a2e3245c85_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_7fecb2a2e3245c85_fim (by decide +kernel)

-- LO 120/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_ceaa1d3d16f6baaa_c0 : String := "II — a estrutura e organização dos orçamentos;\n\nHI — as diretrizes gerais para a elaboração dos orçamentos do\nMunicípio;\n\n"
private def salto_inc_ceaa1d3d16f6baaa_c1 : String := "IV — as diretrizes gerais para a execução dos orçamentos;"
def salto_inc_ceaa1d3d16f6baaa_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2014-09-19;120", sourceId := 297, snapshot := "txt/297.txt", sha256 := "f1bc5aa267dbaeb61a70dba2c108879e07b8f6091a29d1d77c4a714e11803993", trechoExato := "", inicio := 1023, fim := 1202, linhaInicio := 31, linhaFim := 36, ponteiroJson := "", trechoPartes := [salto_inc_ceaa1d3d16f6baaa_c0, salto_inc_ceaa1d3d16f6baaa_c1] }
private def salto_inc_ceaa1d3d16f6baaa_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 122, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ceaa1d3d16f6baaa_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_ceaa1d3d16f6baaa_c0 = some (salto_inc_ceaa1d3d16f6baaa_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ceaa1d3d16f6baaa_f1 : List Char := [Char.ofNat 59, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 231, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_ceaa1d3d16f6baaa_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_ceaa1d3d16f6baaa_f1 :: salto_inc_ceaa1d3d16f6baaa_s0.curFragsRev, charCount := 179, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ceaa1d3d16f6baaa_p1 : BrLaw.Evidencia.escanearParte salto_inc_ceaa1d3d16f6baaa_s0 salto_inc_ceaa1d3d16f6baaa_c1 = some (salto_inc_ceaa1d3d16f6baaa_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_ceaa1d3d16f6baaa_s0) (p := salto_inc_ceaa1d3d16f6baaa_c1) (frag := salto_inc_ceaa1d3d16f6baaa_f1) (n := 57) (by decide +kernel) rfl (by decide)
private theorem salto_inc_ceaa1d3d16f6baaa_fim : BrLaw.Evidencia.finalizarScan salto_inc_ceaa1d3d16f6baaa_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_ceaa1d3d16f6baaa : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ceaa1d3d16f6baaa_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ceaa1d3d16f6baaa_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ceaa1d3d16f6baaa_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_ceaa1d3d16f6baaa_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_ceaa1d3d16f6baaa_fim (by decide +kernel)

-- LO 2249/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: XIII seguido de XVI
private def salto_inc_ecbea73c9cf7edf6_c0 : String := "XIII – elaborar, aprovar e alterar seu regimento interno;\n               XIV − receber petições, denúncias, reclamações, representações ou notícias de\n"
private def salto_inc_ecbea73c9cf7edf6_c1 : String := "qualquer pessoa por desrespeito aos direitos assegurados às pessoas idosas, protegendo o\nsigilo das informações, emitindo parecer e encaminhando-os aos órgãos competentes para\n"
private def salto_inc_ecbea73c9cf7edf6_c2 : String := "adoção das medidas cabíveis;\n               XV − convocar a Conferência Municipal dos Direitos da Pessoa Idosa e\nestabelecer normas de funcionamento em regimento próprio;\n"
private def salto_inc_ecbea73c9cf7edf6_c3 : String := "               XVI – prestar orientações quanto à legalização e à documentação necessária"
def salto_inc_ecbea73c9cf7edf6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-11-30;2249", sourceId := 1114, snapshot := "txt/1114.txt", sha256 := "d99b1182fa91054bc16b9ad4966bd91b0fb6c6c2867f3ec7de6cef7de2010e34", trechoExato := "", inicio := 3978, fim := 4565, linhaInicio := 68, linhaFim := 75, ponteiroJson := "", trechoPartes := [salto_inc_ecbea73c9cf7edf6_c0, salto_inc_ecbea73c9cf7edf6_c1, salto_inc_ecbea73c9cf7edf6_c2, salto_inc_ecbea73c9cf7edf6_c3] }
private def salto_inc_ecbea73c9cf7edf6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecbea73c9cf7edf6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_ecbea73c9cf7edf6_c0 = some (salto_inc_ecbea73c9cf7edf6_s0, [(.cabecalho .inciso 1300 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ecbea73c9cf7edf6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 327, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecbea73c9cf7edf6_p1 : BrLaw.Evidencia.escanearParte salto_inc_ecbea73c9cf7edf6_s0 salto_inc_ecbea73c9cf7edf6_c1 = some (salto_inc_ecbea73c9cf7edf6_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ecbea73c9cf7edf6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 498, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecbea73c9cf7edf6_p2 : BrLaw.Evidencia.escanearParte salto_inc_ecbea73c9cf7edf6_s1 salto_inc_ecbea73c9cf7edf6_c2 = some (salto_inc_ecbea73c9cf7edf6_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ecbea73c9cf7edf6_f3 : List Char := [Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_ecbea73c9cf7edf6_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_ecbea73c9cf7edf6_f3 :: salto_inc_ecbea73c9cf7edf6_s2.curFragsRev, charCount := 587, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecbea73c9cf7edf6_p3 : BrLaw.Evidencia.escanearParte salto_inc_ecbea73c9cf7edf6_s2 salto_inc_ecbea73c9cf7edf6_c3 = some (salto_inc_ecbea73c9cf7edf6_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_ecbea73c9cf7edf6_s2) (p := salto_inc_ecbea73c9cf7edf6_c3) (frag := salto_inc_ecbea73c9cf7edf6_f3) (n := 89) (by decide +kernel) rfl (by decide)
private theorem salto_inc_ecbea73c9cf7edf6_fim : BrLaw.Evidencia.finalizarScan salto_inc_ecbea73c9cf7edf6_s3 = some (.cabecalho .inciso 1600 false, false) := by decide +kernel
theorem salto_inc_ecbea73c9cf7edf6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ecbea73c9cf7edf6_evidencia .inciso 1300 1600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecbea73c9cf7edf6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecbea73c9cf7edf6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecbea73c9cf7edf6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecbea73c9cf7edf6_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_ecbea73c9cf7edf6_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_ecbea73c9cf7edf6_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: I seguido de IV
def salto_inc_fc3f197ce8f657e7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "I — Lei do Novo Sistema Viário Urbano do Município de Toledo;\n\nHI — Lei do Zoneamento do Uso e da Ocupação do Solo Urbano;\n\nIV — Lei do Parcelamento do Solo Urbano;", inicio := 1939, fim := 2103, linhaInicio := 42, linhaFim := 46, ponteiroJson := "" }
theorem salto_inc_fc3f197ce8f657e7 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_fc3f197ce8f657e7_evidencia .inciso 100 400 := by decide +kernel

end BrLaw.Achados.Tol
