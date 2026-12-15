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

-- LO 4609/2018 | verificada_no_kernel | Salto na numeração de incisos em Art. 16: I seguido de IV
private def salto_inc_65df070497403a65_c0 : String := "I - processamento administrativo do requerimento, no qual será conferido prazo para\nmanifestação dos titulares de direitos reais sobre o imóvel e dos confrontantes;\n\n"
private def salto_inc_65df070497403a65_c1 : String := "HI - elaboração do projeto de regularização fundiária;\nIV - plantas de situação e de regularização em 4 (quatro) vias;"
def salto_inc_65df070497403a65_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-04-20;4609", sourceId := 80, snapshot := "txt/80.txt", sha256 := "e730450974667f6623b90547b78b36c5957cac6392b875f865a79bdb824eb6d3", trechoExato := "", inicio := 9577, fim := 9861, linhaInicio := 203, linhaFim := 207, ponteiroJson := "", trechoPartes := [salto_inc_65df070497403a65_c0, salto_inc_65df070497403a65_c1] }
private def salto_inc_65df070497403a65_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 166, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_65df070497403a65_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_65df070497403a65_c0 = some (salto_inc_65df070497403a65_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_65df070497403a65_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 41, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 40, Char.ofNat 32, Char.ofNat 52, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 284, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_65df070497403a65_p1 : BrLaw.Evidencia.escanearParte salto_inc_65df070497403a65_s0 salto_inc_65df070497403a65_c1 = some (salto_inc_65df070497403a65_s1, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_65df070497403a65_fim : BrLaw.Evidencia.finalizarScan salto_inc_65df070497403a65_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_65df070497403a65 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_65df070497403a65_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_65df070497403a65_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_65df070497403a65_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_65df070497403a65_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_65df070497403a65_fim (by decide +kernel)

-- LO 4583/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: I seguido de IV
private def salto_inc_fbe0c4ba0b2803a1_c0 : String := "I - deixar de cumprir a exigência do art. 2º desta Lei;\n\nKI - substituir os fins estatutários ou negar-se a prestar serviços nestes compreendidos ou\n"
private def salto_inc_fbe0c4ba0b2803a1_c1 : String := "quando solicitados pela municipalidade, salvo este último por justo motivo;\n\nWI - alterar sua denominação e, dentro de 30 (trinta) dias contados da averbação no Registro\n"
private def salto_inc_fbe0c4ba0b2803a1_c2 : String := "Público, deixar de enviar a mesma à Câmara Municipal para tornar-se objeto de nova lei;\n\nIV - eleger nova diretoria após esta declaração de utilidade pública e deixar de comprovar a"
def salto_inc_fbe0c4ba0b2803a1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2017-12-22;4583", sourceId := 269, snapshot := "txt/269.txt", sha256 := "a00cb53d27095043a2fa2a3760389950a7fbf3c94078aa2f2948de650c0535fc", trechoExato := "", inicio := 988, fim := 1488, linhaInicio := 30, linhaFim := 38, ponteiroJson := "", trechoPartes := [salto_inc_fbe0c4ba0b2803a1_c0, salto_inc_fbe0c4ba0b2803a1_c1, salto_inc_fbe0c4ba0b2803a1_c2] }
private def salto_inc_fbe0c4ba0b2803a1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 149, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_fbe0c4ba0b2803a1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_fbe0c4ba0b2803a1_c0 = some (salto_inc_fbe0c4ba0b2803a1_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_fbe0c4ba0b2803a1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 319, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_fbe0c4ba0b2803a1_p1 : BrLaw.Evidencia.escanearParte salto_inc_fbe0c4ba0b2803a1_s0 salto_inc_fbe0c4ba0b2803a1_c1 = some (salto_inc_fbe0c4ba0b2803a1_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_fbe0c4ba0b2803a1_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 120, Char.ofNat 105, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 108, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 243, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 500, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_fbe0c4ba0b2803a1_p2 : BrLaw.Evidencia.escanearParte salto_inc_fbe0c4ba0b2803a1_s1 salto_inc_fbe0c4ba0b2803a1_c2 = some (salto_inc_fbe0c4ba0b2803a1_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_fbe0c4ba0b2803a1_fim : BrLaw.Evidencia.finalizarScan salto_inc_fbe0c4ba0b2803a1_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_fbe0c4ba0b2803a1 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_fbe0c4ba0b2803a1_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_fbe0c4ba0b2803a1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_fbe0c4ba0b2803a1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_fbe0c4ba0b2803a1_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_fbe0c4ba0b2803a1_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_fbe0c4ba0b2803a1_fim (by decide +kernel)

end BrLaw.Achados.Foz
