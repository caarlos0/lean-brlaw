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

-- LO 703/2001 | nao_verificada | Art. 3 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
def par_isolado_09a7a60a2bfd3b83_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_isolado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2001-05-10;703", sourceId := 19649644, snapshot := "txt/19649644.txt", sha256 := "2aec797c37284896063c6c0fd9be8f9de3305975e6f4d68ddd63563c373c0030", trechoExato := "§1-  Os valores da receita e despesa apresentadas no Projeto de Lei Orçamentária  Anual", inicio := 2253, fim := 2340, linhaInicio := 41, linhaFim := 41, ponteiroJson := "" }]
theorem par_isolado_09a7a60a2bfd3b83 : BrLaw.Evidencia.RegraSobreDadosExtraidos par_isolado_09a7a60a2bfd3b83_evidencias (BrLaw.Regras.paragrafoNumeradoIsolado [100] [] = true) := by decide +kernel

-- LO 1265/2009 | verificada_no_kernel | Art. 2 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_c5943d770c40fb7c_c0 : String := "Art. 2º - O Chefe do Poder Executivo fica também autorizado a\ncelebrar Termo de Concessão do Direito Real de Uso, o qual disporá sobre as condições,\n"
private def par_isolado_c5943d770c40fb7c_c1 : String := "obrigações e responsabilidades do vencedor do certame, visando o cumprimento do\nestabelecido e da legislação aplicável. \n"
private def par_isolado_c5943d770c40fb7c_c2 : String := " § 1.º Antes da entrega da posse do bem será lavrado Termo de Vistoria\npela autoridade competente, individualizando benfeitorias ou itens que porventura estejam\nagregados ao mesmo.\n"
private def par_isolado_c5943d770c40fb7c_c3 : String := "Art. 3º  A Concessão do Direito Real de Uso poderá ser efetuada por"
def par_isolado_c5943d770c40fb7c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2009-09-09;1265", sourceId := 104128349, snapshot := "txt/104128349.txt", sha256 := "5cae7e6d56c380e01b4650c5210f01901152f2dec9eaeb14f2c911bdca0260c5", trechoExato := "", inicio := 1397, fim := 1915, linhaInicio := 21, linhaFim := 28, ponteiroJson := "", trechoPartes := [par_isolado_c5943d770c40fb7c_c0, par_isolado_c5943d770c40fb7c_c1, par_isolado_c5943d770c40fb7c_c2, par_isolado_c5943d770c40fb7c_c3] }
private def par_isolado_c5943d770c40fb7c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 149, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem par_isolado_c5943d770c40fb7c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_c5943d770c40fb7c_c0 = some (par_isolado_c5943d770c40fb7c_s0, [(.cabecalho .artigo 200 false, false), (.texto, false)]) := by decide +kernel
private def par_isolado_c5943d770c40fb7c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 270, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_c5943d770c40fb7c_p1 : BrLaw.Evidencia.escanearParte par_isolado_c5943d770c40fb7c_s0 par_isolado_c5943d770c40fb7c_c1 = some (par_isolado_c5943d770c40fb7c_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_c5943d770c40fb7c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 451, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_c5943d770c40fb7c_p2 : BrLaw.Evidencia.escanearParte par_isolado_c5943d770c40fb7c_s1 par_isolado_c5943d770c40fb7c_c2 = some (par_isolado_c5943d770c40fb7c_s2, [(.cabecalho .paragrafo 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_c5943d770c40fb7c_f3 : List Char := [Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 85, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def par_isolado_c5943d770c40fb7c_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_c5943d770c40fb7c_f3 :: par_isolado_c5943d770c40fb7c_s2.curFragsRev, charCount := 518, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_c5943d770c40fb7c_p3 : BrLaw.Evidencia.escanearParte par_isolado_c5943d770c40fb7c_s2 par_isolado_c5943d770c40fb7c_c3 = some (par_isolado_c5943d770c40fb7c_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_c5943d770c40fb7c_s2) (p := par_isolado_c5943d770c40fb7c_c3) (frag := par_isolado_c5943d770c40fb7c_f3) (n := 67) (by decide +kernel) rfl (by decide)
private theorem par_isolado_c5943d770c40fb7c_fim : BrLaw.Evidencia.finalizarScan par_isolado_c5943d770c40fb7c_s3 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem par_isolado_c5943d770c40fb7c : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_c5943d770c40fb7c_evidencia 200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_c5943d770c40fb7c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_c5943d770c40fb7c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_c5943d770c40fb7c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_c5943d770c40fb7c_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_c5943d770c40fb7c_s3)))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_c5943d770c40fb7c_fim (by decide +kernel)

-- LO 750/2002 | nao_verificada | Art. 3 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
def par_isolado_f44a13292316ded7_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_isolado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2002-05-22;750", sourceId := 372456211, snapshot := "txt/372456211.txt", sha256 := "a61f89c164564124484b6c5f48388f4159897e8a53c4f86eca3b7888461b876c", trechoExato := "§1-  Os valores da receita e despesa apresentadas no Projeto de Lei Orçamentária  Anual", inicio := 2253, fim := 2340, linhaInicio := 41, linhaFim := 41, ponteiroJson := "" }]
theorem par_isolado_f44a13292316ded7 : BrLaw.Evidencia.RegraSobreDadosExtraidos par_isolado_f44a13292316ded7_evidencias (BrLaw.Regras.paragrafoNumeradoIsolado [100] [] = true) := by decide +kernel

end BrLaw.Achados.Nsr
