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

-- LO 1286/2014 | verificada_no_kernel | Inciso duplicado em Art. 1: VII
def inc_dup_2f5584bd0ecf9628_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2014-06-11;1286", sourceId := 454105298624, snapshot := "txt/454105298624.txt", sha256 := "81b506f362af16f0ba1a4a0e1410de15beddd435659f7230ebe9585f4a21aa28", trechoExato := "VII - 01 (um) pneu 205-40-17, novo, marca Rapid;\nVII - 02 (dois) pneus 205-40-17, novos, marca Goodride;", inicio := 821, fim := 925, linhaInicio := 23, linhaFim := 24, ponteiroJson := "" }
theorem inc_dup_2f5584bd0ecf9628 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2f5584bd0ecf9628_evidencia .inciso [700] := by decide +kernel

-- LO 1411/2016 | verificada_no_kernel | Inciso duplicado em Art. 2: I, II
private def inc_dup_7c7416126e7d598c_c0 : String := "I - a valorização do ser humano e a melhoria da qualidade de vida, por meio da inclusão social\n"
private def inc_dup_7c7416126e7d598c_c1 : String := "e implementação de políticas públicas de forma eficiente, eficaz e com efetividade em todas as\náreas e setores;\n"
private def inc_dup_7c7416126e7d598c_c2 : String := "Rua Dr. Oswaldo Cruz, 555 - Fone/Fax (45) 3256-8000 - CEP 85.998-000 - Mercedes - PRo\ne-mail: mercedes@mercedes.pr.gov.br - CNPJ 95.719.373jO\x1f01-23\nwww.mercedes.pr.gov.br \x1f\n•\n"
private def inc_dup_7c7416126e7d598c_c3 : String := "Município de Mercedes\nEstado do Paraná\nII - a participação da sociedade na administração e gestão pública, com transparência e\n"
private def inc_dup_7c7416126e7d598c_c4 : String := "controle social, por meio de diálogo permanente com cidadãos e cidadãs, conselhos,\nsindicatos, associações, entidades e organizações não-governamentais.\n"
private def inc_dup_7c7416126e7d598c_c5 : String := "111 - o desenvolvimento econômico com sustentabilidade socioambiental planejado, integrado e\nimplementado por meio de políticas públicas estruturantes.\n"
private def inc_dup_7c7416126e7d598c_c6 : String := "S 1° - A alocação de recursos na lei orçamentária para 2017 manterá compatibilidade com as .\n\x1fções estabelecidas no Anexo de Metas e Prioridades, desta Lei.\n"
private def inc_dup_7c7416126e7d598c_c7 : String := "S 2° - As ações do Anexo de Metas e Prioridades serão correlacionadas aos projetos,\natividades e operações especiais inclusos na lei orçamentária para 2017.\n"
private def inc_dup_7c7416126e7d598c_c8 : String := "S 3° - Para que as ações possam manter compatibilidade com a lei orçamentária e com\nexecução orçamentária do exercício de 2017, fica o Executivo municipal autorizado a:\n"
private def inc_dup_7c7416126e7d598c_c9 : String := "I - adequar a projeção das receitas e despesas constantes nos Demonstrativos I e 111 e nos\nAnexos I, 11, 111, Ve VII desta Lei;\n"
private def inc_dup_7c7416126e7d598c_c10 : String := "II - adequar os valores das ações contidas no Anexo de Metas e Prioridades, conforme a lei"
def inc_dup_7c7416126e7d598c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2016-06-15;1411", sourceId := 591126150058, snapshot := "txt/591126150058.txt", sha256 := "0998aae2d5a9fc5574c385031cf24036c8ec34069c114383020e2c60a7ea0b5e", trechoExato := "", inicio := 1553, fim := 3068, linhaInicio := 34, linhaFim := 56, ponteiroJson := "", trechoPartes := [inc_dup_7c7416126e7d598c_c0, inc_dup_7c7416126e7d598c_c1, inc_dup_7c7416126e7d598c_c2, inc_dup_7c7416126e7d598c_c3, inc_dup_7c7416126e7d598c_c4, inc_dup_7c7416126e7d598c_c5, inc_dup_7c7416126e7d598c_c6, inc_dup_7c7416126e7d598c_c7, inc_dup_7c7416126e7d598c_c8, inc_dup_7c7416126e7d598c_c9, inc_dup_7c7416126e7d598c_c10] }
private def inc_dup_7c7416126e7d598c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 95, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_7c7416126e7d598c_c0 = some (inc_dup_7c7416126e7d598c_s0, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 207, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p1 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s0 inc_dup_7c7416126e7d598c_c1 = some (inc_dup_7c7416126e7d598c_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 382, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p2 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s1 inc_dup_7c7416126e7d598c_c2 = some (inc_dup_7c7416126e7d598c_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 509, lineCount := 10, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p3 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s2 inc_dup_7c7416126e7d598c_c3 = some (inc_dup_7c7416126e7d598c_s3, [(.texto, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 662, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p4 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s3 inc_dup_7c7416126e7d598c_c4 = some (inc_dup_7c7416126e7d598c_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 814, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p5 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s4 inc_dup_7c7416126e7d598c_c5 = some (inc_dup_7c7416126e7d598c_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 971, lineCount := 16, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p6 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s5 inc_dup_7c7416126e7d598c_c6 = some (inc_dup_7c7416126e7d598c_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1128, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p7 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s6 inc_dup_7c7416126e7d598c_c7 = some (inc_dup_7c7416126e7d598c_s7, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1297, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p8 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s7 inc_dup_7c7416126e7d598c_c8 = some (inc_dup_7c7416126e7d598c_s8, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1425, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p9 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s8 inc_dup_7c7416126e7d598c_c9 = some (inc_dup_7c7416126e7d598c_s9, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7c7416126e7d598c_f10 : List Char := [Char.ofNat 105, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 77, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 120, Char.ofNat 101, Char.ofNat 110, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_7c7416126e7d598c_s10 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_7c7416126e7d598c_f10 :: inc_dup_7c7416126e7d598c_s9.curFragsRev, charCount := 1515, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7c7416126e7d598c_p10 : BrLaw.Evidencia.escanearParte inc_dup_7c7416126e7d598c_s9 inc_dup_7c7416126e7d598c_c10 = some (inc_dup_7c7416126e7d598c_s10, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_7c7416126e7d598c_s9) (p := inc_dup_7c7416126e7d598c_c10) (frag := inc_dup_7c7416126e7d598c_f10) (n := 90) (by decide +kernel) rfl (by decide)
private theorem inc_dup_7c7416126e7d598c_fim : BrLaw.Evidencia.finalizarScan inc_dup_7c7416126e7d598c_s10 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_7c7416126e7d598c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_7c7416126e7d598c_evidencia .inciso [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p9 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7c7416126e7d598c_p10 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_7c7416126e7d598c_s10))))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_7c7416126e7d598c_fim (by decide +kernel)

end BrLaw.Achados.Mer
