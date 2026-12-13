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

-- LO 367/2003 | nao_verificada | Inciso duplicado em Art. 204: I
def inc_dup_371617c13b783567_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2003-12-14;367", sourceId := 518092564763, snapshot := "txt/518092564763.txt", sha256 := "77cd6a8c5dbee81fb732eeb6cbf9d74b3bf8f9d92ff04fdad20b186a96afa35e", trechoExato := "I - Anualmente, pelo årgåo fazendårio, eom relac;:åo as atividades", inicio := 41796, fim := 41862, linhaInicio := 899, linhaFim := 899, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2003-12-14;367", sourceId := 518092564763, snapshot := "txt/518092564763.txt", sha256 := "77cd6a8c5dbee81fb732eeb6cbf9d74b3bf8f9d92ff04fdad20b186a96afa35e", trechoExato := "I - em nome da sociedade, quando esta estiver legalmente", inicio := 42467, fim := 42523, linhaInicio := 914, linhaFim := 914, ponteiroJson := "" }]
theorem inc_dup_371617c13b783567 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_371617c13b783567_evidencias (BrLaw.todosDuplicados [100, 200, 100] [100] = true) := by decide +kernel

-- LC 47/2019 | verificada_no_kernel | Inciso duplicado em Art. 39: I, II, III, IV
private def inc_dup_85418ffc499e202a_c0 : String := "I - preservar áreas florestadas e recuperação de áreas degradadas; \nII - compatibilizar as ocupações existentes com a conservação ambiental; \n"
private def inc_dup_85418ffc499e202a_c1 : String := "III - utilizar espécies vegetais para recuperação paisagística em áreas \ndegradadas, legalmente instituídas como faixa de proteção non aedificandi; \n"
private def inc_dup_85418ffc499e202a_c2 : String := "IV - Monitorar as ações e incentivar a participação popular no \nmonitoramento das áreas para conservação e preservação ambienta! \nSubseção III \n"
private def inc_dup_85418ffc499e202a_c3 : String := "Das Unidades de Conservação Municipais Propostas \nA criação de unidades de conservação municipais tem como Art.40. \nobjetivos: \n"
private def inc_dup_85418ffc499e202a_c4 : String := "I - conservar os principais atrativos turísticos que, por sua vez, são o \nmaior patrimônio natural do Município de Mercedes; \nII - promover o desenvolvimento sustentável; \n"
private def inc_dup_85418ffc499e202a_c5 : String := "III - implantar sistemas agroecológicos; \nIV - fomentar o turismo local, especialmente o ecoturismo; "
def inc_dup_85418ffc499e202a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "9f81d0f3ac4cedfbf125b1d35f9fba542350d767b052d9f268a714753fe89cc8", trechoExato := "", inicio := 23671, fim := 24507, linhaInicio := 479, linhaFim := 493, ponteiroJson := "", trechoPartes := [inc_dup_85418ffc499e202a_c0, inc_dup_85418ffc499e202a_c1, inc_dup_85418ffc499e202a_c2, inc_dup_85418ffc499e202a_c3, inc_dup_85418ffc499e202a_c4, inc_dup_85418ffc499e202a_c5] }
private def inc_dup_85418ffc499e202a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 142, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_85418ffc499e202a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_85418ffc499e202a_c0 = some (inc_dup_85418ffc499e202a_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_85418ffc499e202a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 291, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_85418ffc499e202a_p1 : BrLaw.Evidencia.escanearParte inc_dup_85418ffc499e202a_s0 inc_dup_85418ffc499e202a_c1 = some (inc_dup_85418ffc499e202a_s1, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_85418ffc499e202a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 435, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_85418ffc499e202a_p2 : BrLaw.Evidencia.escanearParte inc_dup_85418ffc499e202a_s1 inc_dup_85418ffc499e202a_c2 = some (inc_dup_85418ffc499e202a_s2, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_85418ffc499e202a_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 563, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_85418ffc499e202a_p3 : BrLaw.Evidencia.escanearParte inc_dup_85418ffc499e202a_s2 inc_dup_85418ffc499e202a_c3 = some (inc_dup_85418ffc499e202a_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_85418ffc499e202a_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 735, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_85418ffc499e202a_p4 : BrLaw.Evidencia.escanearParte inc_dup_85418ffc499e202a_s3 inc_dup_85418ffc499e202a_c4 = some (inc_dup_85418ffc499e202a_s4, [(.cabecalho .inciso 100 false, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_85418ffc499e202a_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 59, Char.ofNat 111, Char.ofNat 109, Char.ofNat 115, Char.ofNat 105, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 111, Char.ofNat 99, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 115, Char.ofNat 105, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 836, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_85418ffc499e202a_p5 : BrLaw.Evidencia.escanearParte inc_dup_85418ffc499e202a_s4 inc_dup_85418ffc499e202a_c5 = some (inc_dup_85418ffc499e202a_s5, [(.cabecalho .inciso 300 false, false)]) := by decide +kernel
private theorem inc_dup_85418ffc499e202a_fim : BrLaw.Evidencia.finalizarScan inc_dup_85418ffc499e202a_s5 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_85418ffc499e202a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_85418ffc499e202a_evidencia .inciso [100, 200, 300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_85418ffc499e202a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_85418ffc499e202a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_85418ffc499e202a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_85418ffc499e202a_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_85418ffc499e202a_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_85418ffc499e202a_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_85418ffc499e202a_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_85418ffc499e202a_fim (by decide +kernel)

-- LO 226/1998 | nao_verificada | Inciso duplicado em Art. 10: II, III
def inc_dup_9386ec8ba4f7f0ea_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:1998-07-07;226", sourceId := 277382972909, snapshot := "txt/277382972909.txt", sha256 := "088ef050b2824ad6350269a855aa5a15534182ee610df7af99fdaf6a99b0ea0d", trechoExato := "II - superior, em cursa de Licenciatura de gradu3y3o plena, corn habilital;30", inicio := 4127, fim := 4204, linhaInicio := 97, linhaFim := 97, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:1998-07-07;226", sourceId := 277382972909, snapshot := "txt/277382972909.txt", sha256 := "088ef050b2824ad6350269a855aa5a15534182ee610df7af99fdaf6a99b0ea0d", trechoExato := "II - cargo e a vaga no quadro correspondente ao conjunto dos devercs,", inicio := 5138, fim := 5207, linhaInicio := 113, linhaFim := 113, ponteiroJson := "" }]
theorem inc_dup_9386ec8ba4f7f0ea : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_9386ec8ba4f7f0ea_evidencias (BrLaw.todosDuplicados [200, 300, 200, 300, 400] [200, 300] = true) := by decide +kernel

end BrLaw.Achados.Mer
