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

-- LO 1537/2019 | verificada_no_kernel | Salto na numeração de artigos: Art. 5 seguido de Art. 7
private def salto_art_d832830908929cff_c0 : String := "Art. 5º. A Conferência será convocada pelo Conselho Municipal dos Direitos\nda Criança e do Adolescente - CMDCA, em período determinado pelo Conselho Na-\n"
private def salto_art_d832830908929cff_c1 : String := "cional dos Direitos da Criança e do Adolescente - CONANDA, ou por iniciativa pró-\npria, através de edital de convocação, publicado com antecedência mínima de 15\n"
private def salto_art_d832830908929cff_c2 : String := "(quinze) dias, no qual constará o Regulamento da Conferência.\n\nRua Dr. Oswaldo Cruz, 555 - Fone/Fax (45) 3256-8000 - CEP 85.998-000 - Mercedes - PR\n"
private def salto_art_d832830908929cff_c3 : String := "e-mail: mercedes(Omercedes.pr.gov.br - CNPJ 95.719.373/0001-23\nwww.mercedes.pr.gov.br\n\nMunicípio de Mercedes\nEstado do Paraná\n\n"
private def salto_art_d832830908929cff_c4 : String := "E 8 1º. Para a realização da Conferência, o Conselho Municipal dos Direitos da\nCriança e do Adolescente - CMDCA constituirá comissão organizadora paritária, ga-\n"
private def salto_art_d832830908929cff_c5 : String := "rantindo a participação de adolescentes.\n\n8 2º. Cabe ao Poder Público garantir as condições técnicas e materiais para\nÉ realização da Conferência.\n\n"
private def salto_art_d832830908929cff_c6 : String := "e Art. 6º. A convocação da Conferência deve ser amplamente divulgada nos\nprincipais meios de comunicação de massa.\n\n"
private def salto_art_d832830908929cff_c7 : String := "Art. 7º. Os delegados da Conferência Municipal dos Direitos da Criança e do"
def salto_art_d832830908929cff_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-03-19;1537", sourceId := 246532394704, snapshot := "txt/246532394704.txt", sha256 := "d3ccad436eb259dd9f8b076f62ea4d0c055af8dbd3697a2a6877774e446e8706", trechoExato := "", inicio := 3636, fim := 4725, linhaInicio := 104, linhaFim := 127, ponteiroJson := "", trechoPartes := [salto_art_d832830908929cff_c0, salto_art_d832830908929cff_c1, salto_art_d832830908929cff_c2, salto_art_d832830908929cff_c3, salto_art_d832830908929cff_c4, salto_art_d832830908929cff_c5, salto_art_d832830908929cff_c6, salto_art_d832830908929cff_c7] }
private def salto_art_d832830908929cff_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 153, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_d832830908929cff_c0 = some (salto_art_d832830908929cff_s0, [(.cabecalho .artigo 500 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_d832830908929cff_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 314, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p1 : BrLaw.Evidencia.escanearParte salto_art_d832830908929cff_s0 salto_art_d832830908929cff_c1 = some (salto_art_d832830908929cff_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d832830908929cff_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 462, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p2 : BrLaw.Evidencia.escanearParte salto_art_d832830908929cff_s1 salto_art_d832830908929cff_c2 = some (salto_art_d832830908929cff_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d832830908929cff_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 589, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p3 : BrLaw.Evidencia.escanearParte salto_art_d832830908929cff_s2 salto_art_d832830908929cff_c3 = some (salto_art_d832830908929cff_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d832830908929cff_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 750, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p4 : BrLaw.Evidencia.escanearParte salto_art_d832830908929cff_s3 salto_art_d832830908929cff_c4 = some (salto_art_d832830908929cff_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d832830908929cff_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 898, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p5 : BrLaw.Evidencia.escanearParte salto_art_d832830908929cff_s4 salto_art_d832830908929cff_c5 = some (salto_art_d832830908929cff_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d832830908929cff_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1014, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p6 : BrLaw.Evidencia.escanearParte salto_art_d832830908929cff_s5 salto_art_d832830908929cff_c6 = some (salto_art_d832830908929cff_s6, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d832830908929cff_f7 : List Char := [Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 46, Char.ofNat 186, Char.ofNat 55, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_d832830908929cff_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_d832830908929cff_f7 :: salto_art_d832830908929cff_s6.curFragsRev, charCount := 1089, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d832830908929cff_p7 : BrLaw.Evidencia.escanearParte salto_art_d832830908929cff_s6 salto_art_d832830908929cff_c7 = some (salto_art_d832830908929cff_s7, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_d832830908929cff_s6) (p := salto_art_d832830908929cff_c7) (frag := salto_art_d832830908929cff_f7) (n := 75) (by decide +kernel) rfl (by decide)
private theorem salto_art_d832830908929cff_fim : BrLaw.Evidencia.finalizarScan salto_art_d832830908929cff_s7 = some (.cabecalho .artigo 700 false, false) := by decide +kernel
theorem salto_art_d832830908929cff : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_d832830908929cff_evidencia .artigo 500 700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d832830908929cff_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_d832830908929cff_s7)))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_d832830908929cff_fim (by decide +kernel)

end BrLaw.Achados.Mer
