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

-- LC 49/2019 | nao_verificada | Alínea duplicada em Art. 43, inciso V: a), b), d), e), f)
def ali_dup_45dd7ed15e1a1c2c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "alinea_duplicada_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "a) denominação do loteamento;", inicio := 38219, fim := 38248, linhaInicio := 937, linhaFim := 937, ponteiroJson := "" }, { papel := "alinea_duplicada_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "a) projeto detalhado de arruamento, incluindo planta com dimensões", inicio := 39956, fim := 40022, linhaInicio := 983, linhaFim := 983, ponteiroJson := "" }, { papel := "alinea_duplicada_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;49", sourceId := 564053339373, snapshot := "txt/564053339373.txt", sha256 := "7642e7749b9baec79325a9190947d12d8df448b8c1578c8cab69e58af68c7028", trechoExato := "a) no mínimo 1 (uma) sondagem para cada 3.000,00m? (três mil metros", inicio := 40841, fim := 40908, linhaInicio := 1006, linhaFim := 1006, ponteiroJson := "" }]
theorem ali_dup_45dd7ed15e1a1c2c : BrLaw.Evidencia.RegraSobreDadosExtraidos ali_dup_45dd7ed15e1a1c2c_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 500, 600, 800, 100, 200, 400, 500, 600, 100, 200] [100, 200, 400, 500, 600] = true) := by decide +kernel

-- LO 718/2007 | verificada_no_kernel | Alínea duplicada em Art. 30, inciso II: e)
def ali_dup_67f3ade2118773e8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-12-13;718", sourceId := 112910410186, snapshot := "txt/112910410186.txt", sha256 := "ccb08e5408f173c403eda5e63f3b7bf215818d1fe5cbf81644c7f2d64c23cff9", trechoExato := "e)    de cada Escola Municipal;\n                  d) de cada Escola ESladual;\n                  e) Associa<;ào Comercial. Industrtal de Mercedes - ACIM;", inicio := 27401, fim := 27553, linhaInicio := 557, linhaFim := 559, ponteiroJson := "" }
theorem ali_dup_67f3ade2118773e8 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_67f3ade2118773e8_evidencia .alinea [500] := by decide +kernel

-- LO 882/2009 | verificada_no_kernel | Alínea duplicada em Art. 36, inciso II: e)
private def ali_dup_e97f4119de6d4352_c0 : String := "e) aquisic;:ao de equipamentos e material permanente, exceto destinado às\natividades que constituem obrigayOes constitucionais;\n"
private def ali_dup_e97f4119de6d4352_c1 : String := "                   d) abertura de crèditos especiais que envolvam recursos pr6prios;\n                   e)   demais   despesas   que   poderào    ser evitadas    que   nao venham      causar"
def ali_dup_e97f4119de6d4352_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-06-25;882", sourceId := 800521644980, snapshot := "txt/800521644980.txt", sha256 := "be128f409beca851e30d6c943289b5164d49ada054769a29573fbdca96c2715e", trechoExato := "", inicio := 28808, fim := 29126, linhaInicio := 524, linhaFim := 527, ponteiroJson := "", trechoPartes := [ali_dup_e97f4119de6d4352_c0, ali_dup_e97f4119de6d4352_c1] }
private def ali_dup_e97f4119de6d4352_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 128, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e97f4119de6d4352_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_e97f4119de6d4352_c0 = some (ali_dup_e97f4119de6d4352_s0, [(.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e97f4119de6d4352_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 114, Char.ofNat 97, Char.ofNat 115, Char.ofNat 117, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 109, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 111, Char.ofNat 224, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 318, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e97f4119de6d4352_p1 : BrLaw.Evidencia.escanearParte ali_dup_e97f4119de6d4352_s0 ali_dup_e97f4119de6d4352_c1 = some (ali_dup_e97f4119de6d4352_s1, [(.cabecalho .alinea 400 false, false)]) := by decide +kernel
private theorem ali_dup_e97f4119de6d4352_fim : BrLaw.Evidencia.finalizarScan ali_dup_e97f4119de6d4352_s1 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_e97f4119de6d4352 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_e97f4119de6d4352_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e97f4119de6d4352_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e97f4119de6d4352_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_e97f4119de6d4352_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_e97f4119de6d4352_fim (by decide +kernel)

end BrLaw.Achados.Mer
