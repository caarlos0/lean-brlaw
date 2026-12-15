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

-- RES 15/2003 | verificada_no_kernel | Salto na numeração de alíneas em Art. 13, inciso V: f) seguida de h)
private def salto_ali_0c8f3bd0e47f404d_c0 : String := "f) controlar os trabalhos de digitação, operação e controle dos serviços em execução;\n\n£) supervisionar a estrutura física da rede lógica de computadores, solicitando e\n"
private def salto_ali_0c8f3bd0e47f404d_c1 : String := "providenciando os reparos e melhorias que se fizerem necessários;\n\nh) exercer outras atribuições afins."
def salto_ali_0c8f3bd0e47f404d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2003-06-17;15", sourceId := 3661, snapshot := "txt/3661.txt", sha256 := "ff7ace70cd9f51cadfa8d750f0816ce867abc6b3168110136064bbc703b7a78a", trechoExato := "", inicio := 18812, fim := 19084, linhaInicio := 519, linhaFim := 524, ponteiroJson := "", trechoPartes := [salto_ali_0c8f3bd0e47f404d_c0, salto_ali_0c8f3bd0e47f404d_c1] }
private def salto_ali_0c8f3bd0e47f404d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 169, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem salto_ali_0c8f3bd0e47f404d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_0c8f3bd0e47f404d_c0 = some (salto_ali_0c8f3bd0e47f404d_s0, [(.cabecalho .alinea 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_0c8f3bd0e47f404d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 102, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 117, Char.ofNat 98, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 99, Char.ofNat 114, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 41, Char.ofNat 104]], charCount := 272, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_0c8f3bd0e47f404d_p1 : BrLaw.Evidencia.escanearParte salto_ali_0c8f3bd0e47f404d_s0 salto_ali_0c8f3bd0e47f404d_c1 = some (salto_ali_0c8f3bd0e47f404d_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_ali_0c8f3bd0e47f404d_fim : BrLaw.Evidencia.finalizarScan salto_ali_0c8f3bd0e47f404d_s1 = some (.cabecalho .alinea 800 false, false) := by decide +kernel
theorem salto_ali_0c8f3bd0e47f404d : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_0c8f3bd0e47f404d_evidencia .alinea 600 800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_0c8f3bd0e47f404d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_0c8f3bd0e47f404d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_0c8f3bd0e47f404d_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_0c8f3bd0e47f404d_fim (by decide +kernel)

-- LO 4953/2020 | verificada_no_kernel | Salto na numeração de alíneas em Art. 28, inciso VI: f) seguida de h)
def salto_ali_2f63ecfb3bbc7b99_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-12-18;4953", sourceId := 819, snapshot := "txt/819.txt", sha256 := "9b42be8626fae75b9b1706b948dca2583b0d8244884ca9a6888d563b9cc1d779", trechoExato := "f) em domingos ou feriados;\n\n£g) à noite;\n\nh) em situações de calamidade devidamente reconhecidas;", inicio := 16303, fim := 16401, linhaInicio := 390, linhaFim := 394, ponteiroJson := "" }
theorem salto_ali_2f63ecfb3bbc7b99 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_2f63ecfb3bbc7b99_evidencia .alinea 600 800 := by decide +kernel

-- LO 3702/2010 | verificada_no_kernel | Salto na numeração de alíneas em Art. 4, inciso I: f) seguida de h)
def salto_ali_30bbecc797582bdd_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2010-06-02;3702", sourceId := 2135, snapshot := "txt/2135.txt", sha256 := "10d08a261de9f959f4ff9a2947b0b808004bcb33b2843ece2e5ec71ef144711f", trechoExato := "f) Taxa de Vigilância Sanitária;\n\n£g) Licença para execução de obras;\n\nESTADO DO PARANÁ\n\n———\n\n.Lei nº 3.702 — fl. 03\nh) Taxa de Verificação de Regular Funcionamento;", inicio := 3931, fim := 4096, linhaInicio := 110, linhaFim := 119, ponteiroJson := "" }
theorem salto_ali_30bbecc797582bdd : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_30bbecc797582bdd_evidencia .alinea 600 800 := by decide +kernel

