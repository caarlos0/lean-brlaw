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

-- LC 244/2015 | verificada_no_kernel | Alínea duplicada em Art. 41, inciso II: e)
private def ali_dup_12545774a24392be_c0 : String := "e) o Autorizado interromper a prestação dos serviços por prazo superior a 30 (trinta) dias;\n\nd) ficar caracterizado que o Autorizado, lançando mão de subterfúgios, transferiu a\n"
private def ali_dup_12545774a24392be_c1 : String := "autorização, sem o devido procedimento previsto nesta legislação; e\n\ne) descumprir a penalidade de suspensão da autorização ou colocar em operação veículo que"
def ali_dup_12545774a24392be_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2015-11-10;244", sourceId := 653, snapshot := "txt/653.txt", sha256 := "76b5d2514ba96af34fdff55685bebd291f696c6c9f4079d2b73c65dc240c9c30", trechoExato := "", inicio := 31825, fim := 32160, linhaInicio := 857, linhaFim := 862, ponteiroJson := "", trechoPartes := [ali_dup_12545774a24392be_c0, ali_dup_12545774a24392be_c1] }
private def ali_dup_12545774a24392be_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_12545774a24392be_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_12545774a24392be_c0 = some (ali_dup_12545774a24392be_s0, [(.cabecalho .alinea 500 false, false), (.texto, false), (.cabecalho .alinea 400 false, false)]) := by decide +kernel
private def ali_dup_12545774a24392be_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 237, Char.ofNat 101, Char.ofNat 118, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]], charCount := 335, lineCount := 5, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_12545774a24392be_p1 : BrLaw.Evidencia.escanearParte ali_dup_12545774a24392be_s0 ali_dup_12545774a24392be_c1 = some (ali_dup_12545774a24392be_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_12545774a24392be_fim : BrLaw.Evidencia.finalizarScan ali_dup_12545774a24392be_s1 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_12545774a24392be : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_12545774a24392be_evidencia .alinea [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_12545774a24392be_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_12545774a24392be_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_12545774a24392be_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_12545774a24392be_fim (by decide +kernel)

-- LC 341/2020 | verificada_no_kernel | Alínea duplicada em Art. 1, inciso IV: a)
def ali_dup_c87404824f4f0787_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2020-12-18;341", sourceId := 811, snapshot := "txt/811.txt", sha256 := "1b96de93fcd37563f438aa90e6f417b10cf20b7f309a03190428ccf5121855df", trechoExato := "a) Loteamento Vila Maria;\nb) Jardim das Águas;\nc) Condomínio Horizontal Fechado Residencial GREPOM.\n\nYV - REGIÃO R-05:\n\na) Loteamento Residencial Dom Miguel Osman.", inicio := 948, fim := 1111, linhaInicio := 34, linhaFim := 40, ponteiroJson := "" }
theorem ali_dup_c87404824f4f0787 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_c87404824f4f0787_evidencia .alinea [100] := by decide +kernel

