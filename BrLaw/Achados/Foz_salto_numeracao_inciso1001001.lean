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

-- RES 15/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 11: II seguido de IV
private def salto_inc_4ac0a008e90bc61e_c0 : String := "II — coordenar a revisão de métodos e processos de trabalho, a adoção de técnicas e\nprincípios de gerenciamento das atividades, a produção de manuais de procedimentos, bem como\n"
private def salto_inc_4ac0a008e90bc61e_c1 : String := "sua divulgação e implementação junto às unidades administrativas da Câmara;\n\nIN - coordenar a gestão de Recursos Humanos da Câmara, cumprindo e fazendo cumprir\n"
private def salto_inc_4ac0a008e90bc61e_c2 : String := "as políticas e planos de cargos e carreiras em vigor;\n\nIV — promover e coordenar as atividades e processos de recrutamento, seleção, admissão,"
def salto_inc_4ac0a008e90bc61e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2003-06-17;15", sourceId := 3661, snapshot := "txt/3661.txt", sha256 := "ff7ace70cd9f51cadfa8d750f0816ce867abc6b3168110136064bbc703b7a78a", trechoExato := "", inicio := 8198, fim := 8677, linhaInicio := 261, linhaFim := 268, ponteiroJson := "", trechoPartes := [salto_inc_4ac0a008e90bc61e_c0, salto_inc_4ac0a008e90bc61e_c1, salto_inc_4ac0a008e90bc61e_c2] }
private def salto_inc_4ac0a008e90bc61e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4ac0a008e90bc61e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_4ac0a008e90bc61e_c0 = some (salto_inc_4ac0a008e90bc61e_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4ac0a008e90bc61e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 337, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4ac0a008e90bc61e_p1 : BrLaw.Evidencia.escanearParte salto_inc_4ac0a008e90bc61e_s0 salto_inc_4ac0a008e90bc61e_c1 = some (salto_inc_4ac0a008e90bc61e_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4ac0a008e90bc61e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 115, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 117, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 479, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4ac0a008e90bc61e_p2 : BrLaw.Evidencia.escanearParte salto_inc_4ac0a008e90bc61e_s1 salto_inc_4ac0a008e90bc61e_c2 = some (salto_inc_4ac0a008e90bc61e_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_4ac0a008e90bc61e_fim : BrLaw.Evidencia.finalizarScan salto_inc_4ac0a008e90bc61e_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_4ac0a008e90bc61e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_4ac0a008e90bc61e_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4ac0a008e90bc61e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4ac0a008e90bc61e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4ac0a008e90bc61e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_4ac0a008e90bc61e_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_4ac0a008e90bc61e_fim (by decide +kernel)

-- LO 4953/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 94: II seguido de IV
def salto_inc_af7cc6d335f0cc78_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-12-18;4953", sourceId := 819, snapshot := "txt/819.txt", sha256 := "9b42be8626fae75b9b1706b948dca2583b0d8244884ca9a6888d563b9cc1d779", trechoExato := "II - as metas a serem atingidas;\n\nIV - o anexo com plano de trabalho, do qual constarão os cronogramas físico e financeiro", inicio := 55457, fim := 55579, linhaInicio := 1345, linhaFim := 1347, ponteiroJson := "" }
theorem salto_inc_af7cc6d335f0cc78 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_af7cc6d335f0cc78_evidencia .inciso 200 400 := by decide +kernel

-- LO 3637/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
private def salto_inc_f88c83aeea4093e8_c0 : String := "II - capacitar docentes e equipe pedagógica para a implementação das ações de discussão,\nprevenção, orientação e solução do problema;\n\n"
private def salto_inc_f88c83aeea4093e8_c1 : String := "HI - orientar os envolvidos em situação de \"bullying\", visando à recuperação da auto-\nestima, o pleno desenvolvimento e a convivência harmônica no ambiente escolar; e\n\n"
private def salto_inc_f88c83aeea4093e8_c2 : String := "IV - envolver a família no processo de construção da cultura de paz nas unidades escolares."
def salto_inc_f88c83aeea4093e8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2009-12-04;3637", sourceId := 4243, snapshot := "txt/4243.txt", sha256 := "bb79d74de01ee3b553b0826f2597736b6dd86fce3b858f06d0ff03c4415f892e", trechoExato := "", inicio := 1392, fim := 1786, linhaInicio := 39, linhaFim := 45, ponteiroJson := "", trechoPartes := [salto_inc_f88c83aeea4093e8_c0, salto_inc_f88c83aeea4093e8_c1, salto_inc_f88c83aeea4093e8_c2] }
private def salto_inc_f88c83aeea4093e8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 135, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_f88c83aeea4093e8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_f88c83aeea4093e8_c0 = some (salto_inc_f88c83aeea4093e8_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_f88c83aeea4093e8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 303, lineCount := 6, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_f88c83aeea4093e8_p1 : BrLaw.Evidencia.escanearParte salto_inc_f88c83aeea4093e8_s0 salto_inc_f88c83aeea4093e8_c1 = some (salto_inc_f88c83aeea4093e8_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_f88c83aeea4093e8_f2 : List Char := [Char.ofNat 46, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 122, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 237, Char.ofNat 109, Char.ofNat 97, Char.ofNat 102, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 108, Char.ofNat 111, Char.ofNat 118, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_f88c83aeea4093e8_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_f88c83aeea4093e8_f2 :: salto_inc_f88c83aeea4093e8_s1.curFragsRev, charCount := 394, lineCount := 6, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_f88c83aeea4093e8_p2 : BrLaw.Evidencia.escanearParte salto_inc_f88c83aeea4093e8_s1 salto_inc_f88c83aeea4093e8_c2 = some (salto_inc_f88c83aeea4093e8_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_f88c83aeea4093e8_s1) (p := salto_inc_f88c83aeea4093e8_c2) (frag := salto_inc_f88c83aeea4093e8_f2) (n := 91) (by decide +kernel) rfl (by decide)
private theorem salto_inc_f88c83aeea4093e8_fim : BrLaw.Evidencia.finalizarScan salto_inc_f88c83aeea4093e8_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_f88c83aeea4093e8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_f88c83aeea4093e8_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f88c83aeea4093e8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f88c83aeea4093e8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f88c83aeea4093e8_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_f88c83aeea4093e8_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_f88c83aeea4093e8_fim (by decide +kernel)

end BrLaw.Achados.Foz
