import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mis

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mis

-- RES 14/2026 | verificada_no_kernel | Inciso duplicado em Art. 79: II
def inc_dup_33944b6c2be32e99_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;14", sourceId := 889, snapshot := "txt/889.txt", sha256 := "f3a31580371be687247775bd3b92dd4c1eef1d311e277bdd59ba73fc4abb4aa1", trechoExato := "II — a identificação do processo;\n\nII — a data inicial e final do prazo de consulta;", inicio := 8104, fim := 8188, linhaInicio := 204, linhaFim := 206, ponteiroJson := "" }
theorem inc_dup_33944b6c2be32e99 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_33944b6c2be32e99_evidencia .inciso [200] := by decide +kernel

-- RES 7/2026 | verificada_no_kernel | Inciso duplicado em Art. 5: II
def inc_dup_3bcc06e68bc97088_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-10-26;7", sourceId := 876, snapshot := "txt/876.txt", sha256 := "b1cfcffa0c42df1479953e76621ab3a8d12227416096eb52a43db5e4b5402d61", trechoExato := "II — interesse público devidamente justificado;\n\nII — disponibilidade orçamentária e financeira;", inicio := 2368, fim := 2464, linhaInicio := 55, linhaFim := 57, ponteiroJson := "" }
theorem inc_dup_3bcc06e68bc97088 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_3bcc06e68bc97088_evidencia .inciso [200] := by decide +kernel

