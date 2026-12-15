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

-- LO 4485/2016 | verificada_no_kernel | Inciso duplicado em Art. 6: I
private def inc_dup_64a60886a4f35984_c0 : String := "I - a qualquer hora do dia ou da noite, quando em atendimento a pedido formulado pelo paciente\nou seu responsável legal; e\n\n"
private def inc_dup_64a60886a4f35984_c1 : String := "KI - entre as 08:00 e 22:00 horas, quando feitas por iniciativa própria.\n\n$ 1º A visita religiosa poderá ser interrompida:\n\n"
private def inc_dup_64a60886a4f35984_c2 : String := "I - quando houver necessidade da realização de procedimentos médicos:"
def inc_dup_64a60886a4f35984_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2016-12-08;4485", sourceId := 414, snapshot := "txt/414.txt", sha256 := "6a0179895e90b1070b6923feda1ac4f8920ad8de8adc95ab1a3daa5237b071e4", trechoExato := "", inicio := 3899, fim := 4216, linhaInicio := 84, linhaFim := 91, ponteiroJson := "", trechoPartes := [inc_dup_64a60886a4f35984_c0, inc_dup_64a60886a4f35984_c1, inc_dup_64a60886a4f35984_c2] }
private def inc_dup_64a60886a4f35984_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 124, lineCount := 3, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_64a60886a4f35984_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_64a60886a4f35984_c0 = some (inc_dup_64a60886a4f35984_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_64a60886a4f35984_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 248, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_64a60886a4f35984_p1 : BrLaw.Evidencia.escanearParte inc_dup_64a60886a4f35984_s0 inc_dup_64a60886a4f35984_c1 = some (inc_dup_64a60886a4f35984_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_64a60886a4f35984_f2 : List Char := [Char.ofNat 58, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 233, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 117, Char.ofNat 111, Char.ofNat 104, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_64a60886a4f35984_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_64a60886a4f35984_f2 :: inc_dup_64a60886a4f35984_s1.curFragsRev, charCount := 317, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_64a60886a4f35984_p2 : BrLaw.Evidencia.escanearParte inc_dup_64a60886a4f35984_s1 inc_dup_64a60886a4f35984_c2 = some (inc_dup_64a60886a4f35984_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_64a60886a4f35984_s1) (p := inc_dup_64a60886a4f35984_c2) (frag := inc_dup_64a60886a4f35984_f2) (n := 69) (by decide +kernel) rfl (by decide)
private theorem inc_dup_64a60886a4f35984_fim : BrLaw.Evidencia.finalizarScan inc_dup_64a60886a4f35984_s2 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_64a60886a4f35984 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_64a60886a4f35984_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_64a60886a4f35984_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_64a60886a4f35984_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_64a60886a4f35984_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_64a60886a4f35984_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_64a60886a4f35984_fim (by decide +kernel)

-- LO 2831/2003 | verificada_no_kernel | Inciso duplicado em Art. 3: II
def inc_dup_9beb82e423e5c12d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-11-03;2831", sourceId := 5009, snapshot := "txt/5009.txt", sha256 := "705c8ced212240134e1a4dff7f700cede2cd61ee761b2a02c5aaee97001c4ef7", trechoExato := "II — três vereadores representantes da Câmara Municipal de Foz do Iguaçu;\n\nII — cinco representantes regionais, designados nas regiões mais populosas do", inicio := 2369, fim := 2521, linhaInicio := 80, linhaFim := 82, ponteiroJson := "" }
theorem inc_dup_9beb82e423e5c12d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_9beb82e423e5c12d_evidencia .inciso [200] := by decide +kernel

-- LO 4362/2015 | nao_verificada | Inciso duplicado em Art. 10: I
def inc_dup_ea1eb0143450c630_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2015-08-17;4362", sourceId := 561, snapshot := "txt/561.txt", sha256 := "bc41456b13e2170b34201895e724a38c831e5c31aaa268fc65e397c1226d7da1", trechoExato := "I - será considerado com desempenho insuficiente o Profissional do Magistério que obtiver a", inicio := 11067, fim := 11158, linhaInicio := 207, linhaFim := 207, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2015-08-17;4362", sourceId := 561, snapshot := "txt/561.txt", sha256 := "bc41456b13e2170b34201895e724a38c831e5c31aaa268fc65e397c1226d7da1", trechoExato := "I - analisar e julgar as avaliações especiais de desempenho que requeiram revisão, em grau", inicio := 12945, fim := 13035, linhaInicio := 242, linhaFim := 242, ponteiroJson := "" }]
theorem inc_dup_ea1eb0143450c630 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_ea1eb0143450c630_evidencias (BrLaw.todosDuplicados [100, 100] [100] = true) := by decide +kernel

-- LO 4882/2020 | verificada_no_kernel | Inciso duplicado em Art. 1: II
private def inc_dup_f8ae759e7f5ada73_c0 : String := "II — tampas de bueiros, fios de cobre de cabos de telefonia e energia elétrica, hastes de cobre de\n"
private def inc_dup_f8ae759e7f5ada73_c1 : String := "alumínio. hidrômetros. abrigos protetores de hidrômetros, grades de ferro para proteção de bocas de lobo,\n"
private def inc_dup_f8ae759e7f5ada73_c2 : String := "baterias estacionárias de rede de telefonia e assemelhados de serviços públicos:\n\nII — cabos de rede elétrica, telefonia. tv a cabo e internet utilizados em instalações residenciais,"
def inc_dup_f8ae759e7f5ada73_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-08-05;4882", sourceId := 709, snapshot := "txt/709.txt", sha256 := "309ebfef52fc27c8691ff0da9a5751b8db6d2b25ff66ae40ef632b265d464a8c", trechoExato := "", inicio := 884, fim := 1271, linhaInicio := 23, linhaFim := 27, ponteiroJson := "", trechoPartes := [inc_dup_f8ae759e7f5ada73_c0, inc_dup_f8ae759e7f5ada73_c1, inc_dup_f8ae759e7f5ada73_c2] }
private def inc_dup_f8ae759e7f5ada73_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 99, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f8ae759e7f5ada73_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f8ae759e7f5ada73_c0 = some (inc_dup_f8ae759e7f5ada73_s0, [(.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_f8ae759e7f5ada73_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 205, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_f8ae759e7f5ada73_p1 : BrLaw.Evidencia.escanearParte inc_dup_f8ae759e7f5ada73_s0 inc_dup_f8ae759e7f5ada73_c1 = some (inc_dup_f8ae759e7f5ada73_s1, [(.texto, false)]) := by decide +kernel
private def inc_dup_f8ae759e7f5ada73_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 116, Char.ofNat 101, Char.ofNat 110, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 118, Char.ofNat 116, Char.ofNat 32, Char.ofNat 46, Char.ofNat 97, Char.ofNat 105, Char.ofNat 110, Char.ofNat 111, Char.ofNat 102, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 233, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 98, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 387, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f8ae759e7f5ada73_p2 : BrLaw.Evidencia.escanearParte inc_dup_f8ae759e7f5ada73_s1 inc_dup_f8ae759e7f5ada73_c2 = some (inc_dup_f8ae759e7f5ada73_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_f8ae759e7f5ada73_fim : BrLaw.Evidencia.finalizarScan inc_dup_f8ae759e7f5ada73_s2 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_f8ae759e7f5ada73 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f8ae759e7f5ada73_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f8ae759e7f5ada73_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f8ae759e7f5ada73_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f8ae759e7f5ada73_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f8ae759e7f5ada73_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f8ae759e7f5ada73_fim (by decide +kernel)

end BrLaw.Achados.Foz
