import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- LO 2132/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: XXXV seguido de XXXVII
private def salto_inc_24fb129e85e0cbec_c0 : String := "XXXV – realizar ações de integração dos entes consorciados para formar equipes em diversas\nmodalidades e categorias para disputar competições esportivas, inclusive profissionais;\n"
private def salto_inc_24fb129e85e0cbec_c1 : String := "\x0cXXXVI – prestar suporte e executar ações de integração das administrações tributárias dos entes\n"
private def salto_inc_24fb129e85e0cbec_c2 : String := "da federação, podendo representá-las perante as administrações tributárias de outros entes da\n"
private def salto_inc_24fb129e85e0cbec_c3 : String := "federação, instituir conselhos de contribuintes regionalizados, realizar julgamento em instância\n"
private def salto_inc_24fb129e85e0cbec_c4 : String := "administrativa de litígios fiscais suscitados diante da aplicação da legislação tributária, estabelecer\n"
private def salto_inc_24fb129e85e0cbec_c5 : String := "programas de fiscalização tributária conjunta, e propor políticas regionalizadas de incentivos\nfiscais;\n"
private def salto_inc_24fb129e85e0cbec_c6 : String := "XXXVII – receber, processar e disponibilizar entre os entes federados dados cadastrais, tributários,"
def salto_inc_24fb129e85e0cbec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2026-07-28;2132", sourceId := 8554128, snapshot := "txt/8554128.txt", sha256 := "8aeb841438e4d13060e3758aabb792eadad90570d80c63651b028c66e30a0674", trechoExato := "", inicio := 17098, fim := 17873, linhaInicio := 257, linhaFim := 265, ponteiroJson := "", trechoPartes := [salto_inc_24fb129e85e0cbec_c0, salto_inc_24fb129e85e0cbec_c1, salto_inc_24fb129e85e0cbec_c2, salto_inc_24fb129e85e0cbec_c3, salto_inc_24fb129e85e0cbec_c4, salto_inc_24fb129e85e0cbec_c5, salto_inc_24fb129e85e0cbec_c6] }
private def salto_inc_24fb129e85e0cbec_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_24fb129e85e0cbec_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_24fb129e85e0cbec_c0 = some (salto_inc_24fb129e85e0cbec_s0, [(.cabecalho .inciso 3500 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_24fb129e85e0cbec_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 276, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_24fb129e85e0cbec_p1 : BrLaw.Evidencia.escanearParte salto_inc_24fb129e85e0cbec_s0 salto_inc_24fb129e85e0cbec_c1 = some (salto_inc_24fb129e85e0cbec_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_24fb129e85e0cbec_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 370, lineCount := 4, prevRefArt := true, prevRefSub := true }
private theorem salto_inc_24fb129e85e0cbec_p2 : BrLaw.Evidencia.escanearParte salto_inc_24fb129e85e0cbec_s1 salto_inc_24fb129e85e0cbec_c2 = some (salto_inc_24fb129e85e0cbec_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_24fb129e85e0cbec_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 467, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_24fb129e85e0cbec_p3 : BrLaw.Evidencia.escanearParte salto_inc_24fb129e85e0cbec_s2 salto_inc_24fb129e85e0cbec_c3 = some (salto_inc_24fb129e85e0cbec_s3, [(.texto, false)]) := by decide +kernel
private def salto_inc_24fb129e85e0cbec_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 571, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_24fb129e85e0cbec_p4 : BrLaw.Evidencia.escanearParte salto_inc_24fb129e85e0cbec_s3 salto_inc_24fb129e85e0cbec_c4 = some (salto_inc_24fb129e85e0cbec_s4, [(.texto, false)]) := by decide +kernel
private def salto_inc_24fb129e85e0cbec_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 675, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_24fb129e85e0cbec_p5 : BrLaw.Evidencia.escanearParte salto_inc_24fb129e85e0cbec_s4 salto_inc_24fb129e85e0cbec_c5 = some (salto_inc_24fb129e85e0cbec_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_24fb129e85e0cbec_f6 : List Char := [Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 117, Char.ofNat 98, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 102, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 98, Char.ofNat 105, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 114, Char.ofNat 101, Char.ofNat 98, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86, Char.ofNat 88, Char.ofNat 88, Char.ofNat 88]
private def salto_inc_24fb129e85e0cbec_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_24fb129e85e0cbec_f6 :: salto_inc_24fb129e85e0cbec_s5.curFragsRev, charCount := 775, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_24fb129e85e0cbec_p6 : BrLaw.Evidencia.escanearParte salto_inc_24fb129e85e0cbec_s5 salto_inc_24fb129e85e0cbec_c6 = some (salto_inc_24fb129e85e0cbec_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_24fb129e85e0cbec_s5) (p := salto_inc_24fb129e85e0cbec_c6) (frag := salto_inc_24fb129e85e0cbec_f6) (n := 100) (by decide +kernel) rfl (by decide)
private theorem salto_inc_24fb129e85e0cbec_fim : BrLaw.Evidencia.finalizarScan salto_inc_24fb129e85e0cbec_s6 = some (.cabecalho .inciso 3700 false, false) := by decide +kernel
theorem salto_inc_24fb129e85e0cbec : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_24fb129e85e0cbec_evidencia .inciso 3500 3700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_24fb129e85e0cbec_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_24fb129e85e0cbec_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_24fb129e85e0cbec_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_24fb129e85e0cbec_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_24fb129e85e0cbec_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_24fb129e85e0cbec_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_24fb129e85e0cbec_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_24fb129e85e0cbec_s6))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_24fb129e85e0cbec_fim (by decide +kernel)

-- LO 2128/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 31: III seguido de V
def salto_inc_e3fb1ff6ac0a4556_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2026-07-22;2128", sourceId := 8534167, snapshot := "txt/8534167.txt", sha256 := "008db7817aec0d2d6d461811dde941c83b640cf94fe4f502bab0dda8ed7c5773", trechoExato := "III – critérios de pontuação e avaliação técnica;\n\x0c     IV – documentos exigidos dos candidatos;\n     V – composição e funcionamento da Comissão Municipal de Gestão;", inicio := 34428, fim := 34593, linhaInicio := 529, linhaFim := 531, ponteiroJson := "" }
theorem salto_inc_e3fb1ff6ac0a4556 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e3fb1ff6ac0a4556_evidencia .inciso 300 500 := by decide +kernel

-- DEC 157/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 11: XI seguido de XIII
def salto_inc_e781cf7c070669c2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2020-09-08;157", sourceId := 2636400, snapshot := "txt/2636400.txt", sha256 := "edc8b8bfbd832ef65a2f6d73745f126e6996aa84a46a423438576be50808c22b", trechoExato := "XI - fiscalização ambiental;\nXIII - monitoramento de construções e obras que possam acarretar risco à segurança;", inicio := 9134, fim := 9246, linhaInicio := 57, linhaFim := 58, ponteiroJson := "" }
theorem salto_inc_e781cf7c070669c2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e781cf7c070669c2_evidencia .inciso 1100 1300 := by decide +kernel

end BrLaw.Achados.Ido
