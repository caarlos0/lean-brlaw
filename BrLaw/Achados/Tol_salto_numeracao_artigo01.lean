import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LC 8/2001 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_18861c14fd86aeb0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2001-09-28;8", sourceId := 2193, snapshot := "txt/2193.txt", sha256 := "0cfcca2dd770e4cffa3812521f1e218843466a74f7c1aac1a6440561c7f20460", trechoExato := "Art. 1° - Esta Lei Complementar altera dispositivo da legislate que", inicio := 714, fim := 781, linhaInicio := 17, linhaFim := 17, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2001-09-28;8", sourceId := 2193, snapshot := "txt/2193.txt", sha256 := "0cfcca2dd770e4cffa3812521f1e218843466a74f7c1aac1a6440561c7f20460", trechoExato := "Art. 3° - Esta Lei Complementar entra em vigor na data de sua", inicio := 1507, fim := 1568, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }]
theorem salto_art_18861c14fd86aeb0 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_18861c14fd86aeb0_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

-- LO 79/2017 | verificada_no_kernel | Salto na numeração de artigos: Art. 3 seguido de Art. 5
private def salto_art_8d056cdce5df0427_c0 : String := "Art. 3º — Para os fins desta Lei, consideram-se manifestações, atividades e\napresentações culturais de artistas quaisquer atividades de cunho artístico cujas\n"
private def salto_art_8d056cdce5df0427_c1 : String := "realizações sejam compatíveis com o uso compartilhado dos logradouros públicos, como o\nteatro, a dança individual ou em grupo, a capoeira, a mímica, o malabarismo ou outra\n"
private def salto_art_8d056cdce5df0427_c2 : String := "atividade circense, a música, o folclore, a literatura, a poesia, as artes plásticas e outras\ncongêneres.\n\nArt. 5º — Durante as atividades ou eventos dos artistas, é permitida a"
def salto_art_8d056cdce5df0427_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-09-12;79", sourceId := 1118, snapshot := "txt/1118.txt", sha256 := "46ca70ca9c6c8d0ead110342ed8bf0495414fe51bb8adc0759232150cbef191f", trechoExato := "", inicio := 1168, fim := 1675, linhaInicio := 31, linhaFim := 38, ponteiroJson := "", trechoPartes := [salto_art_8d056cdce5df0427_c0, salto_art_8d056cdce5df0427_c1, salto_art_8d056cdce5df0427_c2] }
private def salto_art_8d056cdce5df0427_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 158, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8d056cdce5df0427_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_8d056cdce5df0427_c0 = some (salto_art_8d056cdce5df0427_s0, [(.cabecalho .artigo 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_8d056cdce5df0427_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 330, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8d056cdce5df0427_p1 : BrLaw.Evidencia.escanearParte salto_art_8d056cdce5df0427_s0 salto_art_8d056cdce5df0427_c1 = some (salto_art_8d056cdce5df0427_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_8d056cdce5df0427_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 233, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 68, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 186, Char.ofNat 53, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]], charCount := 507, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_art_8d056cdce5df0427_p2 : BrLaw.Evidencia.escanearParte salto_art_8d056cdce5df0427_s1 salto_art_8d056cdce5df0427_c2 = some (salto_art_8d056cdce5df0427_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_art_8d056cdce5df0427_fim : BrLaw.Evidencia.finalizarScan salto_art_8d056cdce5df0427_s2 = some (.cabecalho .artigo 500 false, false) := by decide +kernel
theorem salto_art_8d056cdce5df0427 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_8d056cdce5df0427_evidencia .artigo 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8d056cdce5df0427_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8d056cdce5df0427_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_8d056cdce5df0427_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_8d056cdce5df0427_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_8d056cdce5df0427_fim (by decide +kernel)

end BrLaw.Achados.Tol
