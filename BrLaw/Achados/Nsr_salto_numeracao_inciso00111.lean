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

-- LO 2317/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: XV seguido de XVII
private def salto_inc_2e98ed87c452b3d3_c0 : String := "XV – acompanhar desenvolvimento científico e tecnológico na saúde;\n                                                                                                     1\n"
private def salto_inc_2e98ed87c452b3d3_c1 : String := "        Avenida Tucunduva, 833 • CEP: 85930-503 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_2e98ed87c452b3d3_c2 : String := "      www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n\x0c               XVI – cooperar na formação de trabalhadores da saúde;\n"
private def salto_inc_2e98ed87c452b3d3_c3 : String := "               XVII – divulgar suas ações;"
def salto_inc_2e98ed87c452b3d3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2026-07-14;2317", sourceId := 741027653, snapshot := "txt/741027653.txt", sha256 := "62d1ffe9987d5327dc4278a08794202ba157ebacb59d41a1f0bb7e90d22ccd1a", trechoExato := "", inicio := 2602, fim := 3080, linhaInicio := 45, linhaFim := 50, ponteiroJson := "", trechoPartes := [salto_inc_2e98ed87c452b3d3_c0, salto_inc_2e98ed87c452b3d3_c1, salto_inc_2e98ed87c452b3d3_c2, salto_inc_2e98ed87c452b3d3_c3] }
private def salto_inc_2e98ed87c452b3d3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 170, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2e98ed87c452b3d3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_2e98ed87c452b3d3_c0 = some (salto_inc_2e98ed87c452b3d3_s0, [(.cabecalho .inciso 1500 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2e98ed87c452b3d3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 267, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2e98ed87c452b3d3_p1 : BrLaw.Evidencia.escanearParte salto_inc_2e98ed87c452b3d3_s0 salto_inc_2e98ed87c452b3d3_c1 = some (salto_inc_2e98ed87c452b3d3_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_2e98ed87c452b3d3_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 436, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2e98ed87c452b3d3_p2 : BrLaw.Evidencia.escanearParte salto_inc_2e98ed87c452b3d3_s1 salto_inc_2e98ed87c452b3d3_c2 = some (salto_inc_2e98ed87c452b3d3_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_2e98ed87c452b3d3_f3 : List Char := [Char.ofNat 59, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 103, Char.ofNat 108, Char.ofNat 117, Char.ofNat 118, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86, Char.ofNat 88, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_2e98ed87c452b3d3_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_2e98ed87c452b3d3_f3 :: salto_inc_2e98ed87c452b3d3_s2.curFragsRev, charCount := 478, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_2e98ed87c452b3d3_p3 : BrLaw.Evidencia.escanearParte salto_inc_2e98ed87c452b3d3_s2 salto_inc_2e98ed87c452b3d3_c3 = some (salto_inc_2e98ed87c452b3d3_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_2e98ed87c452b3d3_s2) (p := salto_inc_2e98ed87c452b3d3_c3) (frag := salto_inc_2e98ed87c452b3d3_f3) (n := 42) (by decide +kernel) rfl (by decide)
private theorem salto_inc_2e98ed87c452b3d3_fim : BrLaw.Evidencia.finalizarScan salto_inc_2e98ed87c452b3d3_s3 = some (.cabecalho .inciso 1700 false, false) := by decide +kernel
theorem salto_inc_2e98ed87c452b3d3 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_2e98ed87c452b3d3_evidencia .inciso 1500 1700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2e98ed87c452b3d3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2e98ed87c452b3d3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2e98ed87c452b3d3_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_2e98ed87c452b3d3_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_2e98ed87c452b3d3_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_2e98ed87c452b3d3_fim (by decide +kernel)

-- LO 1655/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: II seguido de IV
private def salto_inc_3e7709fc599a0625_c0 : String := "II - coordenar a padronização e melhoria dos processos gerenciais do\nMunicípio;\n\n\n       Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_3e7709fc599a0625_c1 : String := "     www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n"
private def salto_inc_3e7709fc599a0625_c2 : String := "\x0c                III - coordenar a elaboração de Planos de Ação para atingir as metas de\ngestão interna, determinadas pelo Chefe do Poder Executivo;\n"
private def salto_inc_3e7709fc599a0625_c3 : String := "                IV - assistir diretamente os Secretários Municipais no estabelecimento"
def salto_inc_3e7709fc599a0625_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-07-15;1655", sourceId := 1047519151, snapshot := "txt/1047519151.txt", sha256 := "4b48b0b21274ed363dfa6283cd94e847841056dd3a4e96505e942c9ec5d4f9b8", trechoExato := "", inicio := 14439, fim := 14953, linhaInicio := 246, linhaFim := 254, ponteiroJson := "", trechoPartes := [salto_inc_3e7709fc599a0625_c0, salto_inc_3e7709fc599a0625_c1, salto_inc_3e7709fc599a0625_c2, salto_inc_3e7709fc599a0625_c3] }
private def salto_inc_3e7709fc599a0625_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3e7709fc599a0625_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_3e7709fc599a0625_c0 = some (salto_inc_3e7709fc599a0625_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3e7709fc599a0625_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 279, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3e7709fc599a0625_p1 : BrLaw.Evidencia.escanearParte salto_inc_3e7709fc599a0625_s0 salto_inc_3e7709fc599a0625_c1 = some (salto_inc_3e7709fc599a0625_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_3e7709fc599a0625_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 428, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3e7709fc599a0625_p2 : BrLaw.Evidencia.escanearParte salto_inc_3e7709fc599a0625_s1 salto_inc_3e7709fc599a0625_c2 = some (salto_inc_3e7709fc599a0625_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3e7709fc599a0625_f3 : List Char := [Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_3e7709fc599a0625_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_3e7709fc599a0625_f3 :: salto_inc_3e7709fc599a0625_s2.curFragsRev, charCount := 514, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3e7709fc599a0625_p3 : BrLaw.Evidencia.escanearParte salto_inc_3e7709fc599a0625_s2 salto_inc_3e7709fc599a0625_c3 = some (salto_inc_3e7709fc599a0625_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_3e7709fc599a0625_s2) (p := salto_inc_3e7709fc599a0625_c3) (frag := salto_inc_3e7709fc599a0625_f3) (n := 86) (by decide +kernel) rfl (by decide)
private theorem salto_inc_3e7709fc599a0625_fim : BrLaw.Evidencia.finalizarScan salto_inc_3e7709fc599a0625_s3 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_3e7709fc599a0625 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3e7709fc599a0625_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3e7709fc599a0625_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3e7709fc599a0625_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3e7709fc599a0625_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3e7709fc599a0625_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_3e7709fc599a0625_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_3e7709fc599a0625_fim (by decide +kernel)

end BrLaw.Achados.Nsr
