import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LC 15/2010 | verificada_no_kernel | Inciso duplicado em Art. 138, parágrafo único: VI
private def inc_dup_1d92504d4737fff5_c0 : String := "VI - a taxa é devida em todos os casos de construção, reconstrução, reforma \nou demolição de prédio, nas instalações elétricas e mecânicas ou quaisquer obras, dentro da zona \n"
private def inc_dup_1d92504d4737fff5_c1 : String := "urbana do município, excetuadas as de simples pintura e limpeza de prédios;  \nV - nenhuma construção, reconstrução, reforma, demolição ou obra de \n"
private def inc_dup_1d92504d4737fff5_c2 : String := "instalações de qualquer natureza, poderá ser iniciada sem prévio pedido de licença à Prefeitura e \npagamento da taxa devida;  \n"
private def inc_dup_1d92504d4737fff5_c3 : String := "VI - nenhum plano de urbanização de terrenos particulares poderá ser "
def inc_dup_1d92504d4737fff5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2010-12-28;15", sourceId := 1073945844, snapshot := "txt/1073945844.txt", sha256 := "627cd2599c27837298b59ac5ead454c640c2f8121f9387ab38186d1eb107b7aa", trechoExato := "", inicio := 109538, fim := 110056, linhaInicio := 2041, linhaFim := 2047, ponteiroJson := "", trechoPartes := [inc_dup_1d92504d4737fff5_c0, inc_dup_1d92504d4737fff5_c1, inc_dup_1d92504d4737fff5_c2, inc_dup_1d92504d4737fff5_c3] }
private def inc_dup_1d92504d4737fff5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 175, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_1d92504d4737fff5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_1d92504d4737fff5_c0 = some (inc_dup_1d92504d4737fff5_s0, [(.cabecalho .inciso 600 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_1d92504d4737fff5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 322, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_1d92504d4737fff5_p1 : BrLaw.Evidencia.escanearParte inc_dup_1d92504d4737fff5_s0 inc_dup_1d92504d4737fff5_c1 = some (inc_dup_1d92504d4737fff5_s1, [(.texto, false), (.cabecalho .inciso 500 false, false)]) := by decide +kernel
private def inc_dup_1d92504d4737fff5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 449, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_1d92504d4737fff5_p2 : BrLaw.Evidencia.escanearParte inc_dup_1d92504d4737fff5_s1 inc_dup_1d92504d4737fff5_c2 = some (inc_dup_1d92504d4737fff5_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_1d92504d4737fff5_f3 : List Char := [Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 98, Char.ofNat 114, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 32, Char.ofNat 109, Char.ofNat 117, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_1d92504d4737fff5_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_1d92504d4737fff5_f3 :: inc_dup_1d92504d4737fff5_s2.curFragsRev, charCount := 518, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_1d92504d4737fff5_p3 : BrLaw.Evidencia.escanearParte inc_dup_1d92504d4737fff5_s2 inc_dup_1d92504d4737fff5_c3 = some (inc_dup_1d92504d4737fff5_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_1d92504d4737fff5_s2) (p := inc_dup_1d92504d4737fff5_c3) (frag := inc_dup_1d92504d4737fff5_f3) (n := 69) (by decide +kernel) rfl (by decide)
private theorem inc_dup_1d92504d4737fff5_fim : BrLaw.Evidencia.finalizarScan inc_dup_1d92504d4737fff5_s3 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_1d92504d4737fff5 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1d92504d4737fff5_evidencia .inciso [600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1d92504d4737fff5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1d92504d4737fff5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1d92504d4737fff5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_1d92504d4737fff5_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_1d92504d4737fff5_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_1d92504d4737fff5_fim (by decide +kernel)

-- LO 2130/2022 | nao_verificada | Inciso duplicado em Art. 64: I, II, III, IV, V, VI
def inc_dup_f696d637e1527013_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-04-19;2130", sourceId := 1821558995, snapshot := "txt/1821558995.txt", sha256 := "8e29423dabe38718a2a0aedecbbb82fd91e8357360be228c6d5e3246d1897d8c", trechoExato := "I - ............................................................ ", inicio := 11433, fim := 11498, linhaInicio := 233, linhaFim := 233, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-04-19;2130", sourceId := 1821558995, snapshot := "txt/1821558995.txt", sha256 := "8e29423dabe38718a2a0aedecbbb82fd91e8357360be228c6d5e3246d1897d8c", trechoExato := "I - executar os serviços de fisioterapia no âmbito do Sistema ", inicio := 11666, fim := 11728, linhaInicio := 239, linhaFim := 239, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-04-19;2130", sourceId := 1821558995, snapshot := "txt/1821558995.txt", sha256 := "8e29423dabe38718a2a0aedecbbb82fd91e8357360be228c6d5e3246d1897d8c", trechoExato := "I - executar as ações voltadas ao atendimento da população na ", inicio := 12367, fim := 12429, linhaInicio := 255, linhaFim := 255, ponteiroJson := "" }]
theorem inc_dup_f696d637e1527013 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_f696d637e1527013_evidencias (BrLaw.todosDuplicados [100, 100, 200, 300, 400, 500, 600, 100, 200, 300, 400, 500, 600, 700] [100, 200, 300, 400, 500, 600] = true) := by decide +kernel

end BrLaw.Achados.Nsr
