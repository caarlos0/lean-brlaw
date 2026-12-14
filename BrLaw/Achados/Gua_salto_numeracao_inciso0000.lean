import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 2188/2021 | verificada_no_kernel | Salto na numeração de incisos em Art. 19: II seguido de IV
def salto_inc_012b273cfd751316_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2021-09-02;2188", sourceId := 449, snapshot := "txt/449.txt", sha256 := "0275d1f042df5f3043e9b6e48302b599d4cb8fec2a1854eed455fe6a905a5f20", trechoExato := "II — Certidão de nascimento ou casamento, de todos os membros da família;\nIV — Comprovante de Residência;", inicio := 13147, fim := 13252, linhaInicio := 314, linhaFim := 315, ponteiroJson := "" }
theorem salto_inc_012b273cfd751316 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_012b273cfd751316_evidencia .inciso 200 400 := by decide +kernel

-- LO 1941/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
def salto_inc_06079bd899039411_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-07-08;1941", sourceId := 189, snapshot := "txt/189.txt", sha256 := "39c153c587de87ff81acd8a5e9c50a50ee6888fb38f0744cde21caae3d0684ce", trechoExato := "II - encaminhar, à autoridade judiciária, os casos de sua competência;\n\nIV - expedir notificações,", inicio := 6842, fim := 6940, linhaInicio := 231, linhaFim := 233, ponteiroJson := "" }
theorem salto_inc_06079bd899039411 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_06079bd899039411_evidencia .inciso 200 400 := by decide +kernel

