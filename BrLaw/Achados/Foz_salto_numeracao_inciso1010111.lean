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

-- LO 3165/2005 | nao_verificada | Salto na numeração de incisos em Art. 5: I seguido de IV
def salto_inc_32d2158af0b39dfd_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-12-26;3165", sourceId := 4613, snapshot := "txt/4613.txt", sha256 := "93a58c664f006c020536eb1c9cde40fe904cb1a0ed11ab8b6de0c74fc4c2e58d", trechoExato := "I - a realização de programas de prevenção, fiscalização e repressão do tráfico de drogas e do", inicio := 4635, fim := 4729, linhaInicio := 138, linhaFim := 138, ponteiroJson := "" }, { papel := "inciso_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-12-26;3165", sourceId := 4613, snapshot := "txt/4613.txt", sha256 := "93a58c664f006c020536eb1c9cde40fe904cb1a0ed11ab8b6de0c74fc4c2e58d", trechoExato := "IV - o desenvolvimento de projetos de formação profissional para tratamento e reabilitação de", inicio := 5070, fim := 5163, linhaInicio := 147, linhaFim := 147, ponteiroJson := "" }]
theorem salto_inc_32d2158af0b39dfd : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_inc_32d2158af0b39dfd_evidencias ((BrLaw.saltos [100, 400, 500, 600, 700]).contains (100, 400) = true) := by decide +kernel

