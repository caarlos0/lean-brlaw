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

-- LO 2111/2021 | verificada_no_kernel | Art. 1 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_9b10b6b2438e52d2_c0 : String := "Art. 1º Fica suspensa a Lei nº. 2.096, de 23 de março de 2021 que \ndispõe sobre a revisão geral anual da remuneração dos Servidores Públicos Municipais do \n"
private def par_conf_9b10b6b2438e52d2_c1 : String := "Poder Executivo do Município de Nova Santa Rosa, correspondente ao exercício \nfinanceiro de 2021.  \n \n§1º O Departamento de Recursos Humanos promoverá os atos necessários \n"
private def par_conf_9b10b6b2438e52d2_c2 : String := "à suspensão do pagamento da revisão geral anual.  \n \n§2º Os efeitos financeiros da revisão geral anual, previsto na Lei nº.2.096, \n"
private def par_conf_9b10b6b2438e52d2_c3 : String := "de 23 de março de 2021 retornam em 1º de janeiro de 2022.  \n \n§3º A suspensão de que trata o caput deste artigo se aplica, inclusive, aos \n"
private def par_conf_9b10b6b2438e52d2_c4 : String := "servidores ocupantes dos cargos de Agente Comunitário de Saúde e Agente de Endemia, \nos quais terão garantido o recebimento do piso salarial previsto na Lei Federal nº.11.350, \n"
private def par_conf_9b10b6b2438e52d2_c5 : String := "de 5 de outubro de 2006 com redação dada pela Lei Federal nº.13.708, de 14 de agosto \nde 2018.  \n \nParágrafo único. Os valores resultantes da concessão da revisão geral \n"
private def par_conf_9b10b6b2438e52d2_c6 : String := "anual pela lei suspensa, recebidos de boa-fé pelos servidores, não serão devolvidos."
def par_conf_9b10b6b2438e52d2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2021-10-26;2111", sourceId := 1233799224, snapshot := "txt/1233799224.txt", sha256 := "7368a4b2ab3b5b63de43e17faebe4b5e0a345ded2cd2279828e801043371c1a0", trechoExato := "", inicio := 589, fim := 1618, linhaInicio := 20, linhaFim := 38, ponteiroJson := "", trechoPartes := [par_conf_9b10b6b2438e52d2_c0, par_conf_9b10b6b2438e52d2_c1, par_conf_9b10b6b2438e52d2_c2, par_conf_9b10b6b2438e52d2_c3, par_conf_9b10b6b2438e52d2_c4, par_conf_9b10b6b2438e52d2_c5, par_conf_9b10b6b2438e52d2_c6] }
private def par_conf_9b10b6b2438e52d2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 2, prevRefArt := true, prevRefSub := true }
private theorem par_conf_9b10b6b2438e52d2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_9b10b6b2438e52d2_c0 = some (par_conf_9b10b6b2438e52d2_s0, [(.cabecalho .artigo 100 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_9b10b6b2438e52d2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 328, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_conf_9b10b6b2438e52d2_p1 : BrLaw.Evidencia.escanearParte par_conf_9b10b6b2438e52d2_s0 par_conf_9b10b6b2438e52d2_c1 = some (par_conf_9b10b6b2438e52d2_s1, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_conf_9b10b6b2438e52d2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 459, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem par_conf_9b10b6b2438e52d2_p2 : BrLaw.Evidencia.escanearParte par_conf_9b10b6b2438e52d2_s1 par_conf_9b10b6b2438e52d2_c2 = some (par_conf_9b10b6b2438e52d2_s2, [(.texto, false), (.texto, false), (.cabecalho .paragrafo 200 false, false)]) := by decide +kernel
private def par_conf_9b10b6b2438e52d2_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 598, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_conf_9b10b6b2438e52d2_p3 : BrLaw.Evidencia.escanearParte par_conf_9b10b6b2438e52d2_s2 par_conf_9b10b6b2438e52d2_c3 = some (par_conf_9b10b6b2438e52d2_s3, [(.texto, false), (.texto, false), (.cabecalho .paragrafo 300 false, false)]) := by decide +kernel
private def par_conf_9b10b6b2438e52d2_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 775, lineCount := 14, prevRefArt := true, prevRefSub := false }
private theorem par_conf_9b10b6b2438e52d2_p4 : BrLaw.Evidencia.escanearParte par_conf_9b10b6b2438e52d2_s3 par_conf_9b10b6b2438e52d2_c4 = some (par_conf_9b10b6b2438e52d2_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_9b10b6b2438e52d2_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 945, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem par_conf_9b10b6b2438e52d2_p5 : BrLaw.Evidencia.escanearParte par_conf_9b10b6b2438e52d2_s4 par_conf_9b10b6b2438e52d2_c5 = some (par_conf_9b10b6b2438e52d2_s5, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def par_conf_9b10b6b2438e52d2_f6 : List Char := [Char.ofNat 46, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 108, Char.ofNat 111, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 233, Char.ofNat 102, Char.ofNat 45, Char.ofNat 97, Char.ofNat 111, Char.ofNat 98, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 98, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 110, Char.ofNat 97]
private def par_conf_9b10b6b2438e52d2_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_conf_9b10b6b2438e52d2_f6 :: par_conf_9b10b6b2438e52d2_s5.curFragsRev, charCount := 1029, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem par_conf_9b10b6b2438e52d2_p6 : BrLaw.Evidencia.escanearParte par_conf_9b10b6b2438e52d2_s5 par_conf_9b10b6b2438e52d2_c6 = some (par_conf_9b10b6b2438e52d2_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_conf_9b10b6b2438e52d2_s5) (p := par_conf_9b10b6b2438e52d2_c6) (frag := par_conf_9b10b6b2438e52d2_f6) (n := 84) (by decide +kernel) rfl (by decide)
private theorem par_conf_9b10b6b2438e52d2_fim : BrLaw.Evidencia.finalizarScan par_conf_9b10b6b2438e52d2_s6 = some (.texto, false) := by decide +kernel
theorem par_conf_9b10b6b2438e52d2 : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_9b10b6b2438e52d2_evidencia [1, 100, 200, 300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_9b10b6b2438e52d2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_9b10b6b2438e52d2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_9b10b6b2438e52d2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_9b10b6b2438e52d2_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_9b10b6b2438e52d2_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_9b10b6b2438e52d2_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_9b10b6b2438e52d2_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_9b10b6b2438e52d2_s6))))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_9b10b6b2438e52d2_fim (by decide +kernel)

end BrLaw.Achados.Nsr
