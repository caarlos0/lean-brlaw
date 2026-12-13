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

-- LO 891/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 20: I seguido de IV
private def salto_inc_63795a47ed9e30c8_c0 : String := "I - construção: a edificação de calçada ou passeio onde antes não havia, ou em\ndecorrência de demolição dos anteriormente existentes;\n\n"
private def salto_inc_63795a47ed9e30c8_c1 : String := "      11 - reforma: a realização de reparos e consertos em calçada ou passeio existente,\ncomo a substituição ou reposição de lajotas;\n\n\n"
private def salto_inc_63795a47ed9e30c8_c2 : String := "      111 - adequação: a realização de modificações em calçada ou passeio existente a fim\nde promover sua adequação às normas vigentes;\n\n"
private def salto_inc_63795a47ed9e30c8_c3 : String := "       IV - calçada: parte da via, normalmente segregada e em nivel diferente, não"
def salto_inc_63795a47ed9e30c8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-08-13;891", sourceId := 65702722436, snapshot := "txt/65702722436.txt", sha256 := "bc60cf103fac4a1e61a37de8ee93008753685ee7ac67e3de3fe756f61f23c0f3", trechoExato := "", inicio := 1635, fim := 2125, linhaInicio := 43, linhaFim := 53, ponteiroJson := "", trechoPartes := [salto_inc_63795a47ed9e30c8_c0, salto_inc_63795a47ed9e30c8_c1, salto_inc_63795a47ed9e30c8_c2, salto_inc_63795a47ed9e30c8_c3] }
private def salto_inc_63795a47ed9e30c8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 135, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_63795a47ed9e30c8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_63795a47ed9e30c8_c0 = some (salto_inc_63795a47ed9e30c8_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_63795a47ed9e30c8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 271, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_63795a47ed9e30c8_p1 : BrLaw.Evidencia.escanearParte salto_inc_63795a47ed9e30c8_s0 salto_inc_63795a47ed9e30c8_c1 = some (salto_inc_63795a47ed9e30c8_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_63795a47ed9e30c8_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 408, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_63795a47ed9e30c8_p2 : BrLaw.Evidencia.escanearParte salto_inc_63795a47ed9e30c8_s1 salto_inc_63795a47ed9e30c8_c2 = some (salto_inc_63795a47ed9e30c8_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_63795a47ed9e30c8_f3 : List Char := [Char.ofNat 111, Char.ofNat 227, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 105, Char.ofNat 110, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 114, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 108, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 58, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 231, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_63795a47ed9e30c8_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_63795a47ed9e30c8_f3 :: salto_inc_63795a47ed9e30c8_s2.curFragsRev, charCount := 490, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_63795a47ed9e30c8_p3 : BrLaw.Evidencia.escanearParte salto_inc_63795a47ed9e30c8_s2 salto_inc_63795a47ed9e30c8_c3 = some (salto_inc_63795a47ed9e30c8_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_63795a47ed9e30c8_s2) (p := salto_inc_63795a47ed9e30c8_c3) (frag := salto_inc_63795a47ed9e30c8_f3) (n := 82) (by decide +kernel) rfl (by decide)
private theorem salto_inc_63795a47ed9e30c8_fim : BrLaw.Evidencia.finalizarScan salto_inc_63795a47ed9e30c8_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_63795a47ed9e30c8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_63795a47ed9e30c8_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_63795a47ed9e30c8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_63795a47ed9e30c8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_63795a47ed9e30c8_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_63795a47ed9e30c8_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_63795a47ed9e30c8_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_63795a47ed9e30c8_fim (by decide +kernel)

-- LO 363/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 21: I seguido de V
private def salto_inc_8327ec12494e63e2_c0 : String := "I - de atendimento direto e gratuito ao pl1blico e voltadas para o ensino\nespecial;\nn     -   cadastradas        junro     ao    Ministerio      do     Meio    Ambiente.         para\n"
private def salto_inc_8327ec12494e63e2_c1 : String := "recebimento de recursos oriundos de programas ambientais. doados\npor       organismos          intemacionais          ou      agencias         govemamentais\nestrangeiras;\n"
private def salto_inc_8327ec12494e63e2_c2 : String := "m - voltadas para as ac;:ōes de sal1de e de atendimento direto e gratuito\nao pu.blico. prestadas por entidades sem fins lucrativos. e que estejam\n"
private def salto_inc_8327ec12494e63e2_c3 : String := "registradas no Conselho Nacional de Assistencia Social - CNAS;\nN - cons6rcios intermunicipais de sal1de. constituidos exchJ.sivamente\npor enres pu.blicos. legalmente instituidos; ou\n"
private def salto_inc_8327ec12494e63e2_c4 : String := "V - qualificadas como Organizar;xl.O da Sociedade Civil de Interesse"
def salto_inc_8327ec12494e63e2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2003-07-02;363", sourceId := 1033784231419, snapshot := "txt/1033784231419.txt", sha256 := "1932eb397d5a0b25506c6763fff1176607d5f5c8321267e27b0fdd9f9742f38c", trechoExato := "", inicio := 16337, fim := 17087, linhaInicio := 405, linhaFim := 416, ponteiroJson := "", trechoPartes := [salto_inc_8327ec12494e63e2_c0, salto_inc_8327ec12494e63e2_c1, salto_inc_8327ec12494e63e2_c2, salto_inc_8327ec12494e63e2_c3, salto_inc_8327ec12494e63e2_c4] }
private def salto_inc_8327ec12494e63e2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8327ec12494e63e2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_8327ec12494e63e2_c0 = some (salto_inc_8327ec12494e63e2_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8327ec12494e63e2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 354, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8327ec12494e63e2_p1 : BrLaw.Evidencia.escanearParte salto_inc_8327ec12494e63e2_s0 salto_inc_8327ec12494e63e2_c1 = some (salto_inc_8327ec12494e63e2_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8327ec12494e63e2_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 500, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8327ec12494e63e2_p2 : BrLaw.Evidencia.escanearParte salto_inc_8327ec12494e63e2_s1 salto_inc_8327ec12494e63e2_c2 = some (salto_inc_8327ec12494e63e2_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8327ec12494e63e2_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 682, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8327ec12494e63e2_p3 : BrLaw.Evidencia.escanearParte salto_inc_8327ec12494e63e2_s2 salto_inc_8327ec12494e63e2_c3 = some (salto_inc_8327ec12494e63e2_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8327ec12494e63e2_f4 : List Char := [Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 101, Char.ofNat 105, Char.ofNat 99, Char.ofNat 111, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 79, Char.ofNat 46, Char.ofNat 108, Char.ofNat 120, Char.ofNat 59, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 103, Char.ofNat 114, Char.ofNat 79, Char.ofNat 32, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]
private def salto_inc_8327ec12494e63e2_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_8327ec12494e63e2_f4 :: salto_inc_8327ec12494e63e2_s3.curFragsRev, charCount := 750, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8327ec12494e63e2_p4 : BrLaw.Evidencia.escanearParte salto_inc_8327ec12494e63e2_s3 salto_inc_8327ec12494e63e2_c4 = some (salto_inc_8327ec12494e63e2_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_8327ec12494e63e2_s3) (p := salto_inc_8327ec12494e63e2_c4) (frag := salto_inc_8327ec12494e63e2_f4) (n := 68) (by decide +kernel) rfl (by decide)
private theorem salto_inc_8327ec12494e63e2_fim : BrLaw.Evidencia.finalizarScan salto_inc_8327ec12494e63e2_s4 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_8327ec12494e63e2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8327ec12494e63e2_evidencia .inciso 100 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8327ec12494e63e2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8327ec12494e63e2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8327ec12494e63e2_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8327ec12494e63e2_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8327ec12494e63e2_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_8327ec12494e63e2_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_8327ec12494e63e2_fim (by decide +kernel)

-- LO 1782/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: I seguido de III
def salto_inc_8db67d928bcd70d4_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-12-01;1782", sourceId := 92532517156, snapshot := "txt/92532517156.txt", sha256 := "f5b9dfa5defb00f6789ad94b6002d4fb153a133555b57b633f9fe0a44e3badfd", trechoExato := "I - 2 (duas) camisetas de mangas curtas;\n\n      11-1 (um) agasalho, composto de uma calça e uma jaqueta;\n\n      III - 2 (duas) bermudas ou 1 (uma) bermuda e 1(um) shorts saia.", inicio := 1287, fim := 1462, linhaInicio := 24, linhaFim := 28, ponteiroJson := "" }
theorem salto_inc_8db67d928bcd70d4 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8db67d928bcd70d4_evidencia .inciso 100 300 := by decide +kernel

end BrLaw.Achados.Mer
