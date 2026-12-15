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

-- LO 4918/2020 | verificada_no_kernel | Salto na numeração de incisos em Art. 8: I seguido de V
private def salto_inc_664233b0b9894dc8_c0 : String := "I - não forem observadas e respeitadas as normas e princípios que regem a Administração\nPública, tais como o da legalidade, impessoalidade, eficiência, moralidade, publicidade,\n"
private def salto_inc_664233b0b9894dc8_c1 : String := "razoabilidade, supremacia do interesse público sobre o privado, proporcionalidade, ampla defesa,\ncontraditório e segurança jurídica, bem como a postura cívica e profissional;\n\n"
private def salto_inc_664233b0b9894dc8_c2 : String := "IH - o prestador de serviço voluntário apresentar comportamento incompatível com a\natuação;\n\n"
private def salto_inc_664233b0b9894dc8_c3 : String := "HI - não houver a reparação dos danos que o prestador de serviço voluntário vier a causar\nà Administração Pública Municipal ou a terceiros na execução do serviço voluntário;\n\no,\n\n"
private def salto_inc_664233b0b9894dc8_c4 : String := "ESTADO DO PARANÁ\n\n7 Leirê 4.918 —f1.03\nIV -o prestador de serviço voluntário atuar em conflito de interesses;\nV - por interesse público ou conveniência da administração pública;"
def salto_inc_664233b0b9894dc8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-11-03;4918", sourceId := 772, snapshot := "txt/772.txt", sha256 := "e0a13225f8fccab6911d82b12ba0ea8d70281d2fdd718f3ffdd55940e90bf405", trechoExato := "", inicio := 4292, fim := 5094, linhaInicio := 92, linhaFim := 109, ponteiroJson := "", trechoPartes := [salto_inc_664233b0b9894dc8_c0, salto_inc_664233b0b9894dc8_c1, salto_inc_664233b0b9894dc8_c2, salto_inc_664233b0b9894dc8_c3, salto_inc_664233b0b9894dc8_c4] }
private def salto_inc_664233b0b9894dc8_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_664233b0b9894dc8_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_664233b0b9894dc8_c0 = some (salto_inc_664233b0b9894dc8_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_664233b0b9894dc8_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 353, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_664233b0b9894dc8_p1 : BrLaw.Evidencia.escanearParte salto_inc_664233b0b9894dc8_s0 salto_inc_664233b0b9894dc8_c1 = some (salto_inc_664233b0b9894dc8_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_664233b0b9894dc8_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 446, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_664233b0b9894dc8_p2 : BrLaw.Evidencia.escanearParte salto_inc_664233b0b9894dc8_s1 salto_inc_664233b0b9894dc8_c2 = some (salto_inc_664233b0b9894dc8_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_664233b0b9894dc8_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 625, lineCount := 13, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_664233b0b9894dc8_p3 : BrLaw.Evidencia.escanearParte salto_inc_664233b0b9894dc8_s2 salto_inc_664233b0b9894dc8_c3 = some (salto_inc_664233b0b9894dc8_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_664233b0b9894dc8_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 105, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]], charCount := 802, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_664233b0b9894dc8_p4 : BrLaw.Evidencia.escanearParte salto_inc_664233b0b9894dc8_s3 salto_inc_664233b0b9894dc8_c4 = some (salto_inc_664233b0b9894dc8_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_664233b0b9894dc8_fim : BrLaw.Evidencia.finalizarScan salto_inc_664233b0b9894dc8_s4 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_664233b0b9894dc8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_664233b0b9894dc8_evidencia .inciso 100 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664233b0b9894dc8_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664233b0b9894dc8_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664233b0b9894dc8_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664233b0b9894dc8_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_664233b0b9894dc8_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_664233b0b9894dc8_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_664233b0b9894dc8_fim (by decide +kernel)

end BrLaw.Achados.Foz
