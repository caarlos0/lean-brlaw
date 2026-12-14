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

-- LC 47/2019 | verificada_no_kernel | Inciso duplicado em Art. 166: I
def inc_dup_1654331e5ff10092_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "f372f2ea63cab5f24359901e2481f8c4574b58fe9eab1f234cfe10232972d963", trechoExato := "I -         ordinariamente a cada por ocasião da Conferência Nacional das\nCidades;\n       I-         extraordinariamente, quando convocadas.", inicio := 139002, fim := 139142, linhaInicio := 2585, linhaFim := 2587, ponteiroJson := "" }
theorem inc_dup_1654331e5ff10092 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1654331e5ff10092_evidencia .inciso [100] := by decide +kernel

-- LC 52/2019 | verificada_no_kernel | Inciso duplicado em Art. 88: V
def inc_dup_ab9a003b29d12959_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;52", sourceId := 534137720587, snapshot := "txt/534137720587.txt", sha256 := "2774098fe0981fd91e6715a303ad111456904836eeaa3a3027a4ee26b92388da", trechoExato := "V- de 76 a 100 vagas = 4 (quatro) vagas para PCD;\nV- de 101 a 150 vagas = 5 (cinco) vagas para PCD;", inicio := 53182, fim := 53281, linhaInicio := 1353, linhaFim := 1354, ponteiroJson := "" }
theorem inc_dup_ab9a003b29d12959 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_ab9a003b29d12959_evidencia .inciso [500] := by decide +kernel

-- LO 1545/2019 | nao_verificada | Inciso duplicado em Art. 1: IV, V, VI, VII
def inc_dup_b6758068215f4162_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-03-26;1545", sourceId := 907656510284, snapshot := "txt/907656510284.txt", sha256 := "1aa7db5b1b0be826242f5883542a4f270db696ab5537c01dfd184b6fbf4d0d18", trechoExato := "IV — Departamento de Pronto Atendimento.” (NR)", inicio := 519, fim := 565, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-03-26;1545", sourceId := 907656510284, snapshot := "txt/907656510284.txt", sha256 := "1aa7db5b1b0be826242f5883542a4f270db696ab5537c01dfd184b6fbf4d0d18", trechoExato := "IV - garantir a qualidade do atendimento dos casos de urgência e emergência,", inicio := 1224, fim := 1300, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-03-26;1545", sourceId := 907656510284, snapshot := "txt/907656510284.txt", sha256 := "1aa7db5b1b0be826242f5883542a4f270db696ab5537c01dfd184b6fbf4d0d18", trechoExato := "IV — promover as ações visando incentivar o uso de tecnologia adequada ao", inicio := 4493, fim := 4566, linhaInicio := 109, linhaFim := 109, ponteiroJson := "" }]
theorem inc_dup_b6758068215f4162 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_b6758068215f4162_evidencias (BrLaw.todosDuplicados [400, 400, 500, 600, 700, 800, 900, 1000, 1100, 1300, 1400, 1500, 1600, 1800, 1900, 2000, 400, 500, 600, 700] [400, 500, 600, 700] = true) := by decide +kernel

-- RI 1/2026 | verificada_no_kernel | Inciso duplicado em Art. 49: II
private def inc_dup_cfdeff78e4a142b5_c0 : String := "II – SAÚDE:\n\na) organização do Sistema Único de Saúde (SUS) no Município e parcerias com entidades filantrópicas e\nprivadas na área da saúde;\n\n"
private def inc_dup_cfdeff78e4a142b5_c1 : String := "b) vigilância sanitária, epidemiológica, nutricional e ambiental;\n\nc) assistência farmacêutica, saúde mental, saúde da família e programas de imunização;\n\n"
private def inc_dup_cfdeff78e4a142b5_c2 : String := "d) saneamento básico, drenagem urbana e higiene pública como fatores determinantes de saúde.\n\nII – ASSISTÊNCIA SOCIAL:"
def inc_dup_cfdeff78e4a142b5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:regimento.interno:2026-06-15;1", sourceId := 1475, snapshot := "txt/1475.txt", sha256 := "b5af58ce8348a1ce313425b8285d254d1a6954840b40a579aff15979182808b4", trechoExato := "", inicio := 55630, fim := 56046, linhaInicio := 1105, linhaFim := 1116, ponteiroJson := "", trechoPartes := [inc_dup_cfdeff78e4a142b5_c0, inc_dup_cfdeff78e4a142b5_c1, inc_dup_cfdeff78e4a142b5_c2] }
private def inc_dup_cfdeff78e4a142b5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 143, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_cfdeff78e4a142b5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_cfdeff78e4a142b5_c0 = some (inc_dup_cfdeff78e4a142b5_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_cfdeff78e4a142b5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 298, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_cfdeff78e4a142b5_p1 : BrLaw.Evidencia.escanearParte inc_dup_cfdeff78e4a142b5_s0 inc_dup_cfdeff78e4a142b5_c1 = some (inc_dup_cfdeff78e4a142b5_s1, [(.cabecalho .alinea 200 false, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_cfdeff78e4a142b5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 76, Char.ofNat 65, Char.ofNat 73, Char.ofNat 67, Char.ofNat 79, Char.ofNat 83, Char.ofNat 32, Char.ofNat 65, Char.ofNat 73, Char.ofNat 67, Char.ofNat 78, Char.ofNat 202, Char.ofNat 84, Char.ofNat 83, Char.ofNat 73, Char.ofNat 83, Char.ofNat 83, Char.ofNat 65, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 416, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_cfdeff78e4a142b5_p2 : BrLaw.Evidencia.escanearParte inc_dup_cfdeff78e4a142b5_s1 inc_dup_cfdeff78e4a142b5_c2 = some (inc_dup_cfdeff78e4a142b5_s2, [(.cabecalho .alinea 400 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_cfdeff78e4a142b5_fim : BrLaw.Evidencia.finalizarScan inc_dup_cfdeff78e4a142b5_s2 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_cfdeff78e4a142b5 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_cfdeff78e4a142b5_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_cfdeff78e4a142b5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_cfdeff78e4a142b5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_cfdeff78e4a142b5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_cfdeff78e4a142b5_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_cfdeff78e4a142b5_fim (by decide +kernel)

end BrLaw.Achados.Mer
