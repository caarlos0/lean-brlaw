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

-- LO 3084/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 55: V seguido de VII
private def salto_inc_5592f5d867920e17_c0 : String := "V- repassar a agenda do Vice-Prefeito ao responsável pela\norganização do cerimonial público;\n\nVI-coordenar e agendar compromissos do Vice-Prefeito;\n"
private def salto_inc_5592f5d867920e17_c1 : String := "VII- manter o Vice-Prefeito informado sobre noticiários de interesse;"
def salto_inc_5592f5d867920e17_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-05-25;3084", sourceId := 771, snapshot := "txt/771.txt", sha256 := "025ea65b78b2bfbdcfce42bf8ea44744a1cb5b920b254197d3f03dbabf55c035", trechoExato := "", inicio := 41523, fim := 41740, linhaInicio := 1116, linhaFim := 1120, ponteiroJson := "", trechoPartes := [salto_inc_5592f5d867920e17_c0, salto_inc_5592f5d867920e17_c1] }
private def salto_inc_5592f5d867920e17_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 148, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5592f5d867920e17_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5592f5d867920e17_c0 = some (salto_inc_5592f5d867920e17_s0, [(.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5592f5d867920e17_f1 : List Char := [Char.ofNat 59, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 80, Char.ofNat 45, Char.ofNat 101, Char.ofNat 99, Char.ofNat 105, Char.ofNat 86, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 45, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def salto_inc_5592f5d867920e17_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_5592f5d867920e17_f1 :: salto_inc_5592f5d867920e17_s0.curFragsRev, charCount := 217, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5592f5d867920e17_p1 : BrLaw.Evidencia.escanearParte salto_inc_5592f5d867920e17_s0 salto_inc_5592f5d867920e17_c1 = some (salto_inc_5592f5d867920e17_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_5592f5d867920e17_s0) (p := salto_inc_5592f5d867920e17_c1) (frag := salto_inc_5592f5d867920e17_f1) (n := 69) (by decide +kernel) rfl (by decide)
private theorem salto_inc_5592f5d867920e17_fim : BrLaw.Evidencia.finalizarScan salto_inc_5592f5d867920e17_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem salto_inc_5592f5d867920e17 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5592f5d867920e17_evidencia .inciso 500 700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5592f5d867920e17_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5592f5d867920e17_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5592f5d867920e17_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5592f5d867920e17_fim (by decide +kernel)

-- LO 2977/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de IV
def salto_inc_999dcfffafa686dc_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-06-28;2977", sourceId := 1995, snapshot := "txt/1995.txt", sha256 := "c5f7e16dd9fb611ff1e0bab3ea1660067781c5ae76f90b274b68443c4ef258c0", trechoExato := "I- Das Diretrizes Gerais;\nH- Da Estrutura das Diretrizes Orçamentárias;\nWI - Das Receitas;\n\nIV - Das Despesas;", inicio := 935, fim := 1045, linhaInicio := 29, linhaFim := 33, ponteiroJson := "" }
theorem salto_inc_999dcfffafa686dc : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_999dcfffafa686dc_evidencia .inciso 100 400 := by decide +kernel

-- LO 3299/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 75: I seguido de V
private def salto_inc_ac02e08d9e25c010_c0 : String := "I- área reservada a indigentes;\n\nH- quadras convenientemente dispostas e subdivididas em\n\nsepulturas numeradas;\n\n"
private def salto_inc_ac02e08d9e25c010_c1 : String := "Rua Paraguai, 1401 - Caixa Postal 03 - Fone/Fax (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\nHome Page: http://www. santahelena.pr.gov.br\n\nMunicípio de Santa Helena\n\n"
private def salto_inc_ac02e08d9e25c010_c2 : String := "Estado do Paraná - CNPJ - 76.206.457/0001-19\n\nHl-capelas destinadas a velório e preces, dotadas de piso\nimpermeável, com sistema de iluminação e ventilação adequada e capacidade\n"
private def salto_inc_ac02e08d9e25c010_c3 : String := "suficiente, calculada à base da taxa média de atendimento previsto;\n\nIV -edifício de administração, com sala de registros e local de\ninformações;\n\n"
private def salto_inc_ac02e08d9e25c010_c4 : String := "V - sanitários públicos independentes para ambos os sexos;"
def salto_inc_ac02e08d9e25c010_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-04-17;3299", sourceId := 54, snapshot := "txt/54.txt", sha256 := "56ede6ac0315f764c414592f89f596e5311aa53263d63cc29a2e664b123cdb22", trechoExato := "", inicio := 36007, fim := 36679, linhaInicio := 1068, linhaFim := 1088, ponteiroJson := "", trechoPartes := [salto_inc_ac02e08d9e25c010_c0, salto_inc_ac02e08d9e25c010_c1, salto_inc_ac02e08d9e25c010_c2, salto_inc_ac02e08d9e25c010_c3, salto_inc_ac02e08d9e25c010_c4] }
private def salto_inc_ac02e08d9e25c010_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 113, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ac02e08d9e25c010_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_ac02e08d9e25c010_c0 = some (salto_inc_ac02e08d9e25c010_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ac02e08d9e25c010_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 289, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ac02e08d9e25c010_p1 : BrLaw.Evidencia.escanearParte salto_inc_ac02e08d9e25c010_s0 salto_inc_ac02e08d9e25c010_c1 = some (salto_inc_ac02e08d9e25c010_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ac02e08d9e25c010_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 467, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ac02e08d9e25c010_p2 : BrLaw.Evidencia.escanearParte salto_inc_ac02e08d9e25c010_s1 salto_inc_ac02e08d9e25c010_c2 = some (salto_inc_ac02e08d9e25c010_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ac02e08d9e25c010_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 614, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ac02e08d9e25c010_p3 : BrLaw.Evidencia.escanearParte salto_inc_ac02e08d9e25c010_s2 salto_inc_ac02e08d9e25c010_c3 = some (salto_inc_ac02e08d9e25c010_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ac02e08d9e25c010_f4 : List Char := [Char.ofNat 59, Char.ofNat 115, Char.ofNat 111, Char.ofNat 120, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 98, Char.ofNat 109, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 115, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]
private def salto_inc_ac02e08d9e25c010_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_ac02e08d9e25c010_f4 :: salto_inc_ac02e08d9e25c010_s3.curFragsRev, charCount := 672, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ac02e08d9e25c010_p4 : BrLaw.Evidencia.escanearParte salto_inc_ac02e08d9e25c010_s3 salto_inc_ac02e08d9e25c010_c4 = some (salto_inc_ac02e08d9e25c010_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_ac02e08d9e25c010_s3) (p := salto_inc_ac02e08d9e25c010_c4) (frag := salto_inc_ac02e08d9e25c010_f4) (n := 58) (by decide +kernel) rfl (by decide)
private theorem salto_inc_ac02e08d9e25c010_fim : BrLaw.Evidencia.finalizarScan salto_inc_ac02e08d9e25c010_s4 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_ac02e08d9e25c010 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ac02e08d9e25c010_evidencia .inciso 100 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ac02e08d9e25c010_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ac02e08d9e25c010_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ac02e08d9e25c010_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ac02e08d9e25c010_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ac02e08d9e25c010_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_ac02e08d9e25c010_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_ac02e08d9e25c010_fim (by decide +kernel)

-- LO 2977/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 42: I seguido de IV
def salto_inc_b8479a4cd44505f8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-06-28;2977", sourceId := 1995, snapshot := "txt/1995.txt", sha256 := "c5f7e16dd9fb611ff1e0bab3ea1660067781c5ae76f90b274b68443c4ef258c0", trechoExato := "I- Número e data do ajuizamento da ação originária;\n\nH- Número do precatório;\n\nHI- Tipo da causa julgada;\n\nIV- Data da autuação do precatório;", inicio := 30027, fim := 30169, linhaInicio := 741, linhaFim := 747, ponteiroJson := "" }
theorem salto_inc_b8479a4cd44505f8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_b8479a4cd44505f8_evidencia .inciso 100 400 := by decide +kernel

-- LO 3136/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 27: I seguido de IV
private def salto_inc_bcabc23702bae2dd_c0 : String := "I- Disponibilização de professoresitécnicos das escolinhas de\natividades esportivas/paradesportivas para atuarem em eventos de caráter social,\n"
private def salto_inc_bcabc23702bae2dd_c1 : String := "sem qualquer ônus ao município ou municipes;\n\n|l- Palestras aos alunos das escolas municipais;\n\nHl- Apoio na realização de eventos, campeonatos, jogos, entre outras\n\n"
private def salto_inc_bcabc23702bae2dd_c2 : String := "atividades voltadas ao estímulo ao desenvolvimento esportivo/paradesportivo;\n\nIV- Aquisição de materiais esportivos;"
def salto_inc_bcabc23702bae2dd_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2023-10-11;3136", sourceId := 819, snapshot := "txt/819.txt", sha256 := "1235dfbe4b76b49cd08f208d98467f869f51f520152811a1dcb1bcd6a8753d08", trechoExato := "", inicio := 23476, fim := 23901, linhaInicio := 599, linhaFim := 609, ponteiroJson := "", trechoPartes := [salto_inc_bcabc23702bae2dd_c0, salto_inc_bcabc23702bae2dd_c1, salto_inc_bcabc23702bae2dd_c2] }
private def salto_inc_bcabc23702bae2dd_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 143, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_bcabc23702bae2dd_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_bcabc23702bae2dd_c0 = some (salto_inc_bcabc23702bae2dd_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_bcabc23702bae2dd_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 309, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_bcabc23702bae2dd_p1 : BrLaw.Evidencia.escanearParte salto_inc_bcabc23702bae2dd_s0 salto_inc_bcabc23702bae2dd_c1 = some (salto_inc_bcabc23702bae2dd_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_bcabc23702bae2dd_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 105, Char.ofNat 115, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 86, Char.ofNat 73]], charCount := 425, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_bcabc23702bae2dd_p2 : BrLaw.Evidencia.escanearParte salto_inc_bcabc23702bae2dd_s1 salto_inc_bcabc23702bae2dd_c2 = some (salto_inc_bcabc23702bae2dd_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_bcabc23702bae2dd_fim : BrLaw.Evidencia.finalizarScan salto_inc_bcabc23702bae2dd_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_bcabc23702bae2dd : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_bcabc23702bae2dd_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_bcabc23702bae2dd_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_bcabc23702bae2dd_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_bcabc23702bae2dd_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_bcabc23702bae2dd_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_bcabc23702bae2dd_fim (by decide +kernel)

end BrLaw.Achados.Sth
