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

-- LO 4638/2018 | verificada_no_kernel | Inciso duplicado em Art. 8: II
def inc_dup_16fcf4f221f8b200_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-07-23;4638", sourceId := 50, snapshot := "txt/50.txt", sha256 := "f18f10be36d18c8dc4bb3c934d149a629cdaaec81be01d4e69cba85ea0306564", trechoExato := "II - Órgãos Colegiados de Aconselhamento;\n\nII - Órgãos de Administração Geral:", inicio := 3421, fim := 3499, linhaInicio := 82, linhaFim := 84, ponteiroJson := "" }
theorem inc_dup_16fcf4f221f8b200 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_16fcf4f221f8b200_evidencia .inciso [200] := by decide +kernel

-- LO 4497/2017 | verificada_no_kernel | Inciso duplicado em Art. 15: II, IV
private def inc_dup_34d39145af47ef4b_c0 : String := "II - Diretoria de Apoio Governamental:\nII - Diretoria de Informações Institucionais;\n\nIV - Assessoria Política Especial de Relações com o Legislativo: e\n"
private def inc_dup_34d39145af47ef4b_c1 : String := "V-20 (vinte) Assessorias Técnicas Especiais.” (NR)\n[\n\n“Art. 24. A Procuradoria Geral do Município, além do gabinete do\n"
private def inc_dup_34d39145af47ef4b_c2 : String := "Procurador Geral, compõe-se das seguintes unidades de serviços, diretamente\n8 subordinadas ao respectivo titular:\n\nfes) I- Procuradoria de Assuntos Fazendários;\n\n"
private def inc_dup_34d39145af47ef4b_c3 : String := "II - Procuradoria de Apoio Técnico-Administrativo;\nHI - Procuradoria de Assuntos Trabalhistas;\nIV - Procuradoria Ambiental e Patrimonial;"
def inc_dup_34d39145af47ef4b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-02-24;4497", sourceId := 209, snapshot := "txt/209.txt", sha256 := "96e3bec7d1d80a5728aafa71388ee40f95fa72bcf5b342a39ad1b3be8a234a5b", trechoExato := "", inicio := 5698, fim := 6269, linhaInicio := 175, linhaFim := 190, ponteiroJson := "", trechoPartes := [inc_dup_34d39145af47ef4b_c0, inc_dup_34d39145af47ef4b_c1, inc_dup_34d39145af47ef4b_c2, inc_dup_34d39145af47ef4b_c3] }
private def inc_dup_34d39145af47ef4b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 153, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_34d39145af47ef4b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_34d39145af47ef4b_c0 = some (inc_dup_34d39145af47ef4b_s0, [(.cabecalho .inciso 200 false, false), (.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .inciso 400 false, false)]) := by decide +kernel
private def inc_dup_34d39145af47ef4b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 272, lineCount := 8, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_34d39145af47ef4b_p1 : BrLaw.Evidencia.escanearParte inc_dup_34d39145af47ef4b_s0 inc_dup_34d39145af47ef4b_c1 = some (inc_dup_34d39145af47ef4b_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_34d39145af47ef4b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 434, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_34d39145af47ef4b_p2 : BrLaw.Evidencia.escanearParte inc_dup_34d39145af47ef4b_s1 inc_dup_34d39145af47ef4b_c2 = some (inc_dup_34d39145af47ef4b_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_34d39145af47ef4b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 110, Char.ofNat 111, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 98, Char.ofNat 109, Char.ofNat 65, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 571, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_34d39145af47ef4b_p3 : BrLaw.Evidencia.escanearParte inc_dup_34d39145af47ef4b_s2 inc_dup_34d39145af47ef4b_c3 = some (inc_dup_34d39145af47ef4b_s3, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_34d39145af47ef4b_fim : BrLaw.Evidencia.finalizarScan inc_dup_34d39145af47ef4b_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_34d39145af47ef4b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_34d39145af47ef4b_evidencia .inciso [200, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_34d39145af47ef4b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_34d39145af47ef4b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_34d39145af47ef4b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_34d39145af47ef4b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_34d39145af47ef4b_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_34d39145af47ef4b_fim (by decide +kernel)

-- LC 115/2006 | verificada_no_kernel | Inciso duplicado em Art. 36: II
private def inc_dup_65bd6e9a4adfd95c_c0 : String := "II - estabelecer critérios objetivos para a definição da função social da cidade e da propriedade\nimóvel urbana e rural;\n\n"
private def inc_dup_65bd6e9a4adfd95c_c1 : String := "II - promover a gestão municipal de forma descentralizada e participativa;"
def inc_dup_65bd6e9a4adfd95c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2006-10-09;115", sourceId := 3770, snapshot := "txt/3770.txt", sha256 := "0dd593f251987adca56de106006c707601125de95675b9f0124d50696b94e120", trechoExato := "", inicio := 25041, fim := 25237, linhaInicio := 648, linhaFim := 651, ponteiroJson := "", trechoPartes := [inc_dup_65bd6e9a4adfd95c_c0, inc_dup_65bd6e9a4adfd95c_c1] }
private def inc_dup_65bd6e9a4adfd95c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 122, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_65bd6e9a4adfd95c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_65bd6e9a4adfd95c_c0 = some (inc_dup_65bd6e9a4adfd95c_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_65bd6e9a4adfd95c_f1 : List Char := [Char.ofNat 59, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 103, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_65bd6e9a4adfd95c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_65bd6e9a4adfd95c_f1 :: inc_dup_65bd6e9a4adfd95c_s0.curFragsRev, charCount := 196, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_65bd6e9a4adfd95c_p1 : BrLaw.Evidencia.escanearParte inc_dup_65bd6e9a4adfd95c_s0 inc_dup_65bd6e9a4adfd95c_c1 = some (inc_dup_65bd6e9a4adfd95c_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_65bd6e9a4adfd95c_s0) (p := inc_dup_65bd6e9a4adfd95c_c1) (frag := inc_dup_65bd6e9a4adfd95c_f1) (n := 74) (by decide +kernel) rfl (by decide)
private theorem inc_dup_65bd6e9a4adfd95c_fim : BrLaw.Evidencia.finalizarScan inc_dup_65bd6e9a4adfd95c_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_65bd6e9a4adfd95c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_65bd6e9a4adfd95c_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_65bd6e9a4adfd95c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_65bd6e9a4adfd95c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_65bd6e9a4adfd95c_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_65bd6e9a4adfd95c_fim (by decide +kernel)

-- LO 3778/2010 | verificada_no_kernel | Inciso duplicado em Art. 9: VII
private def inc_dup_dc11424a22e17653_c0 : String := "VII - avaliar e opinar sobre o potencial de agentes tóxicos prejudiciais à saúde e produtos\nquímicos desconhecidos ou insuficientemente avaliados quanto à sua toxicidade;\n\n"
private def inc_dup_dc11424a22e17653_c1 : String := "VII - interpretar e cumprir normas técnicas e os regulamentos legais, colaborando, sempre"
def inc_dup_dc11424a22e17653_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2010-12-16;3778", sourceId := 4149, snapshot := "txt/4149.txt", sha256 := "0583026d9763514e986ee5287a5cfd15ce7fe842762a651aa502056e946dc1ac", trechoExato := "", inicio := 12693, fim := 12954, linhaInicio := 268, linhaFim := 271, ponteiroJson := "", trechoPartes := [inc_dup_dc11424a22e17653_c0, inc_dup_dc11424a22e17653_c1] }
private def inc_dup_dc11424a22e17653_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 172, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc11424a22e17653_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_dc11424a22e17653_c0 = some (inc_dup_dc11424a22e17653_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_dc11424a22e17653_f1 : List Char := [Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 99, Char.ofNat 233, Char.ofNat 116, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_dc11424a22e17653_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_dc11424a22e17653_f1 :: inc_dup_dc11424a22e17653_s0.curFragsRev, charCount := 261, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_dc11424a22e17653_p1 : BrLaw.Evidencia.escanearParte inc_dup_dc11424a22e17653_s0 inc_dup_dc11424a22e17653_c1 = some (inc_dup_dc11424a22e17653_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_dc11424a22e17653_s0) (p := inc_dup_dc11424a22e17653_c1) (frag := inc_dup_dc11424a22e17653_f1) (n := 89) (by decide +kernel) rfl (by decide)
private theorem inc_dup_dc11424a22e17653_fim : BrLaw.Evidencia.finalizarScan inc_dup_dc11424a22e17653_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_dc11424a22e17653 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_dc11424a22e17653_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc11424a22e17653_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_dc11424a22e17653_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_dc11424a22e17653_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_dc11424a22e17653_fim (by decide +kernel)

end BrLaw.Achados.Foz
