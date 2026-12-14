import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3039/2022 | verificada_no_kernel | Artigo duplicado: Art. 8
private def dup_394e62da5692fb3d_c0 : String := "Art. 8º O Poder Executivo, mediante autorização do Poder\nLegislativo, poderá tomar as medidas necessárias para manter os dispêndios\n"
private def dup_394e62da5692fb3d_c1 : String := "compatíveis com o comportamento da receita, nos termos da legislação vigente e a\nrealizar operações de crédito por antecipação da receita até o limite legalmente\npermitido.\n\n"
private def dup_394e62da5692fb3d_c2 : String := "Art. 8º - A — Mediante autorização do Poder Legislativo, poderá"
def dup_394e62da5692fb3d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-12-13;3039", sourceId := 2060, snapshot := "txt/2060.txt", sha256 := "8b16d16d40b08b2b1493f34ce26ed431feb13f2b7d13c231a6fc498947291911", trechoExato := "", inicio := 4344, fim := 4713, linhaInicio := 123, linhaFim := 129, ponteiroJson := "", trechoPartes := [dup_394e62da5692fb3d_c0, dup_394e62da5692fb3d_c1, dup_394e62da5692fb3d_c2] }
private def dup_394e62da5692fb3d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 132, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem dup_394e62da5692fb3d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_394e62da5692fb3d_c0 = some (dup_394e62da5692fb3d_s0, [(.cabecalho .artigo 800 false, false), (.texto, false)]) := by decide +kernel
private def dup_394e62da5692fb3d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem dup_394e62da5692fb3d_p1 : BrLaw.Evidencia.escanearParte dup_394e62da5692fb3d_s0 dup_394e62da5692fb3d_c1 = some (dup_394e62da5692fb3d_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_394e62da5692fb3d_f2 : List Char := [Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 115, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 77, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 186, Char.ofNat 56, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def dup_394e62da5692fb3d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_394e62da5692fb3d_f2 :: dup_394e62da5692fb3d_s1.curFragsRev, charCount := 369, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem dup_394e62da5692fb3d_p2 : BrLaw.Evidencia.escanearParte dup_394e62da5692fb3d_s1 dup_394e62da5692fb3d_c2 = some (dup_394e62da5692fb3d_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_394e62da5692fb3d_s1) (p := dup_394e62da5692fb3d_c2) (frag := dup_394e62da5692fb3d_f2) (n := 63) (by decide +kernel) rfl (by decide)
private theorem dup_394e62da5692fb3d_fim : BrLaw.Evidencia.finalizarScan dup_394e62da5692fb3d_s2 = some (.cabecalho .artigo 800 false, false) := by decide +kernel
theorem dup_394e62da5692fb3d : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_394e62da5692fb3d_evidencia .artigo [800] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_394e62da5692fb3d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_394e62da5692fb3d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_394e62da5692fb3d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_394e62da5692fb3d_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_394e62da5692fb3d_fim (by decide +kernel)

-- LO 3194/2024 | nao_verificada | Artigo duplicado: Art. 1
def dup_b2c9f2632b2f3f93_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2024-03-26;3194", sourceId := 408, snapshot := "txt/408.txt", sha256 := "825a860d10e02d77b4b5a42e6b6e517623dd4f98417b2987e53bd219462857bf", trechoExato := "Art. 1º Ficam ratificadas, em todos os seus termos, as alterações", inicio := 450, fim := 515, linhaInicio := 18, linhaFim := 18, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2024-03-26;3194", sourceId := 408, snapshot := "txt/408.txt", sha256 := "825a860d10e02d77b4b5a42e6b6e517623dd4f98417b2987e53bd219462857bf", trechoExato := "Art. 1 - Aº. São subscritores do presente Protocolo de intenções com reservas, implicando no", inicio := 10346, fim := 10438, linhaInicio := 236, linhaFim := 236, ponteiroJson := "" }]
theorem dup_b2c9f2632b2f3f93 : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_b2c9f2632b2f3f93_evidencias (BrLaw.todosDuplicados [100, 200, 300, 100, 500, 600, 700, 800, 900, 1000, 1500, 1800, 2000, 2100, 2300, 2700, 2900, 3000, 3400, 3500, 3600, 4300, 4700, 4800, 4900, 5000, 5100, 5200, 5500, 5600, 5700, 5800, 6200, 6300, 6900, 7000, 7100, 7200, 7300, 7400, 7500, 7600, 7700, 7800, 8200, 8400, 8500, 8600, 9000, 9100, 9200, 9400, 9500, 9700, 9800, 9900, 10100, 10200, 10400, 10500, 10600, 10700, 10900, 11000, 11100, 11200, 11300, 11400, 11500, 11600, 11700] [100] = true) := by decide +kernel

-- LO 3334/2025 | verificada_no_kernel | Artigo duplicado: Art. 1
private def dup_d82064a82d87b981_c0 : String := "Art. 1º A Lei Municipal 2.211, de 05 de outubro de 2012, que Estabelece\nvalores a que se refere o Art. 100, 8 3º da Constituição Federal, passa a vigorar com as se-\nguintes alterações:\n\n"
private def dup_d82064a82d87b981_c1 : String := "Art. 1º Fica estabelecido como de pequeno valor a que se refere o Art. 100,"
def dup_d82064a82d87b981_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-08-19;3334", sourceId := 89, snapshot := "txt/89.txt", sha256 := "825a968ceb463c0960f64aa904d68a6d1d0cf6f0381b1a5f202775cbc98e91d8", trechoExato := "", inicio := 379, fim := 640, linhaInicio := 15, linhaFim := 19, ponteiroJson := "", trechoPartes := [dup_d82064a82d87b981_c0, dup_d82064a82d87b981_c1] }
private def dup_d82064a82d87b981_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 186, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem dup_d82064a82d87b981_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial dup_d82064a82d87b981_c0 = some (dup_d82064a82d87b981_s0, [(.cabecalho .artigo 100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def dup_d82064a82d87b981_f1 : List Char := [Char.ofNat 44, Char.ofNat 48, Char.ofNat 48, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 186, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def dup_d82064a82d87b981_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := dup_d82064a82d87b981_f1 :: dup_d82064a82d87b981_s0.curFragsRev, charCount := 261, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem dup_d82064a82d87b981_p1 : BrLaw.Evidencia.escanearParte dup_d82064a82d87b981_s0 dup_d82064a82d87b981_c1 = some (dup_d82064a82d87b981_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := dup_d82064a82d87b981_s0) (p := dup_d82064a82d87b981_c1) (frag := dup_d82064a82d87b981_f1) (n := 75) (by decide +kernel) rfl (by decide)
private theorem dup_d82064a82d87b981_fim : BrLaw.Evidencia.finalizarScan dup_d82064a82d87b981_s1 = some (.cabecalho .artigo 100 false, false) := by decide +kernel
theorem dup_d82064a82d87b981 : BrLaw.Evidencia.DuplicadoExtraidoConfere dup_d82064a82d87b981_evidencia .artigo [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_d82064a82d87b981_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty dup_d82064a82d87b981_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty dup_d82064a82d87b981_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 dup_d82064a82d87b981_fim (by decide +kernel)

end BrLaw.Achados.Sth
