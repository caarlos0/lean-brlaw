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

-- LO 2056/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 55, § 1º: II seguido de IV
private def salto_inc_92545ec3349d3c1d_c0 : String := "II - maior tempo de serviço consecutivo na rede municipal de ensino, em\ncaráter efetivo, contando da data de Portaria de nomeação para cada cargo;\n"
private def salto_inc_92545ec3349d3c1d_c1 : String := "         Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_92545ec3349d3c1d_c2 : String := "       www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n"
private def salto_inc_92545ec3349d3c1d_c3 : String := "\x0c              III - ano de conclusão do curso de graduação (curso de licenciatura plena na\nárea da educação);\n              IV - ano de conclusão do curso de pós-graduação;"
def salto_inc_92545ec3349d3c1d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2019-12-05;2056", sourceId := 940495476, snapshot := "txt/940495476.txt", sha256 := "7e7978227d7fa03e6cebfbbf1cee27416959bb34a13c9cc4468ccc031e314e93", trechoExato := "", inicio := 54312, fim := 54830, linhaInicio := 854, linhaFim := 860, ponteiroJson := "", trechoPartes := [salto_inc_92545ec3349d3c1d_c0, salto_inc_92545ec3349d3c1d_c1, salto_inc_92545ec3349d3c1d_c2, salto_inc_92545ec3349d3c1d_c3] }
private def salto_inc_92545ec3349d3c1d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 147, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_92545ec3349d3c1d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_92545ec3349d3c1d_c0 = some (salto_inc_92545ec3349d3c1d_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_92545ec3349d3c1d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 245, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_92545ec3349d3c1d_p1 : BrLaw.Evidencia.escanearParte salto_inc_92545ec3349d3c1d_s0 salto_inc_92545ec3349d3c1d_c1 = some (salto_inc_92545ec3349d3c1d_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_92545ec3349d3c1d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 345, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_92545ec3349d3c1d_p2 : BrLaw.Evidencia.escanearParte salto_inc_92545ec3349d3c1d_s1 salto_inc_92545ec3349d3c1d_c2 = some (salto_inc_92545ec3349d3c1d_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_92545ec3349d3c1d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 117, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 45, Char.ofNat 115, Char.ofNat 243, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 117, Char.ofNat 108, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 518, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_92545ec3349d3c1d_p3 : BrLaw.Evidencia.escanearParte salto_inc_92545ec3349d3c1d_s2 salto_inc_92545ec3349d3c1d_c3 = some (salto_inc_92545ec3349d3c1d_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_92545ec3349d3c1d_fim : BrLaw.Evidencia.finalizarScan salto_inc_92545ec3349d3c1d_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_92545ec3349d3c1d : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_92545ec3349d3c1d_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_92545ec3349d3c1d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_92545ec3349d3c1d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_92545ec3349d3c1d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_92545ec3349d3c1d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_92545ec3349d3c1d_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_92545ec3349d3c1d_fim (by decide +kernel)

-- LO 2329/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 15: III seguido de V
private def salto_inc_d328f4c882f3746e_c0 : String := "III. promover a articulação entre o professor regente, o professor do\nAtendimento Educacional Especializado – AEE, o Coordenador Pedagógico, a direção da\n"
private def salto_inc_d328f4c882f3746e_c1 : String := "instituição de ensino e a família, assegurando o acompanhamento contínuo do\ndesenvolvimento e das aprendizagens;\n\n"
private def salto_inc_d328f4c882f3746e_c2 : String := "                                                                                                     10\n"
private def salto_inc_d328f4c882f3746e_c3 : String := "        Avenida Tucunduva, 833 • CEP: 85930-503 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_d328f4c882f3746e_c4 : String := "      www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n\x0c               IV. disponibilizar recursos de acessibilidade, tecnologias assistivas,\n"
private def salto_inc_d328f4c882f3746e_c5 : String := "materiais pedagógicos acessíveis, recursos de Comunicação Aumentativa e Alternativa\n– CAA e demais adaptações necessárias ao processo de ensino e aprendizagem;\n"
private def salto_inc_d328f4c882f3746e_c6 : String := "               V. assegurar a utilização de práticas pedagógicas inclusivas, estratégias"
def salto_inc_d328f4c882f3746e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2026-08-11;2329", sourceId := 1206731240, snapshot := "txt/1206731240.txt", sha256 := "261f5b39bd007c7008b26faa4dfdec825220ea6bada114d8c3ba52169fbb0231", trechoExato := "", inicio := 31973, fim := 32876, linhaInicio := 493, linhaFim := 504, ponteiroJson := "", trechoPartes := [salto_inc_d328f4c882f3746e_c0, salto_inc_d328f4c882f3746e_c1, salto_inc_d328f4c882f3746e_c2, salto_inc_d328f4c882f3746e_c3, salto_inc_d328f4c882f3746e_c4, salto_inc_d328f4c882f3746e_c5, salto_inc_d328f4c882f3746e_c6] }
private def salto_inc_d328f4c882f3746e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 2, prevRefArt := true, prevRefSub := true }
private theorem salto_inc_d328f4c882f3746e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_d328f4c882f3746e_c0 = some (salto_inc_d328f4c882f3746e_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d328f4c882f3746e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 268, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d328f4c882f3746e_p1 : BrLaw.Evidencia.escanearParte salto_inc_d328f4c882f3746e_s0 salto_inc_d328f4c882f3746e_c1 = some (salto_inc_d328f4c882f3746e_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d328f4c882f3746e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 372, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d328f4c882f3746e_p2 : BrLaw.Evidencia.escanearParte salto_inc_d328f4c882f3746e_s1 salto_inc_d328f4c882f3746e_c2 = some (salto_inc_d328f4c882f3746e_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_d328f4c882f3746e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 469, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d328f4c882f3746e_p3 : BrLaw.Evidencia.escanearParte salto_inc_d328f4c882f3746e_s2 salto_inc_d328f4c882f3746e_c3 = some (salto_inc_d328f4c882f3746e_s3, [(.texto, false)]) := by decide +kernel
private def salto_inc_d328f4c882f3746e_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 655, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_d328f4c882f3746e_p4 : BrLaw.Evidencia.escanearParte salto_inc_d328f4c882f3746e_s3 salto_inc_d328f4c882f3746e_c4 = some (salto_inc_d328f4c882f3746e_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d328f4c882f3746e_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 815, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d328f4c882f3746e_p5 : BrLaw.Evidencia.escanearParte salto_inc_d328f4c882f3746e_s4 salto_inc_d328f4c882f3746e_c5 = some (salto_inc_d328f4c882f3746e_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_d328f4c882f3746e_f6 : List Char := [Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 103, Char.ofNat 233, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 115, Char.ofNat 117, Char.ofNat 108, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 103, Char.ofNat 243, Char.ofNat 103, Char.ofNat 97, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 225, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 46, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_d328f4c882f3746e_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_d328f4c882f3746e_f6 :: salto_inc_d328f4c882f3746e_s5.curFragsRev, charCount := 903, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_d328f4c882f3746e_p6 : BrLaw.Evidencia.escanearParte salto_inc_d328f4c882f3746e_s5 salto_inc_d328f4c882f3746e_c6 = some (salto_inc_d328f4c882f3746e_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_d328f4c882f3746e_s5) (p := salto_inc_d328f4c882f3746e_c6) (frag := salto_inc_d328f4c882f3746e_f6) (n := 88) (by decide +kernel) rfl (by decide)
private theorem salto_inc_d328f4c882f3746e_fim : BrLaw.Evidencia.finalizarScan salto_inc_d328f4c882f3746e_s6 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_d328f4c882f3746e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_d328f4c882f3746e_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d328f4c882f3746e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d328f4c882f3746e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d328f4c882f3746e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d328f4c882f3746e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d328f4c882f3746e_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d328f4c882f3746e_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_d328f4c882f3746e_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_d328f4c882f3746e_s6))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_d328f4c882f3746e_fim (by decide +kernel)

end BrLaw.Achados.Nsr
