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

-- LO 1290/2014 | verificada_no_kernel | Inciso duplicado em Art. 2: I
private def inc_dup_6c3f19d6768ee315_c0 : String := "I - a valorização do ser humano e a melhoria da qualidade de vida, por meio da inclusão social\n"
private def inc_dup_6c3f19d6768ee315_c1 : String := "e implementação de politicas públicas de forma eficiente, eficaz e com efetividade em todas as\náreas e setores;\n"
private def inc_dup_6c3f19d6768ee315_c2 : String := "li - a participação da sociedade na administração e gestão pública, com transparência e\n"
private def inc_dup_6c3f19d6768ee315_c3 : String := "controle   social,    por meío de diálogo         permanente com       cidadãos   e    cidadãs,      conselhos,\nsindicatos, associações, entidades e organizações não-governamentais.\n\n"
private def inc_dup_6c3f19d6768ee315_c4 : String := "\n\n\n                     Rua Or. Oswaldo Cruz, 555 - Fone/Fax (45) 3256-8000 - CEP 85.998-000 - Mercedes - PRo\n"
private def inc_dup_6c3f19d6768ee315_c5 : String := "                                 e-mail: mercedes@mercedes.pr.gov.br- CNPJ 95.719.373/0001-23\n"
private def inc_dup_6c3f19d6768ee315_c6 : String := "                                                    www.mercedes.pr.gov.br                           \x1f\n\x0c                                Municipio de Mercedes\n"
private def inc_dup_6c3f19d6768ee315_c7 : String := "                                       Estado do Parana\n111 - 0 desenvolvimento econ6mico com sustentabilidade socioambiental planejado, integrado e\n"
private def inc_dup_6c3f19d6768ee315_c8 : String := "implementado por meio de politicas publicas estruturantes.\n\nS 1 ° - A aloca<;:ao de recursos na lei or<;:amentaria para 2015 mantera compatibilidade com as\n"
private def inc_dup_6c3f19d6768ee315_c9 : String := "a<;:oes estabelecidas no Anexo de Metas e Prioridades, desta Lei.\n\n\nS 2° - As a<;:oes do Anexo de Metas e Prioridades serao correlacionadas aos projetos,\n"
private def inc_dup_6c3f19d6768ee315_c10 : String := "atividades e opera<;:oes especiais inclusos na lei or<;:amentaria para 2015.\n\nS 3° - Para que as a<;:oes possam manter compatibilidade com a lei or<;:amentaria e com\n"
private def inc_dup_6c3f19d6768ee315_c11 : String := "execu<;:ao or<;:amentaria do exercicio de 2015, fica 0 Executivo municipal autorizado a:\n\n\nI - adequar a proje<;:ao das receitas e despesas constantes nos Demonstrativos I e 111 e nos"
def inc_dup_6c3f19d6768ee315_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-06-25;1290", sourceId := 506624071261, snapshot := "txt/506624071261.txt", sha256 := "e76123ab9a071a0b8651d592fabbe756ac81a9e51772faed11db5ab31a7f1000", trechoExato := "", inicio := 2266, fim := 3914, linhaInicio := 50, linhaFim := 79, ponteiroJson := "", trechoPartes := [inc_dup_6c3f19d6768ee315_c0, inc_dup_6c3f19d6768ee315_c1, inc_dup_6c3f19d6768ee315_c2, inc_dup_6c3f19d6768ee315_c3, inc_dup_6c3f19d6768ee315_c4, inc_dup_6c3f19d6768ee315_c5, inc_dup_6c3f19d6768ee315_c6, inc_dup_6c3f19d6768ee315_c7, inc_dup_6c3f19d6768ee315_c8, inc_dup_6c3f19d6768ee315_c9, inc_dup_6c3f19d6768ee315_c10, inc_dup_6c3f19d6768ee315_c11] }
private def inc_dup_6c3f19d6768ee315_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 95, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_6c3f19d6768ee315_c0 = some (inc_dup_6c3f19d6768ee315_s0, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 207, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p1 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s0 inc_dup_6c3f19d6768ee315_c1 = some (inc_dup_6c3f19d6768ee315_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 295, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p2 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s1 inc_dup_6c3f19d6768ee315_c2 = some (inc_dup_6c3f19d6768ee315_s2, [(.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 478, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p3 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s2 inc_dup_6c3f19d6768ee315_c3 = some (inc_dup_6c3f19d6768ee315_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 588, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p4 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s3 inc_dup_6c3f19d6768ee315_c4 = some (inc_dup_6c3f19d6768ee315_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 682, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p5 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s4 inc_dup_6c3f19d6768ee315_c5 = some (inc_dup_6c3f19d6768ee315_s5, [(.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 840, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p6 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s5 inc_dup_6c3f19d6768ee315_c6 = some (inc_dup_6c3f19d6768ee315_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 989, lineCount := 16, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p7 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s6 inc_dup_6c3f19d6768ee315_c7 = some (inc_dup_6c3f19d6768ee315_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1145, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p8 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s7 inc_dup_6c3f19d6768ee315_c8 = some (inc_dup_6c3f19d6768ee315_s8, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1299, lineCount := 23, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p9 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s8 inc_dup_6c3f19d6768ee315_c9 = some (inc_dup_6c3f19d6768ee315_s9, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1465, lineCount := 26, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p10 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s9 inc_dup_6c3f19d6768ee315_c10 = some (inc_dup_6c3f19d6768ee315_s10, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_6c3f19d6768ee315_s11 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 49, Char.ofNat 49, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 73, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 58, Char.ofNat 59, Char.ofNat 60, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]], charCount := 1648, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_6c3f19d6768ee315_p11 : BrLaw.Evidencia.escanearParte inc_dup_6c3f19d6768ee315_s10 inc_dup_6c3f19d6768ee315_c11 = some (inc_dup_6c3f19d6768ee315_s11, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_6c3f19d6768ee315_fim : BrLaw.Evidencia.finalizarScan inc_dup_6c3f19d6768ee315_s11 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_6c3f19d6768ee315 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_6c3f19d6768ee315_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p10 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_6c3f19d6768ee315_p11 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_6c3f19d6768ee315_s11)))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_6c3f19d6768ee315_fim (by decide +kernel)

end BrLaw.Achados.Mer