-- RES 15/2003 | verificada_no_kernel | Salto na numeração de alíneas em Art. 17, inciso I: d) seguida de f)
private def salto_ali_9069136861b398d4_c0 : String := "d) promover e supervisionar a realização de estudos, pesquisas e análises em apoio à\nelaboração de proposições legislativas e demais documentos solicitados pelos Vereadores;\n\n"
private def salto_ali_9069136861b398d4_c1 : String := "C e) providenciar o encaminhamento para protocolo e tramitação das proposições\nelaboradas;\n\nf) organizar e manter atualizado arquivo de documentos expedidos e elaborados pela"
def salto_ali_9069136861b398d4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2003-06-17;15", sourceId := 3661, snapshot := "txt/3661.txt", sha256 := "ff7ace70cd9f51cadfa8d750f0816ce867abc6b3168110136064bbc703b7a78a", trechoExato := "", inicio := 27477, fim := 27826, linhaInicio := 742, linhaFim := 748, ponteiroJson := "", trechoPartes := [salto_ali_9069136861b398d4_c0, salto_ali_9069136861b398d4_c1] }
private def salto_ali_9069136861b398d4_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 175, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_9069136861b398d4_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_9069136861b398d4_c0 = some (salto_ali_9069136861b398d4_s0, [(.cabecalho .alinea 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_9069136861b398d4_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 103, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 41, Char.ofNat 102]], charCount := 349, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_9069136861b398d4_p1 : BrLaw.Evidencia.escanearParte salto_ali_9069136861b398d4_s0 salto_ali_9069136861b398d4_c1 = some (salto_ali_9069136861b398d4_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_ali_9069136861b398d4_fim : BrLaw.Evidencia.finalizarScan salto_ali_9069136861b398d4_s1 = some (.cabecalho .alinea 600 false, false) := by decide +kernel
theorem salto_ali_9069136861b398d4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_9069136861b398d4_evidencia .alinea 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_9069136861b398d4_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_9069136861b398d4_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_9069136861b398d4_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_9069136861b398d4_fim (by decide +kernel)

-- LO 2983/2004 | verificada_no_kernel | Salto na numeração de alíneas em Art. 1, inciso I: d) seguida de f)
def salto_ali_981a3dbe4b0bf0fc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2004-10-22;2983", sourceId := 4893, snapshot := "txt/4893.txt", sha256 := "df194b34cd9065c39735ee482a55c7d999017606af2742fd251ab653d58b58a0", trechoExato := "d) teatro;\ne e) circo;\nf) cinema;", inicio := 1714, fim := 1747, linhaInicio := 49, linhaFim := 51, ponteiroJson := "" }
theorem salto_ali_981a3dbe4b0bf0fc : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_981a3dbe4b0bf0fc_evidencia .alinea 400 600 := by decide +kernel

-- LO 3654/2009 | verificada_no_kernel | Salto na numeração de alíneas em Art. 7, inciso I: b) seguida de e)
private def salto_ali_df0e96d70e9dc59e_c0 : String := "b) 30% (trinta por cento) de membros eleitos pelos demais integrantes do Conselho de\nAdministração, dentre pessoas de notória capacidade profissional e reconhecida idoneidade moral\n"
private def salto_ali_df0e96d70e9dc59e_c1 : String := "do Município de Foz do Iguaçu; e\n\ne) 10% (dez por cento) de membros eleitos pelos empregados da entidade."
def salto_ali_df0e96d70e9dc59e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2009-12-21;3654", sourceId := 4277, snapshot := "txt/4277.txt", sha256 := "dbba8e0edd2d312d31730820ae7d9f4ad2227277bb8167f0e53df3fa1de971dd", trechoExato := "", inicio := 3842, fim := 4128, linhaInicio := 103, linhaFim := 107, ponteiroJson := "", trechoPartes := [salto_ali_df0e96d70e9dc59e_c0, salto_ali_df0e96d70e9dc59e_c1] }
private def salto_ali_df0e96d70e9dc59e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_df0e96d70e9dc59e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_df0e96d70e9dc59e_c0 = some (salto_ali_df0e96d70e9dc59e_s0, [(.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_ali_df0e96d70e9dc59e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 98, Char.ofNat 109, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 41, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 122, Char.ofNat 101, Char.ofNat 100, Char.ofNat 40, Char.ofNat 32, Char.ofNat 37, Char.ofNat 48, Char.ofNat 49, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]], charCount := 286, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem salto_ali_df0e96d70e9dc59e_p1 : BrLaw.Evidencia.escanearParte salto_ali_df0e96d70e9dc59e_s0 salto_ali_df0e96d70e9dc59e_c1 = some (salto_ali_df0e96d70e9dc59e_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_ali_df0e96d70e9dc59e_fim : BrLaw.Evidencia.finalizarScan salto_ali_df0e96d70e9dc59e_s1 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem salto_ali_df0e96d70e9dc59e : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_df0e96d70e9dc59e_evidencia .alinea 200 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_df0e96d70e9dc59e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_df0e96d70e9dc59e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_df0e96d70e9dc59e_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_df0e96d70e9dc59e_fim (by decide +kernel)

-- LO 4773/2019 | verificada_no_kernel | Salto na numeração de alíneas em Art. 8, inciso I: a) seguida de c)
def salto_ali_eeb146afbb09bb71_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-09-10;4773", sourceId := 431, snapshot := "txt/431.txt", sha256 := "b9d3c2afde82ef3ce065519473f023b61087be733a49c45cd5c1a56c5e99fb7a", trechoExato := "a) local de atendimento (a exemplo: nome da clínica, hospital, consultório);\n| b) nome completo do filho com deficiência;\nc) diagnóstico do grau da deficiência;", inicio := 4839, fim := 4999, linhaInicio := 92, linhaFim := 94, ponteiroJson := "" }
theorem salto_ali_eeb146afbb09bb71 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_eeb146afbb09bb71_evidencia .alinea 100 300 := by decide +kernel

end BrLaw.Achados.Foz
