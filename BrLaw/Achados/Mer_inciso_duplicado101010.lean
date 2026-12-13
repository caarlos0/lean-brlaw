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

-- LO 1929/2025 | verificada_no_kernel | Inciso duplicado em Art. 6: I, II, III, IV, V, VI, VII
private def inc_dup_e58bcd67844947ab_c0 : String := "I - A universalização do acesso à cultura;\n                                Publicado dia: 15/10/2025 - Edição 4265\n"
private def inc_dup_e58bcd67844947ab_c1 : String := "                Diário Oficial Eletrônico: www.mercedes.atende.net/diarioficial/edição\n       Rua Dr. Oswaldo Cruz, 555 – Fone (45) 3256-8000 – CEP 85998-100 – Mercedes – PR\n"
private def inc_dup_e58bcd67844947ab_c2 : String := "                e-mail: mercedes@mercedes.pr.gov.br – CNPJ 95.719.373/0001-23\n                                        www.mercedes.pr.gov.br\n"
private def inc_dup_e58bcd67844947ab_c3 : String := "\x0c                               Município de Mercedes\n                                      Estado do Paraná\n\nII - A afirmação dos valores, identidades, diversidade e pluralismo cultural;\n"
private def inc_dup_e58bcd67844947ab_c4 : String := "III - A participação da sociedade civil e o diálogo com agentes culturais e criadores;\nIV - A implantação de um modelo qualificado de gestão compartilhada, eficaz e\n"
private def inc_dup_e58bcd67844947ab_c5 : String := "eficiente no planejamento e execução de políticas culturais;\nV - A transversalidade e a integração da política cultural com as demais políticas de\nEstado;\n"
private def inc_dup_e58bcd67844947ab_c6 : String := "VI - A cultura como fator de desenvolvimento sustentável local e regional;\nVII - A valorização da memória e do patrimônio cultural.\n\nSão objetivos do Plano Municipal de Cultura:\n\n"
private def inc_dup_e58bcd67844947ab_c7 : String := "I - Universalizar o acesso à arte e à cultura;\nII - Reconhecer e valorizar a diversidade cultural, os saberes, conhecimentos e\nexpressões tradicionais e os direitos de seus detentores;\n"
private def inc_dup_e58bcd67844947ab_c8 : String := "III - Valorizar e difundir as criações artísticas e os bens culturais;\nIV - Articular políticas públicas de cultura buscando a transversalidade com outras\náreas;\n"
private def inc_dup_e58bcd67844947ab_c9 : String := "V - Fortalecer a ação do Município no planejamento e na execução das políticas\nculturais;\nVI - Qualificar a gestão na área cultural;\n"
private def inc_dup_e58bcd67844947ab_c10 : String := "VII - Formular, implementar, acompanhar e avaliar políticas culturais;"
def inc_dup_e58bcd67844947ab_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-10-15;1929", sourceId := 986228447768, snapshot := "txt/986228447768.txt", sha256 := "ea12791a1e1bf35ceccbfac571ec6a543dc66d42c4048ad86d2c27540ed9a5fe", trechoExato := "", inicio := 27591, fim := 29258, linhaInicio := 502, linhaFim := 531, ponteiroJson := "", trechoPartes := [inc_dup_e58bcd67844947ab_c0, inc_dup_e58bcd67844947ab_c1, inc_dup_e58bcd67844947ab_c2, inc_dup_e58bcd67844947ab_c3, inc_dup_e58bcd67844947ab_c4, inc_dup_e58bcd67844947ab_c5, inc_dup_e58bcd67844947ab_c6, inc_dup_e58bcd67844947ab_c7, inc_dup_e58bcd67844947ab_c8, inc_dup_e58bcd67844947ab_c9, inc_dup_e58bcd67844947ab_c10] }
private def inc_dup_e58bcd67844947ab_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 115, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_e58bcd67844947ab_c0 = some (inc_dup_e58bcd67844947ab_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 289, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p1 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s0 inc_dup_e58bcd67844947ab_c1 = some (inc_dup_e58bcd67844947ab_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 430, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p2 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s1 inc_dup_e58bcd67844947ab_c2 = some (inc_dup_e58bcd67844947ab_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 618, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p3 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s2 inc_dup_e58bcd67844947ab_c3 = some (inc_dup_e58bcd67844947ab_s3, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 783, lineCount := 12, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p4 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s3 inc_dup_e58bcd67844947ab_c4 = some (inc_dup_e58bcd67844947ab_s4, [(.cabecalho .inciso 300 false, false), (.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 938, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p5 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s4 inc_dup_e58bcd67844947ab_c5 = some (inc_dup_e58bcd67844947ab_s5, [(.texto, false), (.cabecalho .inciso 500 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1117, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p6 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s5 inc_dup_e58bcd67844947ab_c6 = some (inc_dup_e58bcd67844947ab_s6, [(.cabecalho .inciso 600 false, false), (.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1302, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p7 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s6 inc_dup_e58bcd67844947ab_c7 = some (inc_dup_e58bcd67844947ab_s7, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1464, lineCount := 26, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p8 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s7 inc_dup_e58bcd67844947ab_c8 = some (inc_dup_e58bcd67844947ab_s8, [(.cabecalho .inciso 300 false, false), (.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1597, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p9 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s8 inc_dup_e58bcd67844947ab_c9 = some (inc_dup_e58bcd67844947ab_s9, [(.cabecalho .inciso 500 false, false), (.texto, false), (.cabecalho .inciso 600 false, false)]) := by decide +kernel
private def inc_dup_e58bcd67844947ab_f10 : List Char := [Char.ofNat 59, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 237, Char.ofNat 108, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 44, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 70, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_e58bcd67844947ab_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_e58bcd67844947ab_f10 :: inc_dup_e58bcd67844947ab_s9.curFragsRev, charCount := 1667, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_e58bcd67844947ab_p10 : BrLaw.Evidencia.escanearParte inc_dup_e58bcd67844947ab_s9 inc_dup_e58bcd67844947ab_c10 = some (inc_dup_e58bcd67844947ab_s10, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_e58bcd67844947ab_s9) (p := inc_dup_e58bcd67844947ab_c10) (frag := inc_dup_e58bcd67844947ab_f10) (n := 70) (by decide +kernel) rfl (by decide)
private theorem inc_dup_e58bcd67844947ab_fim : BrLaw.Evidencia.finalizarScan inc_dup_e58bcd67844947ab_s10 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_e58bcd67844947ab : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e58bcd67844947ab_evidencia .inciso [100, 200, 300, 400, 500, 600, 700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_e58bcd67844947ab_p10 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_e58bcd67844947ab_s10))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_e58bcd67844947ab_fim (by decide +kernel)

end BrLaw.Achados.Mer
