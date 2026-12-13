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

-- LO 1655/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: I seguido de III
private def salto_inc_1ca6e937f96009fa_c0 : String := "I - o planejamento operacional e execução da política de comunicação\ndo Município;\n"
private def salto_inc_1ca6e937f96009fa_c1 : String := "       Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_1ca6e937f96009fa_c2 : String := "     www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n\x0c                II - promover o relacionamento entre a Municipalidade, imprensa e\n"
private def salto_inc_1ca6e937f96009fa_c3 : String := "propiciar canais de comunicação com a Administração, visando a divulgação das\natividades administrativas da Prefeitura;\n"
private def salto_inc_1ca6e937f96009fa_c4 : String := "                III - assessorar as Secretarias Municipais e demais órgãos do Município"
def salto_inc_1ca6e937f96009fa_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-07-15;1655", sourceId := 1047519151, snapshot := "txt/1047519151.txt", sha256 := "4b48b0b21274ed363dfa6283cd94e847841056dd3a4e96505e942c9ec5d4f9b8", trechoExato := "", inicio := 8051, fim := 8621, linhaInicio := 146, linhaFim := 153, ponteiroJson := "", trechoPartes := [salto_inc_1ca6e937f96009fa_c0, salto_inc_1ca6e937f96009fa_c1, salto_inc_1ca6e937f96009fa_c2, salto_inc_1ca6e937f96009fa_c3, salto_inc_1ca6e937f96009fa_c4] }
private def salto_inc_1ca6e937f96009fa_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 83, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ca6e937f96009fa_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_1ca6e937f96009fa_c0 = some (salto_inc_1ca6e937f96009fa_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1ca6e937f96009fa_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 180, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ca6e937f96009fa_p1 : BrLaw.Evidencia.escanearParte salto_inc_1ca6e937f96009fa_s0 salto_inc_1ca6e937f96009fa_c1 = some (salto_inc_1ca6e937f96009fa_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_1ca6e937f96009fa_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 363, lineCount := 5, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_1ca6e937f96009fa_p2 : BrLaw.Evidencia.escanearParte salto_inc_1ca6e937f96009fa_s1 salto_inc_1ca6e937f96009fa_c2 = some (salto_inc_1ca6e937f96009fa_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1ca6e937f96009fa_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 483, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ca6e937f96009fa_p3 : BrLaw.Evidencia.escanearParte salto_inc_1ca6e937f96009fa_s2 salto_inc_1ca6e937f96009fa_c3 = some (salto_inc_1ca6e937f96009fa_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1ca6e937f96009fa_f4 : List Char := [Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 227, Char.ofNat 103, Char.ofNat 114, Char.ofNat 243, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_1ca6e937f96009fa_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_1ca6e937f96009fa_f4 :: salto_inc_1ca6e937f96009fa_s3.curFragsRev, charCount := 570, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1ca6e937f96009fa_p4 : BrLaw.Evidencia.escanearParte salto_inc_1ca6e937f96009fa_s3 salto_inc_1ca6e937f96009fa_c4 = some (salto_inc_1ca6e937f96009fa_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_1ca6e937f96009fa_s3) (p := salto_inc_1ca6e937f96009fa_c4) (frag := salto_inc_1ca6e937f96009fa_f4) (n := 87) (by decide +kernel) rfl (by decide)
private theorem salto_inc_1ca6e937f96009fa_fim : BrLaw.Evidencia.finalizarScan salto_inc_1ca6e937f96009fa_s4 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem salto_inc_1ca6e937f96009fa : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1ca6e937f96009fa_evidencia .inciso 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ca6e937f96009fa_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ca6e937f96009fa_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ca6e937f96009fa_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ca6e937f96009fa_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1ca6e937f96009fa_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_1ca6e937f96009fa_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_1ca6e937f96009fa_fim (by decide +kernel)

-- LO 2340/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 35: III seguido de V
private def salto_inc_4a37b56391748046_c0 : String := "III - tipo da causa julgada;\n\n        Avenida Tucunduva, 833 • CEP: 85930-503 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_4a37b56391748046_c1 : String := "      www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ:   77.116.663/0001-09\n\x0c                         IV - data da autuação do precatório;\n"
private def salto_inc_4a37b56391748046_c2 : String := "                         V - nome do beneficiário;"
def salto_inc_4a37b56391748046_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2026-09-30;2340", sourceId := 653592583, snapshot := "txt/653592583.txt", sha256 := "935b716f4acc7425d81c343e0bec7f9b6e6d466533625c82fe901d92879065cc", trechoExato := "", inicio := 28921, fim := 29262, linhaInicio := 542, linhaFim := 547, ponteiroJson := "", trechoPartes := [salto_inc_4a37b56391748046_c0, salto_inc_4a37b56391748046_c1, salto_inc_4a37b56391748046_c2] }
private def salto_inc_4a37b56391748046_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 127, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4a37b56391748046_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_4a37b56391748046_c0 = some (salto_inc_4a37b56391748046_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4a37b56391748046_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 291, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4a37b56391748046_p1 : BrLaw.Evidencia.escanearParte salto_inc_4a37b56391748046_s0 salto_inc_4a37b56391748046_c1 = some (salto_inc_4a37b56391748046_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_4a37b56391748046_f2 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 101, Char.ofNat 110, Char.ofNat 101, Char.ofNat 98, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 109, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_4a37b56391748046_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_4a37b56391748046_f2 :: salto_inc_4a37b56391748046_s1.curFragsRev, charCount := 341, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_4a37b56391748046_p2 : BrLaw.Evidencia.escanearParte salto_inc_4a37b56391748046_s1 salto_inc_4a37b56391748046_c2 = some (salto_inc_4a37b56391748046_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_4a37b56391748046_s1) (p := salto_inc_4a37b56391748046_c2) (frag := salto_inc_4a37b56391748046_f2) (n := 50) (by decide +kernel) rfl (by decide)
private theorem salto_inc_4a37b56391748046_fim : BrLaw.Evidencia.finalizarScan salto_inc_4a37b56391748046_s2 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_4a37b56391748046 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_4a37b56391748046_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4a37b56391748046_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4a37b56391748046_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_4a37b56391748046_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_4a37b56391748046_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_4a37b56391748046_fim (by decide +kernel)

-- LO 1566/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: III seguido de VI
def salto_inc_a8b31cc34b48116c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2013-05-28;1566", sourceId := 1162676247, snapshot := "txt/1162676247.txt", sha256 := "d9bc94bb7078d4704b363b69292a5c9ed22866ebd44f072e81c6a9aeb8c994e4", trechoExato := "III – Cada segmento representado do conselho terá um suplente, eleito\nna Conferência Municipal de Saúde;\n              VI – Um mesmo segmento poderá ocupar no máximo duas vagas no", inicio := 7356, fim := 7535, linhaInicio := 125, linhaFim := 127, ponteiroJson := "" }
theorem salto_inc_a8b31cc34b48116c : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_a8b31cc34b48116c_evidencia .inciso 300 600 := by decide +kernel

end BrLaw.Achados.Nsr
