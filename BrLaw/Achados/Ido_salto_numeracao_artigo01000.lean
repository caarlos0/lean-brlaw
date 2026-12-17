import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 1/2025 | verificada_no_kernel | Salto na numeração de artigos: Art. 6 seguido de Art. 8
private def salto_art_54c802d548c82119_c0 : String := "Art. 6º Terão direito ao subsídio de sêmen, os produtores rurais que:\nI - Prestarem contas das Notas Fiscais de Produtor Rural expedidas nos prazos estabelecidos pela Fazenda Estadual;\n"
private def salto_art_54c802d548c82119_c1 : String := "II - Não tiverem débito de qualquer espécie com o Município de Iporã do Oeste e que possuam Bloco de Produtor Rural devidamente registrado no Município.\n"
private def salto_art_54c802d548c82119_c2 : String := "Art. 8º Fica revogado o Decreto nº 289, de 2023."
def salto_art_54c802d548c82119_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-01-07;1", sourceId := 6767839, snapshot := "txt/6767839.txt", sha256 := "0ffeee009b5370524513a13babccb73f35d885ccb4bb426bcbb887d73507684e", trechoExato := "", inicio := 4793, fim := 5179, linhaInicio := 24, linhaFim := 27, ponteiroJson := "", trechoPartes := [salto_art_54c802d548c82119_c0, salto_art_54c802d548c82119_c1, salto_art_54c802d548c82119_c2] }
private def salto_art_54c802d548c82119_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 185, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_54c802d548c82119_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_54c802d548c82119_c0 = some (salto_art_54c802d548c82119_s0, [(.cabecalho .artigo 600 false, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def salto_art_54c802d548c82119_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 338, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_art_54c802d548c82119_p1 : BrLaw.Evidencia.escanearParte salto_art_54c802d548c82119_s0 salto_art_54c802d548c82119_c1 = some (salto_art_54c802d548c82119_s1, [(.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def salto_art_54c802d548c82119_f2 : List Char := [Char.ofNat 46, Char.ofNat 51, Char.ofNat 50, Char.ofNat 48, Char.ofNat 50, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 57, Char.ofNat 56, Char.ofNat 50, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 111, Char.ofNat 118, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 186, Char.ofNat 56, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_54c802d548c82119_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_54c802d548c82119_f2 :: salto_art_54c802d548c82119_s1.curFragsRev, charCount := 386, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_art_54c802d548c82119_p2 : BrLaw.Evidencia.escanearParte salto_art_54c802d548c82119_s1 salto_art_54c802d548c82119_c2 = some (salto_art_54c802d548c82119_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_54c802d548c82119_s1) (p := salto_art_54c802d548c82119_c2) (frag := salto_art_54c802d548c82119_f2) (n := 48) (by decide +kernel) rfl (by decide)
private theorem salto_art_54c802d548c82119_fim : BrLaw.Evidencia.finalizarScan salto_art_54c802d548c82119_s2 = some (.cabecalho .artigo 800 false, false) := by decide +kernel
theorem salto_art_54c802d548c82119 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_54c802d548c82119_evidencia .artigo 600 800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_54c802d548c82119_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_54c802d548c82119_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_54c802d548c82119_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_54c802d548c82119_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_54c802d548c82119_fim (by decide +kernel)

end BrLaw.Achados.Ido
