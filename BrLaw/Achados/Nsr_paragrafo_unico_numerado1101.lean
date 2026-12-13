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

-- LC 33/2018 | verificada_no_kernel | Art. 2 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_ad31baa7f5596da2_c0 : String := "Art. 2º Compõem os perímetros urbanos de Nova Santa Rosa: \nI - A Sede do Município; \nII - A Sede do Distrito de Alto Santa Fé; \nIII - A Sede do Distrito de Planalto do Oeste; \n"
private def par_isolado_ad31baa7f5596da2_c1 : String := "IV - A Sede do Distrito de Vila Cristal \n§1º Outras áreas urbanas poderão ser definidas em leis específicas. \n"
private def par_isolado_ad31baa7f5596da2_c2 : String := "Art. 3º O memorial descritivo e a representação cartográfica dos Perímetros "
def par_isolado_ad31baa7f5596da2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2018-12-27;33", sourceId := 1586031452, snapshot := "txt/1586031452.txt", sha256 := "d9a131f41757ccf7b580a988e9920b92d0e967497d157fd8d74939aaba46e155", trechoExato := "", inicio := 1183, fim := 1545, linhaInicio := 24, linhaFim := 30, ponteiroJson := "", trechoPartes := [par_isolado_ad31baa7f5596da2_c0, par_isolado_ad31baa7f5596da2_c1, par_isolado_ad31baa7f5596da2_c2] }
private def par_isolado_ad31baa7f5596da2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 176, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_ad31baa7f5596da2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_ad31baa7f5596da2_c0 = some (par_isolado_ad31baa7f5596da2_s0, [(.cabecalho .artigo 200 false, false), (.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def par_isolado_ad31baa7f5596da2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 286, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_ad31baa7f5596da2_p1 : BrLaw.Evidencia.escanearParte par_isolado_ad31baa7f5596da2_s0 par_isolado_ad31baa7f5596da2_c1 = some (par_isolado_ad31baa7f5596da2_s1, [(.cabecalho .inciso 400 false, false), (.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_isolado_ad31baa7f5596da2_f2 : List Char := [Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 101, Char.ofNat 109, Char.ofNat 237, Char.ofNat 114, Char.ofNat 101, Char.ofNat 80, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 225, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 109, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 79, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def par_isolado_ad31baa7f5596da2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_ad31baa7f5596da2_f2 :: par_isolado_ad31baa7f5596da2_s1.curFragsRev, charCount := 362, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_ad31baa7f5596da2_p2 : BrLaw.Evidencia.escanearParte par_isolado_ad31baa7f5596da2_s1 par_isolado_ad31baa7f5596da2_c2 = some (par_isolado_ad31baa7f5596da2_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_ad31baa7f5596da2_s1) (p := par_isolado_ad31baa7f5596da2_c2) (frag := par_isolado_ad31baa7f5596da2_f2) (n := 76) (by decide +kernel) rfl (by decide)
private theorem par_isolado_ad31baa7f5596da2_fim : BrLaw.Evidencia.finalizarScan par_isolado_ad31baa7f5596da2_s2 = some (.cabecalho .artigo 300 false, false) := by decide +kernel
theorem par_isolado_ad31baa7f5596da2 : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_ad31baa7f5596da2_evidencia 200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_ad31baa7f5596da2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_ad31baa7f5596da2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_ad31baa7f5596da2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_ad31baa7f5596da2_s2))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_ad31baa7f5596da2_fim (by decide +kernel)

end BrLaw.Achados.Nsr
