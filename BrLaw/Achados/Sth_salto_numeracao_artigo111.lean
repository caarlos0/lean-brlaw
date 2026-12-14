import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3084/2023 | verificada_no_kernel | Salto na numeração de artigos: Art. 12 seguido de Art. 14
private def salto_art_f2c54de1552f953c_c0 : String := "Art. 12. Para nomeação dos Cargos em Comissão e Agentes\nPolíticos o Chefe do Executivo Municipal deverá observar se os ocupantes possuem\n"
private def salto_art_f2c54de1552f953c_c1 : String := "capacidade de gestão e liderança, quando o cargo assim exigir, bem como»\nconhecimento das políticas públicas de interesse social, para que atuem em/total\n"
private def salto_art_f2c54de1552f953c_c2 : String := "consonância e de forma uníssona com os interesses da Administração. E”\n\n4\nRua Paraguai, 1401 - Caixa Postal 03 - Fone/Fax (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\n"
private def salto_art_f2c54de1552f953c_c3 : String := "Home Page: http://www .santahelena.pr.gov.br\n\n— 1 Município de Santa Helena\n\nERA Estado do Paraná - CNPJ - 76.206.457/0001-19\nE)\nNy, o\n“G TA HELEN : :\n"
private def salto_art_f2c54de1552f953c_c4 : String := "“E Art. 13. Para preenchimento dos cargos, o Chefe do Poder Executivo\npriorizará preferencialmente servidores efetivos da Municipalidade no percentual de\n"
private def salto_art_f2c54de1552f953c_c5 : String := "30% (trinta por cento) das vagas, mediante atendimento de requisitos legais inerentes\n\nao cargo a ser ocupado.\n\nArt. 14. Não havendo no quadro efetivo da Municipalidade,"
def salto_art_f2c54de1552f953c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-05-25;3084", sourceId := 771, snapshot := "txt/771.txt", sha256 := "025ea65b78b2bfbdcfce42bf8ea44744a1cb5b920b254197d3f03dbabf55c035", trechoExato := "", inicio := 7788, fim := 8730, linhaInicio := 209, linhaFim := 231, ponteiroJson := "", trechoPartes := [salto_art_f2c54de1552f953c_c0, salto_art_f2c54de1552f953c_c1, salto_art_f2c54de1552f953c_c2, salto_art_f2c54de1552f953c_c3, salto_art_f2c54de1552f953c_c4, salto_art_f2c54de1552f953c_c5] }
private def salto_art_f2c54de1552f953c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 137, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_f2c54de1552f953c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_f2c54de1552f953c_c0 = some (salto_art_f2c54de1552f953c_s0, [(.cabecalho .artigo 1200 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_f2c54de1552f953c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 291, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_f2c54de1552f953c_p1 : BrLaw.Evidencia.escanearParte salto_art_f2c54de1552f953c_s0 salto_art_f2c54de1552f953c_c1 = some (salto_art_f2c54de1552f953c_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_f2c54de1552f953c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 468, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_f2c54de1552f953c_p2 : BrLaw.Evidencia.escanearParte salto_art_f2c54de1552f953c_s1 salto_art_f2c54de1552f953c_c2 = some (salto_art_f2c54de1552f953c_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_f2c54de1552f953c_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 619, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem salto_art_f2c54de1552f953c_p3 : BrLaw.Evidencia.escanearParte salto_art_f2c54de1552f953c_s2 salto_art_f2c54de1552f953c_c3 = some (salto_art_f2c54de1552f953c_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_f2c54de1552f953c_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 773, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem salto_art_f2c54de1552f953c_p4 : BrLaw.Evidencia.escanearParte salto_art_f2c54de1552f953c_s3 salto_art_f2c54de1552f953c_c4 = some (salto_art_f2c54de1552f953c_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_f2c54de1552f953c_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 97, Char.ofNat 104, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 78, Char.ofNat 32, Char.ofNat 46, Char.ofNat 52, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 942, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem salto_art_f2c54de1552f953c_p5 : BrLaw.Evidencia.escanearParte salto_art_f2c54de1552f953c_s4 salto_art_f2c54de1552f953c_c5 = some (salto_art_f2c54de1552f953c_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_f2c54de1552f953c_fim : BrLaw.Evidencia.finalizarScan salto_art_f2c54de1552f953c_s5 = some (.cabecalho .artigo 1400 false, false) := by decide +kernel
theorem salto_art_f2c54de1552f953c : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_f2c54de1552f953c_evidencia .artigo 1200 1400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_f2c54de1552f953c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_f2c54de1552f953c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_f2c54de1552f953c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_f2c54de1552f953c_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_f2c54de1552f953c_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_f2c54de1552f953c_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_f2c54de1552f953c_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_f2c54de1552f953c_fim (by decide +kernel)

end BrLaw.Achados.Sth
