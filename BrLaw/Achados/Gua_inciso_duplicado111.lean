import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1378/2006 | verificada_no_kernel | Inciso duplicado em Art. 6: IV, III, V
private def inc_dup_35a322cc320a7e9b_c0 : String := "III - promover o intercâmbio entre os entes federados para a formação, capacitação,\nacesso e circulação de serviços e iniciativas desportivas;\n"
private def inc_dup_35a322cc320a7e9b_c1 : String := "IV - promover o desenvolvimento desportivo com ênfase nos aspectos sociais,\neducativos, de saúde e lazer;\nV - viabilizar as condições para transformar o desporto de rendimento em um setor\n"
private def inc_dup_35a322cc320a7e9b_c2 : String := "privilegiado para captação de recursos da iniciativa privada;\nVI - estabelecer um processo democrático de participação na gestão das políticas e dos\n"
private def inc_dup_35a322cc320a7e9b_c3 : String := "investimentos públicos na área desportiva;\nVII - implementar políticas públicas que viabilizem a cooperação técnica entre os entes\nfederados na área desportiva;\n"
private def inc_dup_35a322cc320a7e9b_c4 : String := "VIII - articular e implementar políticas públicas que promovam a interação das práticas\ndesportivas com as demais iniciativas turísticas e sociais;\n"
private def inc_dup_35a322cc320a7e9b_c5 : String := "IV - promover agendas e oportunidades de interlocução e a interação entre as áreas de\n"
private def inc_dup_35a322cc320a7e9b_c6 : String := "proteção e incentivo às manifestações desportivas de criação local ou nacional, divulgação do\ndesporto local;\n"
private def inc_dup_35a322cc320a7e9b_c7 : String := "X - desenvolver ações para tornar acessíveis os espaços abertos (praças etc.) e\nfechados (centros esportivos e ginásios da rede municipal), ocupando-os para a prática de\n"
private def inc_dup_35a322cc320a7e9b_c8 : String := "desporto educacional e de participação com orientação especializada, com ênfase na Cultura\ne na Saúde integradas sob a prática pedagógica transformadora. XXVI.\n"
private def inc_dup_35a322cc320a7e9b_c9 : String := " São partes integrantes do SMD:\nI - O Patrimônio Desportivo do Município;\nII - O Conselho Municipal de Desporto - CMD\nIII - Os recursos financeiros captados para incentivo ao Desporto;\n"
private def inc_dup_35a322cc320a7e9b_c10 : String := "IV - As Políticas Públicas de Esporte e Lazer pactuadas entre entes públicos e privados;\nV - O Calendário turístico-desportivo anual."
def inc_dup_35a322cc320a7e9b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-03-27;1378", sourceId := 1617, snapshot := "txt/1617.txt", sha256 := "e92147c978bcbb4dd294e47b8cb49d23473db34f62edad6c45bdbf9ba9387a9d", trechoExato := "", inicio := 5536, fim := 7169, linhaInicio := 103, linhaFim := 127, ponteiroJson := "", trechoPartes := [inc_dup_35a322cc320a7e9b_c0, inc_dup_35a322cc320a7e9b_c1, inc_dup_35a322cc320a7e9b_c2, inc_dup_35a322cc320a7e9b_c3, inc_dup_35a322cc320a7e9b_c4, inc_dup_35a322cc320a7e9b_c5, inc_dup_35a322cc320a7e9b_c6, inc_dup_35a322cc320a7e9b_c7, inc_dup_35a322cc320a7e9b_c8, inc_dup_35a322cc320a7e9b_c9, inc_dup_35a322cc320a7e9b_c10] }
private def inc_dup_35a322cc320a7e9b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 143, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_35a322cc320a7e9b_c0 = some (inc_dup_35a322cc320a7e9b_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 331, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p1 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s0 inc_dup_35a322cc320a7e9b_c1 = some (inc_dup_35a322cc320a7e9b_s1, [(.cabecalho .inciso 400 false, false), (.texto, false), (.cabecalho .inciso 500 false, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 480, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p2 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s1 inc_dup_35a322cc320a7e9b_c2 = some (inc_dup_35a322cc320a7e9b_s2, [(.texto, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 641, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p3 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s2 inc_dup_35a322cc320a7e9b_c3 = some (inc_dup_35a322cc320a7e9b_s3, [(.texto, false), (.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 789, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p4 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s3 inc_dup_35a322cc320a7e9b_c4 = some (inc_dup_35a322cc320a7e9b_s4, [(.cabecalho .inciso 800 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 875, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p5 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s4 inc_dup_35a322cc320a7e9b_c5 = some (inc_dup_35a322cc320a7e9b_s5, [(.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 985, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p6 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s5 inc_dup_35a322cc320a7e9b_c6 = some (inc_dup_35a322cc320a7e9b_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1155, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p7 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s6 inc_dup_35a322cc320a7e9b_c7 = some (inc_dup_35a322cc320a7e9b_s7, [(.cabecalho .inciso 1000 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1315, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p8 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s7 inc_dup_35a322cc320a7e9b_c8 = some (inc_dup_35a322cc320a7e9b_s8, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1500, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p9 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s8 inc_dup_35a322cc320a7e9b_c9 = some (inc_dup_35a322cc320a7e9b_s9, [(.texto, false), (.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_35a322cc320a7e9b_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 45, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 237, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 108, Char.ofNat 97, Char.ofNat 67, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]], charCount := 1633, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_35a322cc320a7e9b_p10 : BrLaw.Evidencia.escanearParte inc_dup_35a322cc320a7e9b_s9 inc_dup_35a322cc320a7e9b_c10 = some (inc_dup_35a322cc320a7e9b_s10, [(.cabecalho .inciso 400 false, false)]) := by decide +kernel
private theorem inc_dup_35a322cc320a7e9b_fim : BrLaw.Evidencia.finalizarScan inc_dup_35a322cc320a7e9b_s10 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem inc_dup_35a322cc320a7e9b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_35a322cc320a7e9b_evidencia .inciso [400, 300, 500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_35a322cc320a7e9b_p10 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_35a322cc320a7e9b_s10))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_35a322cc320a7e9b_fim (by decide +kernel)

-- LC 1/2015 | nao_verificada | Inciso duplicado em Art. 14: I, II
def inc_dup_aeed74a0d6d08a55_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2015-04-27;1", sourceId := 228, snapshot := "txt/228.txt", sha256 := "8c6a6f18cf1eb9cdc0ece4b97f0acfdcc26c4bb7e6998c2165bcf71dab4559a4", trechoExato := "I - instaladas em área ou edificações desprovidas de regulação fundiária e", inicio := 21451, fim := 21525, linhaInicio := 288, linhaFim := 288, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2015-04-27;1", sourceId := 228, snapshot := "txt/228.txt", sha256 := "8c6a6f18cf1eb9cdc0ece4b97f0acfdcc26c4bb7e6998c2165bcf71dab4559a4", trechoExato := "I – o alvará de funcionamento provisório será acompanhado de informações", inicio := 21890, fim := 21962, linhaInicio := 298, linhaFim := 298, ponteiroJson := "" }]
theorem inc_dup_aeed74a0d6d08a55 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_aeed74a0d6d08a55_evidencias (BrLaw.todosDuplicados [100, 200, 100, 200, 300, 400] [100, 200] = true) := by decide +kernel

end BrLaw.Achados.Gua
