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

-- LO 1646/2020 | verificada_no_kernel | Salto na numeração de artigos: Art. 3 seguido de Art. 5
private def salto_art_fe84ab5b9cfcf93e_c0 : String := "Art. 3º. Qualquer infração às obrigações assumidas pela concessionária será\ncausa para a revogação da concessão, em regular procedimento administrativo em\n"
private def salto_art_fe84ab5b9cfcf93e_c1 : String := "que assegurado o contraditório e a ampla defesa, revertendo a posse do imóvel ao\nMunicípio de Mercedes, sem que caiba qualquer indenização por quaisquer\n"
private def salto_art_fe84ab5b9cfcf93e_c2 : String := "benfeitorias ou melhoramentos realizados no imóvel, inclusive no caso do\nencerramento ou extinção das atividades da empresa.\n\n"
private def salto_art_fe84ab5b9cfcf93e_c3 : String := "Rua Dr. Oswaldo Cruz, 555 - Fone/Fax (45) 3256-8000 - CEP 85.998-000 - Mercedes - PR\n\ne-mail: mercedes(Omercedes.pr.gov.br - CNPJ 95.719.373/0001-23 UR\nwww.mercedes.pr.gov.br\n\n"
private def salto_art_fe84ab5b9cfcf93e_c4 : String := "- E) Município de Mercedes\n\nÀ A upa Ea 4\n\nAM Ê\nPRE: Estado do Paraná\nEs\n\nÊ À presente Lei não afasta as disposições da Lei Ordinária n.º 1478, de\n"
private def salto_art_fe84ab5b9cfcf93e_c5 : String := "17 de novembro de 2017, cabendo ao Poder Executivo a opção pela forma em que\nse dará a concessão.\n\nArt. 5º Esta Lei entra em vigor na data de sua publicação."
def salto_art_fe84ab5b9cfcf93e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2020-09-29;1646", sourceId := 1036666990202, snapshot := "txt/1036666990202.txt", sha256 := "412800472da64e2234f4a5dfccca8462b0b81b52fc6d89f6114270d358d432a5", trechoExato := "", inicio := 1880, fim := 2793, linhaInicio := 46, linhaFim := 70, ponteiroJson := "", trechoPartes := [salto_art_fe84ab5b9cfcf93e_c0, salto_art_fe84ab5b9cfcf93e_c1, salto_art_fe84ab5b9cfcf93e_c2, salto_art_fe84ab5b9cfcf93e_c3, salto_art_fe84ab5b9cfcf93e_c4, salto_art_fe84ab5b9cfcf93e_c5] }
private def salto_art_fe84ab5b9cfcf93e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 155, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_fe84ab5b9cfcf93e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_fe84ab5b9cfcf93e_c0 = some (salto_art_fe84ab5b9cfcf93e_s0, [(.cabecalho .artigo 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_fe84ab5b9cfcf93e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 308, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_fe84ab5b9cfcf93e_p1 : BrLaw.Evidencia.escanearParte salto_art_fe84ab5b9cfcf93e_s0 salto_art_fe84ab5b9cfcf93e_c1 = some (salto_art_fe84ab5b9cfcf93e_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_fe84ab5b9cfcf93e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 434, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_art_fe84ab5b9cfcf93e_p2 : BrLaw.Evidencia.escanearParte salto_art_fe84ab5b9cfcf93e_s1 salto_art_fe84ab5b9cfcf93e_c2 = some (salto_art_fe84ab5b9cfcf93e_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_fe84ab5b9cfcf93e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 610, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_art_fe84ab5b9cfcf93e_p3 : BrLaw.Evidencia.escanearParte salto_art_fe84ab5b9cfcf93e_s2 salto_art_fe84ab5b9cfcf93e_c3 = some (salto_art_fe84ab5b9cfcf93e_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_fe84ab5b9cfcf93e_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 756, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem salto_art_fe84ab5b9cfcf93e_p4 : BrLaw.Evidencia.escanearParte salto_art_fe84ab5b9cfcf93e_s3 salto_art_fe84ab5b9cfcf93e_c4 = some (salto_art_fe84ab5b9cfcf93e_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_fe84ab5b9cfcf93e_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 186, Char.ofNat 53, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 913, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem salto_art_fe84ab5b9cfcf93e_p5 : BrLaw.Evidencia.escanearParte salto_art_fe84ab5b9cfcf93e_s4 salto_art_fe84ab5b9cfcf93e_c5 = some (salto_art_fe84ab5b9cfcf93e_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_fe84ab5b9cfcf93e_fim : BrLaw.Evidencia.finalizarScan salto_art_fe84ab5b9cfcf93e_s5 = some (.cabecalho .artigo 500 false, false) := by decide +kernel
theorem salto_art_fe84ab5b9cfcf93e : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_fe84ab5b9cfcf93e_evidencia .artigo 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_fe84ab5b9cfcf93e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_fe84ab5b9cfcf93e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_fe84ab5b9cfcf93e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_fe84ab5b9cfcf93e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_fe84ab5b9cfcf93e_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_fe84ab5b9cfcf93e_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_fe84ab5b9cfcf93e_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_fe84ab5b9cfcf93e_fim (by decide +kernel)

end BrLaw.Achados.Mer