-- DL 1/2004 | verificada_no_kernel | Salto na numeração de incisos em Art. 16: I seguido de IV
private def salto_inc_734a812ed6378c3a_c0 : String := "I - atribuir, ao servidor avaliado, um conceito para cada fator, compatível com o\n\ndesempenho demonstrado, preenchendo, no Boletim de Avaliação de Desempenho Funcional, o\n"
private def salto_inc_734a812ed6378c3a_c1 : String := "campo destinado para tal fim;\n\nH - avaliar cada servidor com objetividade, limitando-se à observação e à análise do seu\n\n"
private def salto_inc_734a812ed6378c3a_c2 : String := "desempenho, no sentido de eliminar a influência de efeitos emocionais e opiniões pessoais no\nprocesso de avaliação:\n\n"
private def salto_inc_734a812ed6378c3a_c3 : String := "HI - discutir com o servidor os resultados da avaliação e, se necessário, havendo\nm divergência, trazer ao conhecimento da Comissão de Avaliação, através de relatório:\n\n"
private def salto_inc_734a812ed6378c3a_c4 : String := "IV - encaminhar os Boletins de Avaliação de Desempenho Funcional devidamente"
def salto_inc_734a812ed6378c3a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:decreto.legislativo:2004-10-20;1", sourceId := 3948, snapshot := "txt/3948.txt", sha256 := "5a8b377cc3dcb1545d4e2ed654a557866ee5d4b1646ccc863071f403092f6afe", trechoExato := "", inicio := 7415, fim := 8069, linhaInicio := 212, linhaFim := 225, ponteiroJson := "", trechoPartes := [salto_inc_734a812ed6378c3a_c0, salto_inc_734a812ed6378c3a_c1, salto_inc_734a812ed6378c3a_c2, salto_inc_734a812ed6378c3a_c3, salto_inc_734a812ed6378c3a_c4] }
private def salto_inc_734a812ed6378c3a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 171, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_734a812ed6378c3a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_734a812ed6378c3a_c0 = some (salto_inc_734a812ed6378c3a_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_734a812ed6378c3a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 292, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_734a812ed6378c3a_p1 : BrLaw.Evidencia.escanearParte salto_inc_734a812ed6378c3a_s0 salto_inc_734a812ed6378c3a_c1 = some (salto_inc_734a812ed6378c3a_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_734a812ed6378c3a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 409, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_734a812ed6378c3a_p2 : BrLaw.Evidencia.escanearParte salto_inc_734a812ed6378c3a_s1 salto_inc_734a812ed6378c3a_c2 = some (salto_inc_734a812ed6378c3a_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_734a812ed6378c3a_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 578, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_734a812ed6378c3a_p3 : BrLaw.Evidencia.escanearParte salto_inc_734a812ed6378c3a_s2 salto_inc_734a812ed6378c3a_c3 = some (salto_inc_734a812ed6378c3a_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_734a812ed6378c3a_f4 : List Char := [Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 117, Char.ofNat 70, Char.ofNat 32, Char.ofNat 111, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 65, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 66, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 97, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_734a812ed6378c3a_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_734a812ed6378c3a_f4 :: salto_inc_734a812ed6378c3a_s3.curFragsRev, charCount := 654, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_734a812ed6378c3a_p4 : BrLaw.Evidencia.escanearParte salto_inc_734a812ed6378c3a_s3 salto_inc_734a812ed6378c3a_c4 = some (salto_inc_734a812ed6378c3a_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_734a812ed6378c3a_s3) (p := salto_inc_734a812ed6378c3a_c4) (frag := salto_inc_734a812ed6378c3a_f4) (n := 76) (by decide +kernel) rfl (by decide)
private theorem salto_inc_734a812ed6378c3a_fim : BrLaw.Evidencia.finalizarScan salto_inc_734a812ed6378c3a_s4 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_734a812ed6378c3a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_734a812ed6378c3a_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_734a812ed6378c3a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_734a812ed6378c3a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_734a812ed6378c3a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_734a812ed6378c3a_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_734a812ed6378c3a_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_734a812ed6378c3a_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_734a812ed6378c3a_fim (by decide +kernel)

-- LO 4641/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: VI seguido de VIII
private def salto_inc_a121c9b201b36b2d_c0 : String := "VI - disponibilizar ao usuário, antes do início da viagem, informações sobre a forma de\ncálculo do preço final do serviço que lhe permitam estimar esse valor;\n\n"
private def salto_inc_a121c9b201b36b2d_c1 : String := "VIE - manter canal de atendimento ao usuário e ao Serviço de Proteção e Defesa dos\nDireitos do Consumidor - PROCON =, com funcionamento 24 (vinte e quatro) horas;\n\n"
private def salto_inc_a121c9b201b36b2d_c2 : String := "VIII - possuir sede ou filial no Município de Foz do Iguaçu:"
def salto_inc_a121c9b201b36b2d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-07-23;4641", sourceId := 26, snapshot := "txt/26.txt", sha256 := "c66d9ebea487e7b9248a5f085f558609962b55b9950e899d126e8cee0ea8ef75", trechoExato := "", inicio := 5393, fim := 5777, linhaInicio := 129, linhaFim := 135, ponteiroJson := "", trechoPartes := [salto_inc_a121c9b201b36b2d_c0, salto_inc_a121c9b201b36b2d_c1, salto_inc_a121c9b201b36b2d_c2] }
private def salto_inc_a121c9b201b36b2d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_a121c9b201b36b2d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_a121c9b201b36b2d_c0 = some (salto_inc_a121c9b201b36b2d_s0, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_a121c9b201b36b2d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 324, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_a121c9b201b36b2d_p1 : BrLaw.Evidencia.escanearParte salto_inc_a121c9b201b36b2d_s0 salto_inc_a121c9b201b36b2d_c1 = some (salto_inc_a121c9b201b36b2d_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_a121c9b201b36b2d_f2 : List Char := [Char.ofNat 58, Char.ofNat 117, Char.ofNat 231, Char.ofNat 97, Char.ofNat 117, Char.ofNat 103, Char.ofNat 73, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 122, Char.ofNat 111, Char.ofNat 70, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 117, Char.ofNat 115, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def salto_inc_a121c9b201b36b2d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_a121c9b201b36b2d_f2 :: salto_inc_a121c9b201b36b2d_s1.curFragsRev, charCount := 384, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_a121c9b201b36b2d_p2 : BrLaw.Evidencia.escanearParte salto_inc_a121c9b201b36b2d_s1 salto_inc_a121c9b201b36b2d_c2 = some (salto_inc_a121c9b201b36b2d_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_a121c9b201b36b2d_s1) (p := salto_inc_a121c9b201b36b2d_c2) (frag := salto_inc_a121c9b201b36b2d_f2) (n := 60) (by decide +kernel) rfl (by decide)
private theorem salto_inc_a121c9b201b36b2d_fim : BrLaw.Evidencia.finalizarScan salto_inc_a121c9b201b36b2d_s2 = some (.cabecalho .inciso 800 false, false) := by decide +kernel
theorem salto_inc_a121c9b201b36b2d : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_a121c9b201b36b2d_evidencia .inciso 600 800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_a121c9b201b36b2d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_a121c9b201b36b2d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_a121c9b201b36b2d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_a121c9b201b36b2d_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_a121c9b201b36b2d_fim (by decide +kernel)

end BrLaw.Achados.Foz
