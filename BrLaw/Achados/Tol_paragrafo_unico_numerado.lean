import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 22/2018 | verificada_no_kernel | Art. 4 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_4ea2c30685ef728d_c0 : String := "Art. 4º − O cofinanciamento dos Serviços Socioassistenciais dar-\nse-á de acordo com as normas estabelecidas pelo Decreto nº 985/2016 e em suas\nalterações.\n\n"
private def par_isolado_4ea2c30685ef728d_c1 : String := "             § 1º – Os valores das metas por piso, nos termos do disposto nesta\nLei, são os constantes da seguinte tabela:\n\n\n"
private def par_isolado_4ea2c30685ef728d_c2 : String := "                                                 Identificação dos Pisos\n                                                                                Valor unitário da meta\n"
private def par_isolado_4ea2c30685ef728d_c3 : String := "      Serviço Socioassistencial Tipificado            Municipais de\n                                                                                         (R$)\n"
private def par_isolado_4ea2c30685ef728d_c4 : String := "                                                    cofinanciamento\n\n\n Convivência e Fortalecimento de Vínculos de   Piso Básico Municipal       de\n"
private def par_isolado_4ea2c30685ef728d_c5 : String := "                                                                                      R$ 94,67\n Crianças e Adolescentes                       Convivência – PBMC\n\n"
private def par_isolado_4ea2c30685ef728d_c6 : String := "                                               Piso Básico Municipal para\n Proteção Social Básica no Domicílio para      Pessoa com Deficiência (PcD)           R$ 157,61\n"
private def par_isolado_4ea2c30685ef728d_c7 : String := " Pessoa com Deficiência                        ou Pessoa Idosa – PBM\n                                               PcD/Idoso\n"
private def par_isolado_4ea2c30685ef728d_c8 : String := "                                               Piso de Alta Complexidade\n Acolhimento Institucional para Pessoa Idosa   Municipal para Pessoa Idosa –          R$ 540,96\n"
private def par_isolado_4ea2c30685ef728d_c9 : String := "                                               PACM Idoso\n\n\n            Art. 5º – Os serviços, programas e projetos cofinanciados nos"
def par_isolado_4ea2c30685ef728d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-03-27;22", sourceId := 1253, snapshot := "txt/1253.txt", sha256 := "88d07fa80d5c9eb7f666b13a81a40ead2d5153046200fc7d403c6ebf65ab9af8", trechoExato := "", inicio := 2903, fim := 4430, linhaInicio := 55, linhaFim := 83, ponteiroJson := "", trechoPartes := [par_isolado_4ea2c30685ef728d_c0, par_isolado_4ea2c30685ef728d_c1, par_isolado_4ea2c30685ef728d_c2, par_isolado_4ea2c30685ef728d_c3, par_isolado_4ea2c30685ef728d_c4, par_isolado_4ea2c30685ef728d_c5, par_isolado_4ea2c30685ef728d_c6, par_isolado_4ea2c30685ef728d_c7, par_isolado_4ea2c30685ef728d_c8, par_isolado_4ea2c30685ef728d_c9] }
private def par_isolado_4ea2c30685ef728d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_4ea2c30685ef728d_c0 = some (par_isolado_4ea2c30685ef728d_s0, [(.cabecalho .artigo 400 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 281, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p1 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s0 par_isolado_4ea2c30685ef728d_c1 = some (par_isolado_4ea2c30685ef728d_s1, [(.cabecalho .paragrafo 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 457, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p2 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s1 par_isolado_4ea2c30685ef728d_c2 = some (par_isolado_4ea2c30685ef728d_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 619, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p3 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s2 par_isolado_4ea2c30685ef728d_c3 = some (par_isolado_4ea2c30685ef728d_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 767, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p4 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s3 par_isolado_4ea2c30685ef728d_c4 = some (par_isolado_4ea2c30685ef728d_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 929, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p5 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s4 par_isolado_4ea2c30685ef728d_c5 = some (par_isolado_4ea2c30685ef728d_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1099, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p6 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s5 par_isolado_4ea2c30685ef728d_c6 = some (par_isolado_4ea2c30685ef728d_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1225, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p7 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s6 par_isolado_4ea2c30685ef728d_c7 = some (par_isolado_4ea2c30685ef728d_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1394, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p8 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s7 par_isolado_4ea2c30685ef728d_c8 = some (par_isolado_4ea2c30685ef728d_s8, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_4ea2c30685ef728d_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 102, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 231, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 186, Char.ofNat 53, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 1527, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_4ea2c30685ef728d_p9 : BrLaw.Evidencia.escanearParte par_isolado_4ea2c30685ef728d_s8 par_isolado_4ea2c30685ef728d_c9 = some (par_isolado_4ea2c30685ef728d_s9, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem par_isolado_4ea2c30685ef728d_fim : BrLaw.Evidencia.finalizarScan par_isolado_4ea2c30685ef728d_s9 = some (.cabecalho .artigo 500 false, false) := by decide +kernel
theorem par_isolado_4ea2c30685ef728d : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_4ea2c30685ef728d_evidencia 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_4ea2c30685ef728d_p9 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_4ea2c30685ef728d_s9)))))))))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_4ea2c30685ef728d_fim (by decide +kernel)

-- LO 2230/2016 | nao_verificada | Art. 170 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
def par_isolado_afed9b7411658b6c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_isolado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-08-30;2230", sourceId := 907, snapshot := "txt/907.txt", sha256 := "076bcdd76eb3881cd219a0dc4270cbfafd0906290180ff5a5e8b11c312ec4c4e", trechoExato := "§ 1º – Além do cadastramento e licenciamento, a concessão de autorização", inicio := 3081, fim := 3153, linhaInicio := 71, linhaFim := 71, ponteiroJson := "" }]
theorem par_isolado_afed9b7411658b6c : BrLaw.Evidencia.RegraSobreDadosExtraidos par_isolado_afed9b7411658b6c_evidencias (BrLaw.Regras.paragrafoNumeradoIsolado [100] [] = true) := by decide +kernel

end BrLaw.Achados.Tol
