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

-- LO 2025/2017 | nao_verificada | Salto na numeração de artigos: Art. 88 seguido de Art. 90
def salto_art_c9f2c02a21d6a1b5_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "txt/275.txt", sha256 := "0c396936ca6f4583412016d4258d5dfc58b52bd40368291ccec3aa3e3bc24408", trechoExato := "Art. 88 Às faltas do terceiro grupo comina-se a pena de suspensão ", inicio := 60780, fim := 60846, linhaInicio := 1109, linhaFim := 1109, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2025", sourceId := 275, snapshot := "txt/275.txt", sha256 := "0c396936ca6f4583412016d4258d5dfc58b52bd40368291ccec3aa3e3bc24408", trechoExato := "Art. 90 Às faltas do quinto grupo comina-se pena de suspensão de ", inicio := 61931, fim := 61996, linhaInicio := 1127, linhaFim := 1127, ponteiroJson := "" }]
theorem salto_art_c9f2c02a21d6a1b5 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_c9f2c02a21d6a1b5_evidencias ((BrLaw.saltos [100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500, 2600, 2700, 2800, 2900, 3000, 3100, 3200, 3300, 3400, 3500, 3600, 3700, 3800, 3900, 4000, 4100, 4200, 4300, 4400, 4500, 4600, 4700, 4800, 4900, 5000, 5100, 5200, 5300, 5400, 5500, 5600, 5700, 5800, 5900, 6000, 6100, 6200, 6300, 6400, 6500, 6600, 6700, 6800, 6900, 7000, 7100, 7200, 7300, 7400, 7500, 7600, 7700, 7800, 7900, 8000, 8100, 8200, 8300, 8400, 8500, 8600, 8700, 8800, 9000, 9100, 9200, 9300, 9400, 9500, 9600, 9700, 9800, 9900, 10000, 10100, 10200, 10300, 10400, 10500, 10600, 10700, 10800, 10900, 11000, 11100, 11200, 11300, 11400, 11500, 11600, 11700, 11800, 11900, 12000, 12100, 12200, 12300, 12400, 12500, 12600, 12700, 12800, 12900, 13000, 13100, 13200, 13300, 13400, 13500, 13600, 13700, 13800, 13900, 14000, 14100, 14200]).contains (8800, 9000) = true) := by decide +kernel

-- LO 2026/2017 | verificada_no_kernel | Salto na numeração de artigos: Art. 7 seguido de Art. 9
private def salto_art_da0817a6dfcdd17f_c0 : String := "Art. 7º Anualmente, a partir do exercício financeiro subseqüente ao da \ncontratação das operações de crédito, o orçamento do Município consignará dotações próprias para a \n"
private def salto_art_da0817a6dfcdd17f_c1 : String := "amortização do principal e dos acessórios das dívidas contratadas. \n \nAr. 8º Revoga-se integralmente a Lei Municipal nº 1.978/2015. \n \n"
private def salto_art_da0817a6dfcdd17f_c2 : String := "Art. 9º Esta Lei entra em vigor na data de sua publicação. "
def salto_art_da0817a6dfcdd17f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-10-11;2026", sourceId := 276, snapshot := "txt/276.txt", sha256 := "c8e6493bf611772f1d4ea2afeb83aca024ac394b77915733458d030dbd7cd0c0", trechoExato := "", inicio := 2583, fim := 2949, linhaInicio := 45, linhaFim := 51, ponteiroJson := "", trechoPartes := [salto_art_da0817a6dfcdd17f_c0, salto_art_da0817a6dfcdd17f_c1, salto_art_da0817a6dfcdd17f_c2] }
private def salto_art_da0817a6dfcdd17f_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 172, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_da0817a6dfcdd17f_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_da0817a6dfcdd17f_c0 = some (salto_art_da0817a6dfcdd17f_s0, [(.cabecalho .artigo 700 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_da0817a6dfcdd17f_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 307, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_da0817a6dfcdd17f_p1 : BrLaw.Evidencia.escanearParte salto_art_da0817a6dfcdd17f_s0 salto_art_da0817a6dfcdd17f_c1 = some (salto_art_da0817a6dfcdd17f_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_da0817a6dfcdd17f_f2 : List Char := [Char.ofNat 32, Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 186, Char.ofNat 57, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_da0817a6dfcdd17f_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_da0817a6dfcdd17f_f2 :: salto_art_da0817a6dfcdd17f_s1.curFragsRev, charCount := 366, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_da0817a6dfcdd17f_p2 : BrLaw.Evidencia.escanearParte salto_art_da0817a6dfcdd17f_s1 salto_art_da0817a6dfcdd17f_c2 = some (salto_art_da0817a6dfcdd17f_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_da0817a6dfcdd17f_s1) (p := salto_art_da0817a6dfcdd17f_c2) (frag := salto_art_da0817a6dfcdd17f_f2) (n := 59) (by decide +kernel) rfl (by decide)
private theorem salto_art_da0817a6dfcdd17f_fim : BrLaw.Evidencia.finalizarScan salto_art_da0817a6dfcdd17f_s2 = some (.cabecalho .artigo 900 false, false) := by decide +kernel
theorem salto_art_da0817a6dfcdd17f : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_da0817a6dfcdd17f_evidencia .artigo 700 900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_da0817a6dfcdd17f_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_da0817a6dfcdd17f_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_da0817a6dfcdd17f_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_da0817a6dfcdd17f_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_da0817a6dfcdd17f_fim (by decide +kernel)

end BrLaw.Achados.Gua
