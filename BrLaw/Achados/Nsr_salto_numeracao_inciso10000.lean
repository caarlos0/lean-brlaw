import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1655/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 13: XII seguido de XIV
private def salto_inc_326ee1a1f4872558_c0 : String := "XII - promover a verificação dos dados relativos à situação familiar e\ncontrole do salário-família, dos adicionais por tempo de serviço e outras vantagens dos\n"
private def salto_inc_326ee1a1f4872558_c1 : String := "servidores previstas na legislação em vigor;\n\n\n\n       Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_326ee1a1f4872558_c2 : String := "     www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n\x0c               XIII - coordenar a inspeção médica para admissão, concessão de\n"
private def salto_inc_326ee1a1f4872558_c3 : String := "licenças, aposentadorias e outros fins legais dos servidores da Administração\nMunicipal;\n               XIV - encaminhar aos órgãos da Administração Municipal, todas as"
def salto_inc_326ee1a1f4872558_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-07-15;1655", sourceId := 1047519151, snapshot := "txt/1047519151.txt", sha256 := "4b48b0b21274ed363dfa6283cd94e847841056dd3a4e96505e942c9ec5d4f9b8", trechoExato := "", inicio := 29680, fim := 30331, linhaInicio := 495, linhaFim := 506, ponteiroJson := "", trechoPartes := [salto_inc_326ee1a1f4872558_c0, salto_inc_326ee1a1f4872558_c1, salto_inc_326ee1a1f4872558_c2, salto_inc_326ee1a1f4872558_c3] }
private def salto_inc_326ee1a1f4872558_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_326ee1a1f4872558_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_326ee1a1f4872558_c0 = some (salto_inc_326ee1a1f4872558_s0, [(.cabecalho .inciso 1200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_326ee1a1f4872558_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 304, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_326ee1a1f4872558_p1 : BrLaw.Evidencia.escanearParte salto_inc_326ee1a1f4872558_s0 salto_inc_326ee1a1f4872558_c1 = some (salto_inc_326ee1a1f4872558_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_326ee1a1f4872558_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 483, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_326ee1a1f4872558_p2 : BrLaw.Evidencia.escanearParte salto_inc_326ee1a1f4872558_s1 salto_inc_326ee1a1f4872558_c2 = some (salto_inc_326ee1a1f4872558_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_326ee1a1f4872558_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 111, Char.ofNat 116, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 65, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 227, Char.ofNat 103, Char.ofNat 114, Char.ofNat 243, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 97, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 651, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_326ee1a1f4872558_p3 : BrLaw.Evidencia.escanearParte salto_inc_326ee1a1f4872558_s2 salto_inc_326ee1a1f4872558_c3 = some (salto_inc_326ee1a1f4872558_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_326ee1a1f4872558_fim : BrLaw.Evidencia.finalizarScan salto_inc_326ee1a1f4872558_s3 = some (.cabecalho .inciso 1400 false, false) := by decide +kernel
theorem salto_inc_326ee1a1f4872558 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_326ee1a1f4872558_evidencia .inciso 1200 1400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_326ee1a1f4872558_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_326ee1a1f4872558_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_326ee1a1f4872558_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_326ee1a1f4872558_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_326ee1a1f4872558_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_326ee1a1f4872558_fim (by decide +kernel)

-- LO 2208/2024 | verificada_no_kernel | Salto na numeração de incisos em Art. 18: VII seguido de IX
private def salto_inc_94f26fc72bd24741_c0 : String := "VII - Cumprir e fazer cumprir, no âmbito municipal, a Política de Habitação, bem\ncomo toda a legislação pertinente;\n\n\n"
private def salto_inc_94f26fc72bd24741_c1 : String := "           Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_94f26fc72bd24741_c2 : String := "         www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n"
private def salto_inc_94f26fc72bd24741_c3 : String := "\x0c              VIII - Convocar, pela maioria simples de seus membros, justificando por escrito\nao Presidente do Conselho Gestor, reunião extraordinária;\n\n"
private def salto_inc_94f26fc72bd24741_c4 : String := "              IX - Promover e articular, quando necessário, reuniões com os demais"
def salto_inc_94f26fc72bd24741_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2024-02-27;2208", sourceId := 793946075, snapshot := "txt/793946075.txt", sha256 := "ba588540f4ad1b62d7dc2005b9907b4ac1faeb3b4fc985c90600c8d18afc0b93", trechoExato := "", inicio := 18434, fim := 18990, linhaInicio := 394, linhaFim := 403, ponteiroJson := "", trechoPartes := [salto_inc_94f26fc72bd24741_c0, salto_inc_94f26fc72bd24741_c1, salto_inc_94f26fc72bd24741_c2, salto_inc_94f26fc72bd24741_c3, salto_inc_94f26fc72bd24741_c4] }
private def salto_inc_94f26fc72bd24741_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 118, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_94f26fc72bd24741_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_94f26fc72bd24741_c0 = some (salto_inc_94f26fc72bd24741_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_94f26fc72bd24741_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 218, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_94f26fc72bd24741_p1 : BrLaw.Evidencia.escanearParte salto_inc_94f26fc72bd24741_s0 salto_inc_94f26fc72bd24741_c1 = some (salto_inc_94f26fc72bd24741_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_94f26fc72bd24741_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 320, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_94f26fc72bd24741_p2 : BrLaw.Evidencia.escanearParte salto_inc_94f26fc72bd24741_s1 salto_inc_94f26fc72bd24741_c2 = some (salto_inc_94f26fc72bd24741_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_94f26fc72bd24741_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 474, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_94f26fc72bd24741_p3 : BrLaw.Evidencia.escanearParte salto_inc_94f26fc72bd24741_s2 salto_inc_94f26fc72bd24741_c3 = some (salto_inc_94f26fc72bd24741_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_94f26fc72bd24741_f4 : List Char := [Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 44, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_94f26fc72bd24741_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_94f26fc72bd24741_f4 :: salto_inc_94f26fc72bd24741_s3.curFragsRev, charCount := 556, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_94f26fc72bd24741_p4 : BrLaw.Evidencia.escanearParte salto_inc_94f26fc72bd24741_s3 salto_inc_94f26fc72bd24741_c4 = some (salto_inc_94f26fc72bd24741_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_94f26fc72bd24741_s3) (p := salto_inc_94f26fc72bd24741_c4) (frag := salto_inc_94f26fc72bd24741_f4) (n := 82) (by decide +kernel) rfl (by decide)
private theorem salto_inc_94f26fc72bd24741_fim : BrLaw.Evidencia.finalizarScan salto_inc_94f26fc72bd24741_s4 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem salto_inc_94f26fc72bd24741 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_94f26fc72bd24741_evidencia .inciso 700 900 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_94f26fc72bd24741_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_94f26fc72bd24741_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_94f26fc72bd24741_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_94f26fc72bd24741_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_94f26fc72bd24741_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_94f26fc72bd24741_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_94f26fc72bd24741_fim (by decide +kernel)

end BrLaw.Achados.Nsr
