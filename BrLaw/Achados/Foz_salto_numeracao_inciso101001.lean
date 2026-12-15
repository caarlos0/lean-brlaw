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

-- LO 4981/2021 | verificada_no_kernel | Salto na numeração de incisos em Art. 10: II seguido de IV
def salto_inc_3c20c4891b7e9dda_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2021-04-27;4981", sourceId := 1097, snapshot := "txt/1097.txt", sha256 := "d96426c57bf306bc62e4d793762d554a82312db885a832cbef3a10a52befd849", trechoExato := "II - estudantes que não sejam emancipados;\n\nIV - pais de alunos ou representantes da sociedade civil que:", inicio := 8007, fim := 8112, linhaInicio := 210, linhaFim := 212, ponteiroJson := "" }
theorem salto_inc_3c20c4891b7e9dda : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3c20c4891b7e9dda_evidencia .inciso 200 400 := by decide +kernel

-- LO 4592/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_717000a09f8824ea_c0 : String := "I - iluminai' sel'S prúlios   com luzes de cor roxa:\n\n            1I - plOmover palestms e atividades edllca:iva~::\n\n"
private def salto_inc_717000a09f8824ea_c1 : String := "            111 - veicular a campanha      nas mídias iàlada. escriw e virtual:\n\n            IV - reaiizar eventos diversos."
def salto_inc_717000a09f8824ea_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-03-05;4592", sourceId := 272, snapshot := "txt/272.txt", sha256 := "7f3061d7e5521449cdaa70bb111048eea8764009fc780700df9bd7b52955b14b", trechoExato := "", inicio := 1783, fim := 2024, linhaInicio := 28, linhaFim := 34, ponteiroJson := "", trechoPartes := [salto_inc_717000a09f8824ea_c0, salto_inc_717000a09f8824ea_c1] }
private def salto_inc_717000a09f8824ea_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 117, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_717000a09f8824ea_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_717000a09f8824ea_c0 = some (salto_inc_717000a09f8824ea_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_717000a09f8824ea_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 105, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 241, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_717000a09f8824ea_p1 : BrLaw.Evidencia.escanearParte salto_inc_717000a09f8824ea_s0 salto_inc_717000a09f8824ea_c1 = some (salto_inc_717000a09f8824ea_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_717000a09f8824ea_fim : BrLaw.Evidencia.finalizarScan salto_inc_717000a09f8824ea_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_717000a09f8824ea : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_717000a09f8824ea_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_717000a09f8824ea_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_717000a09f8824ea_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_717000a09f8824ea_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_717000a09f8824ea_fim (by decide +kernel)

-- LO 4573/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 19: II seguido de IV
def salto_inc_95650b23cc7c127b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-12-19;4573", sourceId := 262, snapshot := "txt/262.txt", sha256 := "95d3f6120695ec0ea10719a928ec03dbed37b40a554ad08afd3822fb40e9fc4a", trechoExato := "II - conhecimento prévio dos fatores de avaliação pelos servidores; e\nIV - conhecimento pelo servidor do resultado da sua avaliação.", inicio := 11177, fim := 11309, linhaInicio := 264, linhaFim := 265, ponteiroJson := "" }
theorem salto_inc_95650b23cc7c127b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_95650b23cc7c127b_evidencia .inciso 200 400 := by decide +kernel

-- RES 30/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 47: II seguido de IV
def salto_inc_ea5dd16fb0d215ad_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2005-09-16;30", sourceId := 3828, snapshot := "txt/3828.txt", sha256 := "8b72ab4dee289aaccddb869dc2a1ddc52206c1e41d48d42d27b36ce5407a0f24", trechoExato := "II - contratos, ajustes, convênios e consórcios;\n\nHI - criação de entidades da administração indireta ou de fundações;\n\nIV - alienação e aquisição de bens imóveis;", inicio := 28456, fim := 28619, linhaInicio := 775, linhaFim := 779, ponteiroJson := "" }
theorem salto_inc_ea5dd16fb0d215ad : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ea5dd16fb0d215ad_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Foz