-- LC 170/2011 | verificada_no_kernel | Alínea duplicada em Art. 23, inciso II: e), a), b), d), f)
private def ali_dup_e1447beb79d0b80b_c0 : String := "a) orientação magnética e verdadeira;\n\nb) sistema de vias com as respectivas larguras;\n\ne) curva de nível com equidistâncias de 1,00m (um metro);\n\n"
private def ali_dup_e1447beb79d0b80b_c1 : String := "d) localização das caixas de captação em ambos os lados da rua adotando espaçamento\nmáximo de 60,00m (sessenta metros), entre as caixas de captação, quando não for analisada a\n\n"
private def ali_dup_e1447beb79d0b80b_c2 : String := "capacidade de escoamento das sarjetas;\n\ne) sentido da água, declividade, diâmetro da rede, vazão do coletor e distâncias entre\ncaixas existentes;\n\n"
private def ali_dup_e1447beb79d0b80b_c3 : String := "f) indicação das caixas de interligações e poços de visitas e de quedas.\n\nHI - Planta de perfil longitudinal de rede coletora de águas pluviais nas escalas: Horizontal\n"
private def ali_dup_e1447beb79d0b80b_c4 : String := "= 1:1000 (um para um mil) e Vertical = 1:100 (um para cem), contendo as seguintes informações:\n\nLrsféstuva do Município de Soy do Souaçu\n\nDs a ESTADO DO PARANÁ\n\n———\n\n"
private def ali_dup_e1447beb79d0b80b_c5 : String := "«(Lei Complementar nº 170 — fl. 15\n\na) Cota do terreno;\n\nb) Cota do greide;\n\ne) Cota da geratriz inferior do tubo;\nd) Profundidade;\n\ne) Declividade;\n\nf) Comprimento (m); e"
def ali_dup_e1447beb79d0b80b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2011-06-01;170", sourceId := 3698, snapshot := "txt/3698.txt", sha256 := "d78f2dee8cbe21772c48779d55b8dcdd2380401f54166bccdb93dce501aef58b", trechoExato := "", inicio := 30402, fim := 31378, linhaInicio := 743, linhaFim := 779, ponteiroJson := "", trechoPartes := [ali_dup_e1447beb79d0b80b_c0, ali_dup_e1447beb79d0b80b_c1, ali_dup_e1447beb79d0b80b_c2, ali_dup_e1447beb79d0b80b_c3, ali_dup_e1447beb79d0b80b_c4, ali_dup_e1447beb79d0b80b_c5] }
private def ali_dup_e1447beb79d0b80b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 147, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e1447beb79d0b80b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_e1447beb79d0b80b_c0 = some (ali_dup_e1447beb79d0b80b_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e1447beb79d0b80b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 324, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_e1447beb79d0b80b_p1 : BrLaw.Evidencia.escanearParte ali_dup_e1447beb79d0b80b_s0 ali_dup_e1447beb79d0b80b_c1 = some (ali_dup_e1447beb79d0b80b_s1, [(.cabecalho .alinea 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e1447beb79d0b80b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 471, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e1447beb79d0b80b_p2 : BrLaw.Evidencia.escanearParte ali_dup_e1447beb79d0b80b_s1 ali_dup_e1447beb79d0b80b_c2 = some (ali_dup_e1447beb79d0b80b_s2, [(.texto, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e1447beb79d0b80b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 639, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e1447beb79d0b80b_p3 : BrLaw.Evidencia.escanearParte ali_dup_e1447beb79d0b80b_s2 ali_dup_e1447beb79d0b80b_c3 = some (ali_dup_e1447beb79d0b80b_s3, [(.cabecalho .alinea 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e1447beb79d0b80b_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 805, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e1447beb79d0b80b_p4 : BrLaw.Evidencia.escanearParte ali_dup_e1447beb79d0b80b_s3 ali_dup_e1447beb79d0b80b_c4 = some (ali_dup_e1447beb79d0b80b_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_e1447beb79d0b80b_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 32, Char.ofNat 59, Char.ofNat 41, Char.ofNat 109, Char.ofNat 40, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 41, Char.ofNat 102]], charCount := 976, lineCount := 36, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_e1447beb79d0b80b_p5 : BrLaw.Evidencia.escanearParte ali_dup_e1447beb79d0b80b_s4 ali_dup_e1447beb79d0b80b_c5 = some (ali_dup_e1447beb79d0b80b_s5, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.cabecalho .alinea 400 false, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_e1447beb79d0b80b_fim : BrLaw.Evidencia.finalizarScan ali_dup_e1447beb79d0b80b_s5 = some (.cabecalho .alinea 600 false, false) := by decide +kernel
theorem ali_dup_e1447beb79d0b80b : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_e1447beb79d0b80b_evidencia .alinea [500, 100, 200, 400, 600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e1447beb79d0b80b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e1447beb79d0b80b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e1447beb79d0b80b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e1447beb79d0b80b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e1447beb79d0b80b_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_e1447beb79d0b80b_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_e1447beb79d0b80b_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_e1447beb79d0b80b_fim (by decide +kernel)

end BrLaw.Achados.Foz