-- DL 14/2022 | verificada_no_kernel | Inciso duplicado em Art. 1: II
private def inc_dup_68a3b9c781cb7484_c0 : String := "II - R$ 40.500,00 (quarenta mil e quinhentos reais) para realização da 29º\nEdição Regionalito Futsal, Bocha e Bolão – 04 a 25 de fevereiro de 2023;\n"
private def inc_dup_68a3b9c781cb7484_c1 : String := "       II - R$ 12.500,00 (doze mil e quinhentos reais) para realização do Mais Verão\n– 28 e 29 de janeiro de 2023;\n"
private def inc_dup_68a3b9c781cb7484_c2 : String := "       II - R$ 41.120,00 (quarenta e um mil cento e vinte reais) para realização da"
def inc_dup_68a3b9c781cb7484_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:decreto.legislativo:2022-12-12;14", sourceId := 97, snapshot := "txt/97.txt", sha256 := "bba083df25fcbeba7d05150555b62cdb1efb8966e562fce299daca398949a937", trechoExato := "", inicio := 1104, fim := 1450, linhaInicio := 21, linhaFim := 25, ponteiroJson := "", trechoPartes := [inc_dup_68a3b9c781cb7484_c0, inc_dup_68a3b9c781cb7484_c1, inc_dup_68a3b9c781cb7484_c2] }
private def inc_dup_68a3b9c781cb7484_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 148, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_68a3b9c781cb7484_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_68a3b9c781cb7484_c0 = some (inc_dup_68a3b9c781cb7484_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_68a3b9c781cb7484_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 263, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_68a3b9c781cb7484_p1 : BrLaw.Evidencia.escanearParte inc_dup_68a3b9c781cb7484_s0 inc_dup_68a3b9c781cb7484_c1 = some (inc_dup_68a3b9c781cb7484_s1, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_68a3b9c781cb7484_f2 : List Char := [Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 41, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 32, Char.ofNat 108, Char.ofNat 105, Char.ofNat 109, Char.ofNat 32, Char.ofNat 109, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 40, Char.ofNat 32, Char.ofNat 48, Char.ofNat 48, Char.ofNat 44, Char.ofNat 48, Char.ofNat 50, Char.ofNat 49, Char.ofNat 46, Char.ofNat 49, Char.ofNat 52, Char.ofNat 32, Char.ofNat 36, Char.ofNat 82, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def inc_dup_68a3b9c781cb7484_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_68a3b9c781cb7484_f2 :: inc_dup_68a3b9c781cb7484_s1.curFragsRev, charCount := 346, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_68a3b9c781cb7484_p2 : BrLaw.Evidencia.escanearParte inc_dup_68a3b9c781cb7484_s1 inc_dup_68a3b9c781cb7484_c2 = some (inc_dup_68a3b9c781cb7484_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_68a3b9c781cb7484_s1) (p := inc_dup_68a3b9c781cb7484_c2) (frag := inc_dup_68a3b9c781cb7484_f2) (n := 83) (by decide +kernel) rfl (by decide)
private theorem inc_dup_68a3b9c781cb7484_fim : BrLaw.Evidencia.finalizarScan inc_dup_68a3b9c781cb7484_s2 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_68a3b9c781cb7484 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_68a3b9c781cb7484_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_68a3b9c781cb7484_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_68a3b9c781cb7484_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_68a3b9c781cb7484_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_68a3b9c781cb7484_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_68a3b9c781cb7484_fim (by decide +kernel)

-- RES 6/2026 | verificada_no_kernel | Inciso duplicado em Art. 11: II
def inc_dup_6d046311a8ffd4e1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-09-28;6", sourceId := 866, snapshot := "txt/866.txt", sha256 := "19d9a709a12ec7e142ae6edc39c9173bfd456e00244c3f3ef0735961375e02a9", trechoExato := "II - objetivo;\nII - justificativa;", inicio := 3272, fim := 3306, linhaInicio := 101, linhaFim := 102, ponteiroJson := "" }
theorem inc_dup_6d046311a8ffd4e1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_6d046311a8ffd4e1_evidencia .inciso [200] := by decide +kernel

-- RES 14/2026 | verificada_no_kernel | Inciso duplicado em Art. 4: II
def inc_dup_75714eb5026973fe_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;14", sourceId := 889, snapshot := "txt/889.txt", sha256 := "f3a31580371be687247775bd3b92dd4c1eef1d311e277bdd59ba73fc4abb4aa1", trechoExato := "II - o relatório técnico que fundamentou a manifestação;\n\nII - os demonstrativos contábeis, fiscais, orçamentários e financeiros", inicio := 3786, fim := 3914, linhaInicio := 90, linhaFim := 92, ponteiroJson := "" }
theorem inc_dup_75714eb5026973fe : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_75714eb5026973fe_evidencia .inciso [200] := by decide +kernel

-- RES 6/2026 | verificada_no_kernel | Inciso duplicado em Art. 16: II
def inc_dup_7e5b152952e45129_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-09-28;6", sourceId := 866, snapshot := "txt/866.txt", sha256 := "19d9a709a12ec7e142ae6edc39c9173bfd456e00244c3f3ef0735961375e02a9", trechoExato := "II — fotografias;\nII - vídeos;", inicio := 4275, fim := 4305, linhaInicio := 135, linhaFim := 136, ponteiroJson := "" }
theorem inc_dup_7e5b152952e45129 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_7e5b152952e45129_evidencia .inciso [200] := by decide +kernel

-- RES 11/2026 | verificada_no_kernel | Inciso duplicado em Art. 22: I
def inc_dup_a248c8b910b0456c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;11", sourceId := 886, snapshot := "txt/886.txt", sha256 := "33fc48233652b4d9e0471ebfe2271239b9898bddb47a3a16673583b3cdbb52e5", trechoExato := "I — receber pedidos de acesso à informação, tanto eletrônicos quanto presenciais;\nI — registrar e acompanhar as solicitações;", inicio := 8399, fim := 8524, linhaInicio := 171, linhaFim := 172, ponteiroJson := "" }
theorem inc_dup_a248c8b910b0456c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a248c8b910b0456c_evidencia .inciso [100] := by decide +kernel

-- RES 11/2026 | verificada_no_kernel | Inciso duplicado em Art. 18: II
private def inc_dup_c44ce19d5dcd935d_c0 : String := "II — registro da solicitação, com identificação do requerente, descrição do pedido,\ndata de recebimento e número de protocolo, quando aplicável;\n"
private def inc_dup_c44ce19d5dcd935d_c1 : String := "II — análise inicial pelo responsável pelo SIC, para verificar a clareza do pedido e"
def inc_dup_c44ce19d5dcd935d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;11", sourceId := 886, snapshot := "txt/886.txt", sha256 := "33fc48233652b4d9e0471ebfe2271239b9898bddb47a3a16673583b3cdbb52e5", trechoExato := "", inicio := 6821, fim := 7050, linhaInicio := 144, linhaFim := 146, ponteiroJson := "", trechoPartes := [inc_dup_c44ce19d5dcd935d_c0, inc_dup_c44ce19d5dcd935d_c1] }
private def inc_dup_c44ce19d5dcd935d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 145, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c44ce19d5dcd935d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_c44ce19d5dcd935d_c0 = some (inc_dup_c44ce19d5dcd935d_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_c44ce19d5dcd935d_f1 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 122, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 67, Char.ofNat 73, Char.ofNat 83, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 225, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 105, Char.ofNat 108, Char.ofNat 225, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_c44ce19d5dcd935d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_c44ce19d5dcd935d_f1 :: inc_dup_c44ce19d5dcd935d_s0.curFragsRev, charCount := 229, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c44ce19d5dcd935d_p1 : BrLaw.Evidencia.escanearParte inc_dup_c44ce19d5dcd935d_s0 inc_dup_c44ce19d5dcd935d_c1 = some (inc_dup_c44ce19d5dcd935d_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_c44ce19d5dcd935d_s0) (p := inc_dup_c44ce19d5dcd935d_c1) (frag := inc_dup_c44ce19d5dcd935d_f1) (n := 84) (by decide +kernel) rfl (by decide)
private theorem inc_dup_c44ce19d5dcd935d_fim : BrLaw.Evidencia.finalizarScan inc_dup_c44ce19d5dcd935d_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_c44ce19d5dcd935d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c44ce19d5dcd935d_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c44ce19d5dcd935d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c44ce19d5dcd935d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_c44ce19d5dcd935d_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_c44ce19d5dcd935d_fim (by decide +kernel)

-- RES 11/2026 | verificada_no_kernel | Inciso duplicado em Art. 2: II
def inc_dup_cba3a263076f807f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;11", sourceId := 886, snapshot := "txt/886.txt", sha256 := "33fc48233652b4d9e0471ebfe2271239b9898bddb47a3a16673583b3cdbb52e5", trechoExato := "II — disponibilização de canais para recebimento e atendimento de pedidos de\nacesso à informação;\nII — adoção de procedimentos objetivos, ágeis, transparentes e de fácil", inicio := 982, fim := 1151, linhaInicio := 34, linhaFim := 36, ponteiroJson := "" }
theorem inc_dup_cba3a263076f807f : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_cba3a263076f807f_evidencia .inciso [200] := by decide +kernel

-- RES 6/2026 | verificada_no_kernel | Inciso duplicado em Art. 20: II
def inc_dup_daea05414615286d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-09-28;6", sourceId := 866, snapshot := "txt/866.txt", sha256 := "19d9a709a12ec7e142ae6edc39c9173bfd456e00244c3f3ef0735961375e02a9", trechoExato := "II - ações previstas;\nII - cronograma;", inicio := 5151, fim := 5189, linhaInicio := 164, linhaFim := 165, ponteiroJson := "" }
theorem inc_dup_daea05414615286d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_daea05414615286d_evidencia .inciso [200] := by decide +kernel

-- RES 11/2026 | verificada_no_kernel | Inciso duplicado em Art. 23: II
def inc_dup_e8b79b741e5d021b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;missal:municipal:resolucao:2026-11-23;11", sourceId := 886, snapshot := "txt/886.txt", sha256 := "33fc48233652b4d9e0471ebfe2271239b9898bddb47a3a16673583b3cdbb52e5", trechoExato := "II — verificar a exatidão e a integridade das informações fornecidas;\nII — encaminhar as informações ao SIC dentro dos prazos estabelecidos;", inicio := 9591, fim := 9731, linhaInicio := 195, linhaFim := 196, ponteiroJson := "" }
theorem inc_dup_e8b79b741e5d021b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e8b79b741e5d021b_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Mis
