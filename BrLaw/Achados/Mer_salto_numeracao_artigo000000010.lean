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

-- LO 1584/2019 | verificada_no_kernel | Salto na numeração de artigos: Art. 9 seguido de Art. 11
private def salto_art_d4eb10114688d7cb_c0 : String := "Art. 9º Os procedimentos referentes à Demarcação Urbanística deverão\nseguir o estabelecido nos Artigos 19 a 22, seus parágrafos e incisos da Lei Federal\n"
private def salto_art_d4eb10114688d7cb_c1 : String := "nº 13.465, de 11 de julho de 2017 e eventuais alterações.\n\nSeção Il\nDa Legitimação Fundiária\n\nia Art. 10. Os procedimentos referentes a Legitimação Fundiária deverão seguir\n"
private def salto_art_d4eb10114688d7cb_c2 : String := "o estabelecido nos Artigos 23 e 24, seus parágrafos e incisos da Lei Federal nº\n13.465, de 11 de julho de 2017 e suas eventuais alterações.\n\nSeção III\nDa Legitimação de Posse\n\n"
private def salto_art_d4eb10114688d7cb_c3 : String := "Art. 11. Os procedimentos referentes a Legitimação de Posse deverão seguir"
def salto_art_d4eb10114688d7cb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2019-10-02;1584", sourceId := 246974400019, snapshot := "txt/246974400019.txt", sha256 := "9901235dcec151849e5a2f27e5dc3a0943d6362bcaa764cc58ba97bd2fb8db39", trechoExato := "", inicio := 9897, fim := 10473, linhaInicio := 235, linhaFim := 249, ponteiroJson := "", trechoPartes := [salto_art_d4eb10114688d7cb_c0, salto_art_d4eb10114688d7cb_c1, salto_art_d4eb10114688d7cb_c2, salto_art_d4eb10114688d7cb_c3] }
private def salto_art_d4eb10114688d7cb_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 153, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d4eb10114688d7cb_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_d4eb10114688d7cb_c0 = some (salto_art_d4eb10114688d7cb_s0, [(.cabecalho .artigo 900 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_d4eb10114688d7cb_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 326, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d4eb10114688d7cb_p1 : BrLaw.Evidencia.escanearParte salto_art_d4eb10114688d7cb_s0 salto_art_d4eb10114688d7cb_c1 = some (salto_art_d4eb10114688d7cb_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d4eb10114688d7cb_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 502, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d4eb10114688d7cb_p2 : BrLaw.Evidencia.escanearParte salto_art_d4eb10114688d7cb_s1 salto_art_d4eb10114688d7cb_c2 = some (salto_art_d4eb10114688d7cb_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_d4eb10114688d7cb_f3 : List Char := [Char.ofNat 114, Char.ofNat 105, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 99, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 79, Char.ofNat 32, Char.ofNat 46, Char.ofNat 49, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_d4eb10114688d7cb_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_d4eb10114688d7cb_f3 :: salto_art_d4eb10114688d7cb_s2.curFragsRev, charCount := 576, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_d4eb10114688d7cb_p3 : BrLaw.Evidencia.escanearParte salto_art_d4eb10114688d7cb_s2 salto_art_d4eb10114688d7cb_c3 = some (salto_art_d4eb10114688d7cb_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_d4eb10114688d7cb_s2) (p := salto_art_d4eb10114688d7cb_c3) (frag := salto_art_d4eb10114688d7cb_f3) (n := 74) (by decide +kernel) rfl (by decide)
private theorem salto_art_d4eb10114688d7cb_fim : BrLaw.Evidencia.finalizarScan salto_art_d4eb10114688d7cb_s3 = some (.cabecalho .artigo 1100 false, false) := by decide +kernel
theorem salto_art_d4eb10114688d7cb : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_d4eb10114688d7cb_evidencia .artigo 900 1100 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d4eb10114688d7cb_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d4eb10114688d7cb_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d4eb10114688d7cb_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_d4eb10114688d7cb_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_d4eb10114688d7cb_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_d4eb10114688d7cb_fim (by decide +kernel)

end BrLaw.Achados.Mer
