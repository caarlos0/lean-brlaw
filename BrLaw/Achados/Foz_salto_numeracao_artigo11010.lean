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

-- LO 2910/2004 | verificada_no_kernel | Salto na numeração de artigos: Art. 4 seguido de Art. 6
private def salto_art_3f6832869c0e0ef9_c0 : String := "Art. 4º Nas hipóteses dos incisos T a III do artigo 1º, em havendo ação penal em trâmite pelo\n"
private def salto_art_3f6832869c0e0ef9_c1 : String := "mesmo fato, a autoridade administrativa poderá suspender o processo administrativo, se entender\n"
private def salto_art_3f6832869c0e0ef9_c2 : String := "conveniente, mediante despacho fundamentado da «utoridade que o presida, até julgamento final\nda respectiva ação.\n\nno qual tenha sido\no foi praticada no:\n"
private def salto_art_3f6832869c0e0ef9_c3 : String := "seu interesse ou em seu benefício, por decisão de seu representante ng atual, ou de seu\n\nDrsféiturea do Municipio de Hey do Fguaçu\n\nESTADO DO PARANÁ\n\n./Lei nº 2.910 — fls. 02\n\n"
private def salto_art_3f6832869c0e0ef9_c4 : String := "Art. 6º Sem prejuízo de outras cominações legais, não se aplica à sanção de cassação de"
def salto_art_3f6832869c0e0ef9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2004-05-07;2910", sourceId := 4700, snapshot := "txt/4700.txt", sha256 := "f387547b1bf2e82a1ee7ba535af5958cb112faab566e3a0a0539d9764928ec1e", trechoExato := "", inicio := 2199, fim := 2806, linhaInicio := 44, linhaFim := 59, ponteiroJson := "", trechoPartes := [salto_art_3f6832869c0e0ef9_c0, salto_art_3f6832869c0e0ef9_c1, salto_art_3f6832869c0e0ef9_c2, salto_art_3f6832869c0e0ef9_c3, salto_art_3f6832869c0e0ef9_c4] }
private def salto_art_3f6832869c0e0ef9_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 94, lineCount := 1, prevRefArt := true, prevRefSub := true }
private theorem salto_art_3f6832869c0e0ef9_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_3f6832869c0e0ef9_c0 = some (salto_art_3f6832869c0e0ef9_s0, [(.cabecalho .artigo 400 false, false)]) := by decide +kernel
private def salto_art_3f6832869c0e0ef9_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 190, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_3f6832869c0e0ef9_p1 : BrLaw.Evidencia.escanearParte salto_art_3f6832869c0e0ef9_s0 salto_art_3f6832869c0e0ef9_c1 = some (salto_art_3f6832869c0e0ef9_s1, [(.texto, false)]) := by decide +kernel
private def salto_art_3f6832869c0e0ef9_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 344, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_art_3f6832869c0e0ef9_p2 : BrLaw.Evidencia.escanearParte salto_art_3f6832869c0e0ef9_s1 salto_art_3f6832869c0e0ef9_c2 = some (salto_art_3f6832869c0e0ef9_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_3f6832869c0e0ef9_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 520, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_3f6832869c0e0ef9_p3 : BrLaw.Evidencia.escanearParte salto_art_3f6832869c0e0ef9_s2 salto_art_3f6832869c0e0ef9_c3 = some (salto_art_3f6832869c0e0ef9_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_3f6832869c0e0ef9_f4 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 115, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 122, Char.ofNat 237, Char.ofNat 117, Char.ofNat 106, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 186, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_3f6832869c0e0ef9_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_3f6832869c0e0ef9_f4 :: salto_art_3f6832869c0e0ef9_s3.curFragsRev, charCount := 607, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_art_3f6832869c0e0ef9_p4 : BrLaw.Evidencia.escanearParte salto_art_3f6832869c0e0ef9_s3 salto_art_3f6832869c0e0ef9_c4 = some (salto_art_3f6832869c0e0ef9_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_3f6832869c0e0ef9_s3) (p := salto_art_3f6832869c0e0ef9_c4) (frag := salto_art_3f6832869c0e0ef9_f4) (n := 87) (by decide +kernel) rfl (by decide)
private theorem salto_art_3f6832869c0e0ef9_fim : BrLaw.Evidencia.finalizarScan salto_art_3f6832869c0e0ef9_s4 = some (.cabecalho .artigo 600 false, false) := by decide +kernel
theorem salto_art_3f6832869c0e0ef9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_3f6832869c0e0ef9_evidencia .artigo 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_3f6832869c0e0ef9_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_3f6832869c0e0ef9_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_3f6832869c0e0ef9_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_3f6832869c0e0ef9_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_3f6832869c0e0ef9_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_3f6832869c0e0ef9_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_3f6832869c0e0ef9_fim (by decide +kernel)

-- LO 3502/2008 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_a021ce25cd4094a7_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2008-12-11;3502", sourceId := 4371, snapshot := "txt/4371.txt", sha256 := "f189c6ac814c0feb3a1741e35be966283d1288a766320b7561f0eff98c691f01", trechoExato := "Art. 1° Fica declarada de Utilidade Pública, nos termos da Lei Municipal nO 2.643, de 3 de", inicio := 505, fim := 595, linhaInicio := 12, linhaFim := 12, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2008-12-11;3502", sourceId := 4371, snapshot := "txt/4371.txt", sha256 := "f189c6ac814c0feb3a1741e35be966283d1288a766320b7561f0eff98c691f01", trechoExato := "Art. 3° Será objeto de Lei revogando os efeitos da declaração de Utilidade Pública concedida à", inicio := 1140, fim := 1234, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }]
theorem salto_art_a021ce25cd4094a7 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_a021ce25cd4094a7_evidencias ((BrLaw.saltos [100, 300, 400]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Foz
