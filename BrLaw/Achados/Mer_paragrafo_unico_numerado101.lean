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

-- LO 1750/2022 | nao_verificada | Art. 34 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
def par_isolado_dbb23f5af3ed5dfa_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_isolado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-06-21;1750", sourceId := 1088025774470, snapshot := "txt/1088025774470.txt", sha256 := "27a296cd050103209a0a862fb2849bb7a47169c3e711b02ef8613e9c945e4335", trechoExato := "§ 1o Para a elaboração dos adendos, do Anexo de Metas Fiscais, foi utilizado a ", inicio := 28445, fim := 28524, linhaInicio := 442, linhaFim := 442, ponteiroJson := "" }]
theorem par_isolado_dbb23f5af3ed5dfa : BrLaw.Evidencia.RegraSobreDadosExtraidos par_isolado_dbb23f5af3ed5dfa_evidencias (BrLaw.Regras.paragrafoNumeradoIsolado [100] [] = true) := by decide +kernel

-- LO 1995/2026 | verificada_no_kernel | Art. 13 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_dd9df44e557d31f2_c0 : String := "Art. 13. O Presidente da CIPA deverá zelar pelos bons trabalhos da organização, \nconvocará e coordenará as reuniões e encaminhará suas deliberações à Administração.  \n \n"
private def par_isolado_dd9df44e557d31f2_c1 : String := "§ 1º O Vice-Presidente o substituirá nos impedimentos e afastamentos \ntemporários. Ambos acompanharão a execução das ações e a divulgação dos \nencaminhamentos. \n \n"
private def par_isolado_dd9df44e557d31f2_c2 : String := "Art. 14. Qualquer servidor poderá comunicar riscos e apresentar propostas de "
def par_isolado_dd9df44e557d31f2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2026-11-10;1995", sourceId := 944675874267, snapshot := "txt/944675874267.txt", sha256 := "64358de3eede67611480fd5080af449a0e9308f00db7cc9ac63e28cb5eab6276", trechoExato := "", inicio := 6065, fim := 6474, linhaInicio := 147, linhaFim := 154, ponteiroJson := "", trechoPartes := [par_isolado_dd9df44e557d31f2_c0, par_isolado_dd9df44e557d31f2_c1, par_isolado_dd9df44e557d31f2_c2] }
private def par_isolado_dd9df44e557d31f2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 169, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_dd9df44e557d31f2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_dd9df44e557d31f2_c0 = some (par_isolado_dd9df44e557d31f2_s0, [(.cabecalho .artigo 1300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_dd9df44e557d31f2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 332, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_dd9df44e557d31f2_p1 : BrLaw.Evidencia.escanearParte par_isolado_dd9df44e557d31f2_s0 par_isolado_dd9df44e557d31f2_c1 = some (par_isolado_dd9df44e557d31f2_s1, [(.cabecalho .paragrafo 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_dd9df44e557d31f2_f2 : List Char := [Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 114, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 81, Char.ofNat 32, Char.ofNat 46, Char.ofNat 52, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def par_isolado_dd9df44e557d31f2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_dd9df44e557d31f2_f2 :: par_isolado_dd9df44e557d31f2_s1.curFragsRev, charCount := 409, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_dd9df44e557d31f2_p2 : BrLaw.Evidencia.escanearParte par_isolado_dd9df44e557d31f2_s1 par_isolado_dd9df44e557d31f2_c2 = some (par_isolado_dd9df44e557d31f2_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_dd9df44e557d31f2_s1) (p := par_isolado_dd9df44e557d31f2_c2) (frag := par_isolado_dd9df44e557d31f2_f2) (n := 77) (by decide +kernel) rfl (by decide)
private theorem par_isolado_dd9df44e557d31f2_fim : BrLaw.Evidencia.finalizarScan par_isolado_dd9df44e557d31f2_s2 = some (.cabecalho .artigo 1400 false, false) := by decide +kernel
theorem par_isolado_dd9df44e557d31f2 : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_dd9df44e557d31f2_evidencia 1300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_dd9df44e557d31f2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_dd9df44e557d31f2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_dd9df44e557d31f2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_dd9df44e557d31f2_s2))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_dd9df44e557d31f2_fim (by decide +kernel)

end BrLaw.Achados.Mer