-- LO 1941/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: X seguido de XII
private def salto_inc_350b28de4faad8e6_c0 : String := "X - acompanhar a elaboração e a ava\n\nsolicitação das modificações necessárias à consecução\nrecursos de sua competência;\n\nfilantrópicas e sem fins luc\n\n"
private def salto_inc_350b28de4faad8e6_c1 : String := "cadastramento de entidades que atuem na promoção das políticas p\n\nConselho;\n\nJuventude;\n\nsuplentes, mandato de dois an\n\nnove) anos, membros titulares e suplentes eleitos na\n\nsegmentos:\n\n"
private def salto_inc_350b28de4faad8e6_c2 : String := "COJEM,\n\npelo Prefeito, dentre os órga\nindicado pelo seu Presidente:\n\nXI\n\ns políticas públicas da juventude municipais;\nlocal na elaboração dos planos, programas, projetos\n\n"
private def salto_inc_350b28de4faad8e6_c3 : String := "s, modificações nas estruturas dos órgãos\noção, à proteção e à defesa dos direitos da\n\nrsos públicos federais,\n\nliação da proposta orçamentária do Município e a\n\n"
private def salto_inc_350b28de4faad8e6_c4 : String := "da política formulada bem como a análise da aplicação de\n\n- acompanhar a concessão de auxílios e subvenções às entidades particulares\n\nrativos atuantes no segmento da juventude;\n\n"
private def salto_inc_350b28de4faad8e6_c5 : String := "XII - a aprovação, de acordo com cri"
def salto_inc_350b28de4faad8e6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-07-08;1941", sourceId := 189, snapshot := "txt/189.txt", sha256 := "39c153c587de87ff81acd8a5e9c50a50ee6888fb38f0744cde21caae3d0684ce", trechoExato := "", inicio := 7105, fim := 7991, linhaInicio := 241, linhaFim := 283, ponteiroJson := "", trechoPartes := [salto_inc_350b28de4faad8e6_c0, salto_inc_350b28de4faad8e6_c1, salto_inc_350b28de4faad8e6_c2, salto_inc_350b28de4faad8e6_c3, salto_inc_350b28de4faad8e6_c4, salto_inc_350b28de4faad8e6_c5] }
private def salto_inc_350b28de4faad8e6_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_350b28de4faad8e6_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_350b28de4faad8e6_c0 = some (salto_inc_350b28de4faad8e6_s0, [(.cabecalho .inciso 1000 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_350b28de4faad8e6_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 337, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_350b28de4faad8e6_p1 : BrLaw.Evidencia.escanearParte salto_inc_350b28de4faad8e6_s0 salto_inc_350b28de4faad8e6_c1 = some (salto_inc_350b28de4faad8e6_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_350b28de4faad8e6_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 509, lineCount := 29, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_350b28de4faad8e6_p2 : BrLaw.Evidencia.escanearParte salto_inc_350b28de4faad8e6_s1 salto_inc_350b28de4faad8e6_c2 = some (salto_inc_350b28de4faad8e6_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_350b28de4faad8e6_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 671, lineCount := 36, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_350b28de4faad8e6_p3 : BrLaw.Evidencia.escanearParte salto_inc_350b28de4faad8e6_s2 salto_inc_350b28de4faad8e6_c3 = some (salto_inc_350b28de4faad8e6_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_350b28de4faad8e6_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 850, lineCount := 42, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_350b28de4faad8e6_p4 : BrLaw.Evidencia.escanearParte salto_inc_350b28de4faad8e6_s3 salto_inc_350b28de4faad8e6_c4 = some (salto_inc_350b28de4faad8e6_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_350b28de4faad8e6_f5 : List Char := [Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 88]
private def salto_inc_350b28de4faad8e6_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_350b28de4faad8e6_f5 :: salto_inc_350b28de4faad8e6_s4.curFragsRev, charCount := 886, lineCount := 42, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_350b28de4faad8e6_p5 : BrLaw.Evidencia.escanearParte salto_inc_350b28de4faad8e6_s4 salto_inc_350b28de4faad8e6_c5 = some (salto_inc_350b28de4faad8e6_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_350b28de4faad8e6_s4) (p := salto_inc_350b28de4faad8e6_c5) (frag := salto_inc_350b28de4faad8e6_f5) (n := 36) (by decide +kernel) rfl (by decide)
private theorem salto_inc_350b28de4faad8e6_fim : BrLaw.Evidencia.finalizarScan salto_inc_350b28de4faad8e6_s5 = some (.cabecalho .inciso 1200 false, false) := by decide +kernel
theorem salto_inc_350b28de4faad8e6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_350b28de4faad8e6_evidencia .inciso 1000 1200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_350b28de4faad8e6_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_350b28de4faad8e6_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_350b28de4faad8e6_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_350b28de4faad8e6_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_350b28de4faad8e6_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_350b28de4faad8e6_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_350b28de4faad8e6_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_350b28de4faad8e6_fim (by decide +kernel)

-- LO 1862/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 4, parágrafo único: I seguido de III
private def salto_inc_9d71332c9c4ed0e9_c0 : String := "I — interesse de ambas as partes na rescisão;\n\nH — interesse de uma ou de outra parte, independentemente\nde motivação, desde que comunicada por escrito a intenção de rescindi-la, com\n"
private def salto_inc_9d71332c9c4ed0e9_c1 : String := "antecedência mínima de 30 (trinta) dias;\n\nIII - em cumprimento de decisão judicial ou administrativa a"
def salto_inc_9d71332c9c4ed0e9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2013-12-16;1862", sourceId := 94, snapshot := "txt/94.txt", sha256 := "de30a28309d7756cfbe838869a388a364e28cd1a6791c4835719b2d11d8c6cf2", trechoExato := "", inicio := 3952, fim := 4237, linhaInicio := 86, linhaFim := 92, ponteiroJson := "", trechoPartes := [salto_inc_9d71332c9c4ed0e9_c0, salto_inc_9d71332c9c4ed0e9_c1] }
private def salto_inc_9d71332c9c4ed0e9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9d71332c9c4ed0e9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_9d71332c9c4ed0e9_c0 = some (salto_inc_9d71332c9c4ed0e9_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_9d71332c9c4ed0e9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 117, Char.ofNat 106, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73]], charCount := 285, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_9d71332c9c4ed0e9_p1 : BrLaw.Evidencia.escanearParte salto_inc_9d71332c9c4ed0e9_s0 salto_inc_9d71332c9c4ed0e9_c1 = some (salto_inc_9d71332c9c4ed0e9_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_9d71332c9c4ed0e9_fim : BrLaw.Evidencia.finalizarScan salto_inc_9d71332c9c4ed0e9_s1 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem salto_inc_9d71332c9c4ed0e9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9d71332c9c4ed0e9_evidencia .inciso 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9d71332c9c4ed0e9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_9d71332c9c4ed0e9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_9d71332c9c4ed0e9_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_9d71332c9c4ed0e9_fim (by decide +kernel)

end BrLaw.Achados.Gua
