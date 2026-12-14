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

-- LO 1755/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: I seguido de III
private def salto_inc_62f4c723c5ff78be_c0 : String := "I - deliberativas: decidir sobre o Projeto Político - Pedagógico, aprovar\nencaminhamentos de problemas, garantir a elaboração de normas internas e o\n"
private def salto_inc_62f4c723c5ff78be_c1 : String := "cumprimento da legislação vigente sobre a organização e o funcionamento da instituição,\npropondo as ações a serem desenvolvidas;\n\n"
private def salto_inc_62f4c723c5ff78be_c2 : String := "          Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_62f4c723c5ff78be_c3 : String := "        www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n"
private def salto_inc_62f4c723c5ff78be_c4 : String := "\x0c                II - consultivas: assessorar e analisar as questões encaminhadas pelos\ndiversos segmentos da instituição e apresentar sugestões ou soluções, que poderão ou não\n"
private def salto_inc_62f4c723c5ff78be_c5 : String := "ser acatadas pela direção;\n                III - fiscalizadoras: acompanhar a execução das ações pedagógicas,"
def salto_inc_62f4c723c5ff78be_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2015-08-21;1755", sourceId := 1873694544, snapshot := "txt/1873694544.txt", sha256 := "04144b616d4cee86478f3c53bacbce4ec5e5cea2c23630321109b5f7a905bffe", trechoExato := "", inicio := 2332, fim := 3100, linhaInicio := 44, linhaFim := 54, ponteiroJson := "", trechoPartes := [salto_inc_62f4c723c5ff78be_c0, salto_inc_62f4c723c5ff78be_c1, salto_inc_62f4c723c5ff78be_c2, salto_inc_62f4c723c5ff78be_c3, salto_inc_62f4c723c5ff78be_c4, salto_inc_62f4c723c5ff78be_c5] }
private def salto_inc_62f4c723c5ff78be_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 149, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_62f4c723c5ff78be_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_62f4c723c5ff78be_c0 = some (salto_inc_62f4c723c5ff78be_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_62f4c723c5ff78be_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 279, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_62f4c723c5ff78be_p1 : BrLaw.Evidencia.escanearParte salto_inc_62f4c723c5ff78be_s0 salto_inc_62f4c723c5ff78be_c1 = some (salto_inc_62f4c723c5ff78be_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_62f4c723c5ff78be_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 379, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_62f4c723c5ff78be_p2 : BrLaw.Evidencia.escanearParte salto_inc_62f4c723c5ff78be_s1 salto_inc_62f4c723c5ff78be_c2 = some (salto_inc_62f4c723c5ff78be_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_62f4c723c5ff78be_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 482, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_62f4c723c5ff78be_p3 : BrLaw.Evidencia.escanearParte salto_inc_62f4c723c5ff78be_s2 salto_inc_62f4c723c5ff78be_c3 = some (salto_inc_62f4c723c5ff78be_s3, [(.texto, false)]) := by decide +kernel
private def salto_inc_62f4c723c5ff78be_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 659, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_62f4c723c5ff78be_p4 : BrLaw.Evidencia.escanearParte salto_inc_62f4c723c5ff78be_s3 salto_inc_62f4c723c5ff78be_c4 = some (salto_inc_62f4c723c5ff78be_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_62f4c723c5ff78be_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 103, Char.ofNat 243, Char.ofNat 103, Char.ofNat 97, Char.ofNat 100, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 58, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 768, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_62f4c723c5ff78be_p5 : BrLaw.Evidencia.escanearParte salto_inc_62f4c723c5ff78be_s4 salto_inc_62f4c723c5ff78be_c5 = some (salto_inc_62f4c723c5ff78be_s5, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_62f4c723c5ff78be_fim : BrLaw.Evidencia.finalizarScan salto_inc_62f4c723c5ff78be_s5 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem salto_inc_62f4c723c5ff78be : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_62f4c723c5ff78be_evidencia .inciso 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_62f4c723c5ff78be_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_62f4c723c5ff78be_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_62f4c723c5ff78be_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_62f4c723c5ff78be_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_62f4c723c5ff78be_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_62f4c723c5ff78be_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_62f4c723c5ff78be_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_62f4c723c5ff78be_fim (by decide +kernel)

-- LO 1667/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 30: IV seguido de VI
def salto_inc_a68f393a409aba05_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-08-27;1667", sourceId := 1863370741, snapshot := "txt/1863370741.txt", sha256 := "f6cefec35c162af37dbd5fcbc65f99d7dd7c50e80904983784d51bd899261215", trechoExato := "IV - doações e legados nos termos da legislação vigente;\n               VI - subvenções e auxílios de entidades de qualquer natureza, inclusive de", inicio := 29431, fim := 29577, linhaInicio := 482, linhaFim := 483, ponteiroJson := "" }
theorem salto_inc_a68f393a409aba05 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_a68f393a409aba05_evidencia .inciso 400 600 := by decide +kernel

-- LO 2107/2021 | verificada_no_kernel | Salto na numeração de incisos em Art. 4, § 3º: III seguido de V
private def salto_inc_c80ee23f75d0c9f0_c0 : String := "III – Transferências a Instituições Privadas sem Fins\n                                        Lucrativos;\n"
private def salto_inc_c80ee23f75d0c9f0_c1 : String := "                                        IV–Transferências a Instituiçõe Multigovernamentais;\n                                        V – Aplicações Diretas."
def salto_inc_c80ee23f75d0c9f0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2021-09-29;2107", sourceId := 1252794176, snapshot := "txt/1252794176.txt", sha256 := "4c1584d78507f52d219924662b967c06297682376e2b883a8c3fb7ec3721487b", trechoExato := "", inicio := 5913, fim := 6175, linhaInicio := 120, linhaFim := 123, ponteiroJson := "", trechoPartes := [salto_inc_c80ee23f75d0c9f0_c0, salto_inc_c80ee23f75d0c9f0_c1] }
private def salto_inc_c80ee23f75d0c9f0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 106, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c80ee23f75d0c9f0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_c80ee23f75d0c9f0_c0 = some (salto_inc_c80ee23f75d0c9f0_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_c80ee23f75d0c9f0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 65, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 262, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_c80ee23f75d0c9f0_p1 : BrLaw.Evidencia.escanearParte salto_inc_c80ee23f75d0c9f0_s0 salto_inc_c80ee23f75d0c9f0_c1 = some (salto_inc_c80ee23f75d0c9f0_s1, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_c80ee23f75d0c9f0_fim : BrLaw.Evidencia.finalizarScan salto_inc_c80ee23f75d0c9f0_s1 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_c80ee23f75d0c9f0 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_c80ee23f75d0c9f0_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c80ee23f75d0c9f0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_c80ee23f75d0c9f0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_c80ee23f75d0c9f0_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_c80ee23f75d0c9f0_fim (by decide +kernel)

end BrLaw.Achados.Nsr
