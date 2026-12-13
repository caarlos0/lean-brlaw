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

-- LO 281/2000 | nao_verificada | Inciso duplicado em Art. 15: II, V, VI, IX
def inc_dup_4070472f381b47fb_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "II - Re/ocar empresas industriais, comerciais e prestadoras de servù;os,", inicio := 13998, fim := 14070, linhaInicio := 507, linhaFim := 507, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "II - Спаг, е тaпter о foтeпto рага а тelhoria de pastageпs, piscicultura,", inicio := 15443, fim := 15516, linhaInicio := 557, linhaFim := 557, ponteiroJson := "" }]
theorem inc_dup_4070472f381b47fb : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_4070472f381b47fb_evidencias (BrLaw.todosDuplicados [200, 500, 600, 700, 800, 900, 1000, 200, 400, 500, 600, 900] [200, 500, 600, 900] = true) := by decide +kernel

-- LO 690/2007 | verificada_no_kernel | Inciso duplicado em Art. 16: III
private def inc_dup_f97d4c8698b62422_c0 : String := "III - os conhecimentos do profissional da educa9ao.\n\n      \x1f2° A avaliaC;8o de desempenha e a avaliar;:to de conhecimentos ser:to realizadas\n"
private def inc_dup_f97d4c8698b62422_c1 : String := "anualmenle, enquanlo a pontua9ao de qualifica9ao a cada 2 (dois) anos.\n      \x1f3° A avalia\x1fao de conhecimentos abrangera conteudos especificos para 0 exerclcio\n"
private def inc_dup_f97d4c8698b62422_c2 : String := "da funylio do profissional da educa9ao e estara associada as alividades de capacita9ao\npromovidas ou oferecidas pelo 6rgao Municipal de Educaylio.\n"
private def inc_dup_f97d4c8698b62422_c3 : String := "      \x1f4° A pontuaylio para avan90 horizontal sera detemninada pela media ponderada dos\nfatores a que se refere 0 paragrafo 10 lomando-se:\n"
private def inc_dup_f97d4c8698b62422_c4 : String := "      1_ a mMia aritmelica das avalia<;6es anuais de desempenho. COm peso 4 (quatro);\n      11 - a pontuaylio da qualificaylio, com peso 3 (tres);\n"
private def inc_dup_f97d4c8698b62422_c5 : String := "      III - a media aritmelica das avalia900s de conhecimenlos, com peso 3 (lres)."
def inc_dup_f97d4c8698b62422_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-11-08;690", sourceId := 954430145779, snapshot := "txt/954430145779.txt", sha256 := "7178cc76fb4bd182ffd0c068b32aa96fb33a2f5afd260a928919204cd5d12090", trechoExato := "", inicio := 13921, fim := 14736, linhaInicio := 252, linhaFim := 263, ponteiroJson := "", trechoPartes := [inc_dup_f97d4c8698b62422_c0, inc_dup_f97d4c8698b62422_c1, inc_dup_f97d4c8698b62422_c2, inc_dup_f97d4c8698b62422_c3, inc_dup_f97d4c8698b62422_c4, inc_dup_f97d4c8698b62422_c5] }
private def inc_dup_f97d4c8698b62422_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 141, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f97d4c8698b62422_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_f97d4c8698b62422_c0 = some (inc_dup_f97d4c8698b62422_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f97d4c8698b62422_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 300, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f97d4c8698b62422_p1 : BrLaw.Evidencia.escanearParte inc_dup_f97d4c8698b62422_s0 inc_dup_f97d4c8698b62422_c1 = some (inc_dup_f97d4c8698b62422_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f97d4c8698b62422_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 447, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f97d4c8698b62422_p2 : BrLaw.Evidencia.escanearParte inc_dup_f97d4c8698b62422_s1 inc_dup_f97d4c8698b62422_c2 = some (inc_dup_f97d4c8698b62422_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f97d4c8698b62422_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 586, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f97d4c8698b62422_p3 : BrLaw.Evidencia.escanearParte inc_dup_f97d4c8698b62422_s2 inc_dup_f97d4c8698b62422_c3 = some (inc_dup_f97d4c8698b62422_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f97d4c8698b62422_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 733, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f97d4c8698b62422_p4 : BrLaw.Evidencia.escanearParte inc_dup_f97d4c8698b62422_s3 inc_dup_f97d4c8698b62422_c4 = some (inc_dup_f97d4c8698b62422_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_f97d4c8698b62422_f5 : List Char := [Char.ofNat 46, Char.ofNat 41, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 108, Char.ofNat 40, Char.ofNat 32, Char.ofNat 51, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 108, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 104, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 48, Char.ofNat 48, Char.ofNat 57, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 101, Char.ofNat 109, Char.ofNat 116, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def inc_dup_f97d4c8698b62422_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_f97d4c8698b62422_f5 :: inc_dup_f97d4c8698b62422_s4.curFragsRev, charCount := 815, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_f97d4c8698b62422_p5 : BrLaw.Evidencia.escanearParte inc_dup_f97d4c8698b62422_s4 inc_dup_f97d4c8698b62422_c5 = some (inc_dup_f97d4c8698b62422_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_f97d4c8698b62422_s4) (p := inc_dup_f97d4c8698b62422_c5) (frag := inc_dup_f97d4c8698b62422_f5) (n := 82) (by decide +kernel) rfl (by decide)
private theorem inc_dup_f97d4c8698b62422_fim : BrLaw.Evidencia.finalizarScan inc_dup_f97d4c8698b62422_s5 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem inc_dup_f97d4c8698b62422 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f97d4c8698b62422_evidencia .inciso [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f97d4c8698b62422_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f97d4c8698b62422_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f97d4c8698b62422_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f97d4c8698b62422_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f97d4c8698b62422_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_f97d4c8698b62422_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_f97d4c8698b62422_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_f97d4c8698b62422_fim (by decide +kernel)

end BrLaw.Achados.Mer
