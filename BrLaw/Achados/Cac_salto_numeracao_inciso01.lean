import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- DL 67/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 10: IX seguido de XI
def salto_inc_1e7d7b1eebc4774b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2022-08-17;67", sourceId := 347, snapshot := "txt/347.txt", sha256 := "aec315946389754923a26da0fc2a01e105d833900da5a8f2d1313d3ac1ec5439", trechoExato := "IX - Irene Carniatto;\nX -Jair Ântonio Cruz Siqueira;\nXI - Jerry Âdriani Johann;", inicio := 1234, fim := 1313, linhaInicio := 26, linhaFim := 28, ponteiroJson := "" }
theorem salto_inc_1e7d7b1eebc4774b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1e7d7b1eebc4774b_evidencia .inciso 900 1100 := by decide +kernel

-- RES 52/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 22: V seguido de VII
private def salto_inc_20c9c82aada57de5_c0 : String := "V - completude de bases de dados, as quais devem ser disponib ilizadas em sua forma\npill,;'dia, com o maiot grau de granularidade possivel, ou referenciar bases prim6rias, quando\n"
private def salto_inc_20c9c82aada57de5_c1 : String := "disponibiJizadas de forma agregada;\nYI - zfizlizagio peri6dica, mantdo o hist6rico, de forma a gzranitr a perenidade de dados,\n"
private def salto_inc_20c9c82aada57de5_c2 : String := "a padtonizaglo de estruturas de informagio e o valor dos dados i sociedade e a atertder is\nnecessidades de seus usrririos;\n"
private def salto_inc_20c9c82aada57de5_c3 : String := "VII - tespeito i ptivacidade dos dados pessoais e dos dados sensiveis, sem prejuizo dos"
def salto_inc_20c9c82aada57de5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2025-05-28;52", sourceId := 479, snapshot := "txt/479.txt", sha256 := "0ab06f66f2c0330c47d5f7fbbbac84152758c15ec02ded9cc6c51f152a6512a2", trechoExato := "", inicio := 20874, fim := 21390, linhaInicio := 316, linhaFim := 322, ponteiroJson := "", trechoPartes := [salto_inc_20c9c82aada57de5_c0, salto_inc_20c9c82aada57de5_c1, salto_inc_20c9c82aada57de5_c2, salto_inc_20c9c82aada57de5_c3] }
private def salto_inc_20c9c82aada57de5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20c9c82aada57de5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_20c9c82aada57de5_c0 = some (salto_inc_20c9c82aada57de5_s0, [(.cabecalho .inciso 500 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20c9c82aada57de5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_20c9c82aada57de5_p1 : BrLaw.Evidencia.escanearParte salto_inc_20c9c82aada57de5_s0 salto_inc_20c9c82aada57de5_c1 = some (salto_inc_20c9c82aada57de5_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20c9c82aada57de5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 429, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20c9c82aada57de5_p2 : BrLaw.Evidencia.escanearParte salto_inc_20c9c82aada57de5_s1 salto_inc_20c9c82aada57de5_c2 = some (salto_inc_20c9c82aada57de5_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20c9c82aada57de5_f3 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 122, Char.ofNat 105, Char.ofNat 117, Char.ofNat 106, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 101, Char.ofNat 118, Char.ofNat 105, Char.ofNat 115, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 112, Char.ofNat 32, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def salto_inc_20c9c82aada57de5_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_20c9c82aada57de5_f3 :: salto_inc_20c9c82aada57de5_s2.curFragsRev, charCount := 516, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20c9c82aada57de5_p3 : BrLaw.Evidencia.escanearParte salto_inc_20c9c82aada57de5_s2 salto_inc_20c9c82aada57de5_c3 = some (salto_inc_20c9c82aada57de5_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_20c9c82aada57de5_s2) (p := salto_inc_20c9c82aada57de5_c3) (frag := salto_inc_20c9c82aada57de5_f3) (n := 87) (by decide +kernel) rfl (by decide)
private theorem salto_inc_20c9c82aada57de5_fim : BrLaw.Evidencia.finalizarScan salto_inc_20c9c82aada57de5_s3 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem salto_inc_20c9c82aada57de5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_20c9c82aada57de5_evidencia .inciso 500 700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20c9c82aada57de5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20c9c82aada57de5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20c9c82aada57de5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20c9c82aada57de5_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_20c9c82aada57de5_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_20c9c82aada57de5_fim (by decide +kernel)

-- RES 32/2007 | verificada_no_kernel | Salto na numeração de incisos em Art. 29: X seguido de XII
def salto_inc_a80da800c43ed650_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2007-12-12;32", sourceId := 104, snapshot := "txt/104.txt", sha256 := "f11e592e7b0e7d58f473461bd3ea736794fc8d3486aeaf722bde970d8e57e55d", trechoExato := "X – preparar os documentos necessários à contabilização \n \nXII – outras atividades correlatas. ", inicio := 32299, fim := 32394, linhaInicio := 912, linhaFim := 914, ponteiroJson := "" }
theorem salto_inc_a80da800c43ed650 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_a80da800c43ed650_evidencia .inciso 1000 1200 := by decide +kernel

-- DL 128/2024 | nao_verificada | Salto na numeração de incisos em Art. 13: III seguido de V
def salto_inc_b6ca4d5407148827_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-03-28;128", sourceId := 431, snapshot := "txt/431.txt", sha256 := "79704f70346d6e17b5081ac305cc41d9f80a1bb3c73644ef5d78372f062c4de9", trechoExato := "III - Guarda Municipal;", inicio := 8003, fim := 8026, linhaInicio := 155, linhaFim := 155, ponteiroJson := "" }, { papel := "inciso_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2024-03-28;128", sourceId := 431, snapshot := "txt/431.txt", sha256 := "79704f70346d6e17b5081ac305cc41d9f80a1bb3c73644ef5d78372f062c4de9", trechoExato := "V - Bombeiro;", inicio := 8058, fim := 8071, linhaInicio := 157, linhaFim := 157, ponteiroJson := "" }]
theorem salto_inc_b6ca4d5407148827 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_inc_b6ca4d5407148827_evidencias ((BrLaw.saltos [100, 200, 300, 500, 600, 700, 800, 100, 200, 300]).contains (300, 500) = true) := by decide +kernel

end BrLaw.Achados.Cac
