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

-- LO 4547/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_0e697263fcbb7b0f_c0 : String := "I - nome do inscrito ou do responsável, em caso de menor de idade:\nIE - bairro de domicílio;\n\nHIT - natureza dos serviços ou beneficios recebidos ou aguardados;\n\n"
private def salto_inc_0e697263fcbb7b0f_c1 : String := "Lefeitarer de Municfpio de Hop do Iguaça\n\nESTADO DO PARANÁ\n\n«(Lei nº 4.547 — fl. 02\n\nIV - data da inclusão do inscrito no programa, ação ou serviço respectivo;"
def salto_inc_0e697263fcbb7b0f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-10-03;4547", sourceId := 297, snapshot := "txt/297.txt", sha256 := "70da634fe4de5b6ed71053a2f2860add51a29cb35512ec53cd0bcaaf9267f25d", trechoExato := "", inicio := 1834, fim := 2155, linhaInicio := 47, linhaFim := 58, ponteiroJson := "", trechoPartes := [salto_inc_0e697263fcbb7b0f_c0, salto_inc_0e697263fcbb7b0f_c1] }
private def salto_inc_0e697263fcbb7b0f_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 162, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_0e697263fcbb7b0f_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_0e697263fcbb7b0f_c0 = some (salto_inc_0e697263fcbb7b0f_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_0e697263fcbb7b0f_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 111, Char.ofNat 231, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 117, Char.ofNat 108, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 321, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_0e697263fcbb7b0f_p1 : BrLaw.Evidencia.escanearParte salto_inc_0e697263fcbb7b0f_s0 salto_inc_0e697263fcbb7b0f_c1 = some (salto_inc_0e697263fcbb7b0f_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_0e697263fcbb7b0f_fim : BrLaw.Evidencia.finalizarScan salto_inc_0e697263fcbb7b0f_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_0e697263fcbb7b0f : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_0e697263fcbb7b0f_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_0e697263fcbb7b0f_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_0e697263fcbb7b0f_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_0e697263fcbb7b0f_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_0e697263fcbb7b0f_fim (by decide +kernel)

-- LO 2853/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de III
def salto_inc_4bc198bbb73424e6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-12-09;2853", sourceId := 4993, snapshot := "txt/4993.txt", sha256 := "7b95c6cf74fc401f7dcb55544197346f284d7666f8f54c234a60dfbaa62ee6e8", trechoExato := "I— hotéis;\n\nNI — estabelecimentos comerciais;\nIII — condomínios residenciais;", inicio := 566, fim := 643, linhaInicio := 22, linhaFim := 25, ponteiroJson := "" }
theorem salto_inc_4bc198bbb73424e6 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_4bc198bbb73424e6_evidencia .inciso 100 300 := by decide +kernel

-- RES 37/2007 | verificada_no_kernel | Salto na numeração de incisos em Art. 9: II seguido de IV
def salto_inc_a456d4e5dd8cc15b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2007-07-11;37", sourceId := 2477, snapshot := "txt/2477.txt", sha256 := "ee92f05b6e84651b3ef015666f84ac03bb24ffe7005ebc22479e173c06059aba", trechoExato := "II - pontualidade;\n\nHI - assiduidade;\n\nIV - responsabilidade;", inicio := 4584, fim := 4645, linhaInicio := 128, linhaFim := 132, ponteiroJson := "" }
theorem salto_inc_a456d4e5dd8cc15b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_a456d4e5dd8cc15b_evidencia .inciso 200 400 := by decide +kernel

-- LO 4959/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
private def salto_inc_f9b9b611cca3e08b_c0 : String := "II - pagamento com redução de até 40% (quarenta por cento) do valor do precatório,\nobservados os critérios definidos nesta Lei;\n\n"
private def salto_inc_f9b9b611cca3e08b_c1 : String := "HI - possibilidade de pagamento parcelado, em prazo não superior a 24 (vinte e quatro)\nmeses, para precatórios cujo montante obtido após a redução prevista no inciso II deste artigo,\n"
private def salto_inc_f9b9b611cca3e08b_c2 : String := "observada as hipóteses dispostas no art. 5º, incisos I a III desta Lei, limitado à 1/3 (um terço) dos\n"
private def salto_inc_f9b9b611cca3e08b_c3 : String := "recursos repassados mensalmente ao Poder Judiciário, previstos nos arts. 101 e 102 do Ato das\nDisposições Constitucionais Transitórias - ADCT , da Constituição Federal:\n\n"
private def salto_inc_f9b9b611cca3e08b_c4 : String := "IV - os descontos legais sobre o valor conciliado; e"
def salto_inc_f9b9b611cca3e08b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-12-21;4959", sourceId := 792, snapshot := "txt/792.txt", sha256 := "dc33edb065967d23b5e0de1ebd56543197ff894c8f5f8fd45ff4c9a1ce1c84fb", trechoExato := "", inicio := 1911, fim := 2547, linhaInicio := 42, linhaFim := 51, ponteiroJson := "", trechoPartes := [salto_inc_f9b9b611cca3e08b_c0, salto_inc_f9b9b611cca3e08b_c1, salto_inc_f9b9b611cca3e08b_c2, salto_inc_f9b9b611cca3e08b_c3, salto_inc_f9b9b611cca3e08b_c4] }
private def salto_inc_f9b9b611cca3e08b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 129, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_f9b9b611cca3e08b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_f9b9b611cca3e08b_c0 = some (salto_inc_f9b9b611cca3e08b_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_f9b9b611cca3e08b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 312, lineCount := 5, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_f9b9b611cca3e08b_p1 : BrLaw.Evidencia.escanearParte salto_inc_f9b9b611cca3e08b_s0 salto_inc_f9b9b611cca3e08b_c1 = some (salto_inc_f9b9b611cca3e08b_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_f9b9b611cca3e08b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 414, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_f9b9b611cca3e08b_p2 : BrLaw.Evidencia.escanearParte salto_inc_f9b9b611cca3e08b_s1 salto_inc_f9b9b611cca3e08b_c2 = some (salto_inc_f9b9b611cca3e08b_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_f9b9b611cca3e08b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 584, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_f9b9b611cca3e08b_p3 : BrLaw.Evidencia.escanearParte salto_inc_f9b9b611cca3e08b_s2 salto_inc_f9b9b611cca3e08b_c3 = some (salto_inc_f9b9b611cca3e08b_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_f9b9b611cca3e08b_f4 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 59, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 108, Char.ofNat 97, Char.ofNat 118, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 98, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_f9b9b611cca3e08b_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_f9b9b611cca3e08b_f4 :: salto_inc_f9b9b611cca3e08b_s3.curFragsRev, charCount := 636, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_f9b9b611cca3e08b_p4 : BrLaw.Evidencia.escanearParte salto_inc_f9b9b611cca3e08b_s3 salto_inc_f9b9b611cca3e08b_c4 = some (salto_inc_f9b9b611cca3e08b_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_f9b9b611cca3e08b_s3) (p := salto_inc_f9b9b611cca3e08b_c4) (frag := salto_inc_f9b9b611cca3e08b_f4) (n := 52) (by decide +kernel) rfl (by decide)
private theorem salto_inc_f9b9b611cca3e08b_fim : BrLaw.Evidencia.finalizarScan salto_inc_f9b9b611cca3e08b_s4 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_f9b9b611cca3e08b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_f9b9b611cca3e08b_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f9b9b611cca3e08b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f9b9b611cca3e08b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f9b9b611cca3e08b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f9b9b611cca3e08b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_f9b9b611cca3e08b_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_f9b9b611cca3e08b_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_f9b9b611cca3e08b_fim (by decide +kernel)

end BrLaw.Achados.Foz
