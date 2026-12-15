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

-- LO 3654/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 24: II seguido de IV
private def salto_inc_5a05e6ac4aa5f40d_c0 : String := "II - dois servidores capacitados tecnicamente nas áreas contábil e jurídica, indicados pelo\nPrefeito Municipal;\n\n"
private def salto_inc_5a05e6ac4aa5f40d_c1 : String := "HI - um membro indicado pelo Conselho Municipal da área a qual a entidade prestar\nserviços, quando houver; e\n\nIV - um membro indicado pela Câmara Municipal."
def salto_inc_5a05e6ac4aa5f40d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2009-12-21;3654", sourceId := 4277, snapshot := "txt/4277.txt", sha256 := "dbba8e0edd2d312d31730820ae7d9f4ad2227277bb8167f0e53df3fa1de971dd", trechoExato := "", inicio := 19381, fim := 19650, linhaInicio := 446, linhaFim := 452, ponteiroJson := "", trechoPartes := [salto_inc_5a05e6ac4aa5f40d_c0, salto_inc_5a05e6ac4aa5f40d_c1] }
private def salto_inc_5a05e6ac4aa5f40d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 113, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5a05e6ac4aa5f40d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5a05e6ac4aa5f40d_c0 = some (salto_inc_5a05e6ac4aa5f40d_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5a05e6ac4aa5f40d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 109, Char.ofNat 226, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 98, Char.ofNat 109, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 109, Char.ofNat 117, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 269, lineCount := 6, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_5a05e6ac4aa5f40d_p1 : BrLaw.Evidencia.escanearParte salto_inc_5a05e6ac4aa5f40d_s0 salto_inc_5a05e6ac4aa5f40d_c1 = some (salto_inc_5a05e6ac4aa5f40d_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_5a05e6ac4aa5f40d_fim : BrLaw.Evidencia.finalizarScan salto_inc_5a05e6ac4aa5f40d_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_5a05e6ac4aa5f40d : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5a05e6ac4aa5f40d_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5a05e6ac4aa5f40d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5a05e6ac4aa5f40d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5a05e6ac4aa5f40d_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5a05e6ac4aa5f40d_fim (by decide +kernel)

-- LC 186/2011 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: I seguido de IV
private def salto_inc_73f3b253b4926c6a_c0 : String := "I. Anexo:\na) Tabela 1 - Fator K;\nb) Tabela II — Fator de Correção para área acima de 10.000,00m;\ne) Tabela Il - Fator Situação ou Localização na Quadra;\n"
private def salto_inc_73f3b253b4926c6a_c1 : String := "d) Tabela IV — Fator Topografia;\ne) Tabela V — Fator Pedologia;\nf) Tabela VI- Fator Tipo de Edificação;\nK - Anexo EH: Tabelas VII a XXIII - Pontos das Edificações;\nHI - Anexo HH:\n"
private def salto_inc_73f3b253b4926c6a_c2 : String := "a) Tabelas XXIV a XXXIV - Valores do m? da Construção; e\nb) Tabela XXXV - Totalização de Pontos; e\nIV - Anexo IV: Tabela XXXVI - Depreciação por Idade Aparente da Construção."
def salto_inc_73f3b253b4926c6a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2011-12-20;186", sourceId := 3655, snapshot := "txt/3655.txt", sha256 := "db61dd95ddd1893aab6d4fc16c080d228522032e5818cea608fdc31e6106fdab", trechoExato := "", inicio := 4578, fim := 5084, linhaInicio := 158, linhaFim := 169, ponteiroJson := "", trechoPartes := [salto_inc_73f3b253b4926c6a_c0, salto_inc_73f3b253b4926c6a_c1, salto_inc_73f3b253b4926c6a_c2] }
private def salto_inc_73f3b253b4926c6a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 153, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_73f3b253b4926c6a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_73f3b253b4926c6a_c0 = some (salto_inc_73f3b253b4926c6a_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.cabecalho .alinea 500 false, false)]) := by decide +kernel
private def salto_inc_73f3b253b4926c6a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 332, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_73f3b253b4926c6a_p1 : BrLaw.Evidencia.escanearParte salto_inc_73f3b253b4926c6a_s0 salto_inc_73f3b253b4926c6a_c1 = some (salto_inc_73f3b253b4926c6a_s1, [(.cabecalho .alinea 400 false, false), (.cabecalho .alinea 500 false, false), (.cabecalho .alinea 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_73f3b253b4926c6a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 65, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 73, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86, Char.ofNat 88, Char.ofNat 88, Char.ofNat 88, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 84, Char.ofNat 32, Char.ofNat 58, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 111, Char.ofNat 120, Char.ofNat 101, Char.ofNat 110, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 506, lineCount := 11, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_73f3b253b4926c6a_p2 : BrLaw.Evidencia.escanearParte salto_inc_73f3b253b4926c6a_s1 salto_inc_73f3b253b4926c6a_c2 = some (salto_inc_73f3b253b4926c6a_s2, [(.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private theorem salto_inc_73f3b253b4926c6a_fim : BrLaw.Evidencia.finalizarScan salto_inc_73f3b253b4926c6a_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_73f3b253b4926c6a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_73f3b253b4926c6a_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_73f3b253b4926c6a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_73f3b253b4926c6a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_73f3b253b4926c6a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_73f3b253b4926c6a_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_73f3b253b4926c6a_fim (by decide +kernel)

-- LC 147/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
def salto_inc_9b9c1c4e3b3c8ec4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2009-10-29;147", sourceId := 3723, snapshot := "txt/3723.txt", sha256 := "e9994c762c63928dcddbee61f888a26f1abdb905e5ff64199eabed2335a26bc9", trechoExato := "II - as finalidades gerais da Operação;\nHI - o programa básico da área e as intervenções previstas;\nIV - os benefícios gerais que direta ou indiretamente atenderão à população;", inicio := 2639, fim := 2815, linhaInicio := 70, linhaFim := 72, ponteiroJson := "" }
theorem salto_inc_9b9c1c4e3b3c8ec4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9b9c1c4e3b3c8ec4_evidencia .inciso 200 400 := by decide +kernel

-- LO 2824/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
def salto_inc_e8f6ba06148766c0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-10-20;2824", sourceId := 5018, snapshot := "txt/5018.txt", sha256 := "6b503bfbb17407b76807231b55ab92bfbb8f65f6f16f17b1d10d0938d5d18e5f", trechoExato := "II — 02 (dois) membros do Instituto de Transportes e Trânsito de Foz do Iguaçu —\nFOZTRANS;\n\nIV — 01 (um) membro da Procuradoria Geral do Município;", inicio := 2458, fim := 2605, linhaInicio := 61, linhaFim := 64, ponteiroJson := "" }
theorem salto_inc_e8f6ba06148766c0 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e8f6ba06148766c0_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Foz
