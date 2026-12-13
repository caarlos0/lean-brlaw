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

-- LC 37/2018 | verificada_no_kernel | Salto na numeração de parágrafos em Art. 67: § 4º seguido de § 6º
private def salto_par_2e3f1fa96a8788fd_c0 : String := "§ 4º. Todas as edificações deverão possuir instalações elétricas com tomadas \nconvenientemente aterradas, de acordo com as normas pertinentes em vigor.  \n"
private def salto_par_2e3f1fa96a8788fd_c1 : String := "5º. Todas as edificações são obrigadas a possuir tubulação própria para \ntelecomunicação, prevendo-se o mínimo de 1 (uma) tomada por unidade habitacional ou de \nescritório.  \n"
private def salto_par_2e3f1fa96a8788fd_c2 : String := "§ 6º. Todas as edificações residenciais deverão possuir tubulação própria para antena "
def salto_par_2e3f1fa96a8788fd_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2018-12-27;37", sourceId := 1593216288, snapshot := "txt/1593216288.txt", sha256 := "0bad92a4194416f1032948d335e05c968c48cf54cc2e8c076da6a2c0ba5b9b6a", trechoExato := "", inicio := 57072, fim := 57487, linhaInicio := 862, linhaFim := 867, ponteiroJson := "", trechoPartes := [salto_par_2e3f1fa96a8788fd_c0, salto_par_2e3f1fa96a8788fd_c1, salto_par_2e3f1fa96a8788fd_c2] }
private def salto_par_2e3f1fa96a8788fd_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 154, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_par_2e3f1fa96a8788fd_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_par_2e3f1fa96a8788fd_c0 = some (salto_par_2e3f1fa96a8788fd_s0, [(.cabecalho .paragrafo 400 false, false), (.texto, false)]) := by decide +kernel
private def salto_par_2e3f1fa96a8788fd_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 329, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_par_2e3f1fa96a8788fd_p1 : BrLaw.Evidencia.escanearParte salto_par_2e3f1fa96a8788fd_s0 salto_par_2e3f1fa96a8788fd_c1 = some (salto_par_2e3f1fa96a8788fd_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_par_2e3f1fa96a8788fd_f2 : List Char := [Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 243, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 98, Char.ofNat 117, Char.ofNat 116, Char.ofNat 32, Char.ofNat 114, Char.ofNat 105, Char.ofNat 117, Char.ofNat 115, Char.ofNat 115, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 111, Char.ofNat 84, Char.ofNat 32, Char.ofNat 46, Char.ofNat 186, Char.ofNat 54, Char.ofNat 32, Char.ofNat 167]
private def salto_par_2e3f1fa96a8788fd_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_par_2e3f1fa96a8788fd_f2 :: salto_par_2e3f1fa96a8788fd_s1.curFragsRev, charCount := 415, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_par_2e3f1fa96a8788fd_p2 : BrLaw.Evidencia.escanearParte salto_par_2e3f1fa96a8788fd_s1 salto_par_2e3f1fa96a8788fd_c2 = some (salto_par_2e3f1fa96a8788fd_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_par_2e3f1fa96a8788fd_s1) (p := salto_par_2e3f1fa96a8788fd_c2) (frag := salto_par_2e3f1fa96a8788fd_f2) (n := 86) (by decide +kernel) rfl (by decide)
private theorem salto_par_2e3f1fa96a8788fd_fim : BrLaw.Evidencia.finalizarScan salto_par_2e3f1fa96a8788fd_s2 = some (.cabecalho .paragrafo 600 false, false) := by decide +kernel
theorem salto_par_2e3f1fa96a8788fd : BrLaw.Evidencia.SaltoExtraidoConfere salto_par_2e3f1fa96a8788fd_evidencia .paragrafo 400 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_2e3f1fa96a8788fd_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_2e3f1fa96a8788fd_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_2e3f1fa96a8788fd_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_par_2e3f1fa96a8788fd_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_par_2e3f1fa96a8788fd_fim (by decide +kernel)

-- LO 866/2004 | nao_verificada | Salto na numeração de parágrafos em Art. 6: § 1º seguido de § 3º-O
def salto_par_54af4a34b6eaae87_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-06-30;866", sourceId := 1439112593, snapshot := "txt/1439112593.txt", sha256 := "43e5c5174f57fd8ee490a5252fdaf7a3a65655cbb8e1e1dc9ef2660ac922a60c", trechoExato := "§ 1° - Para efeito desta Lei, entende-se por Unidade Gestora Central, a", inicio := 7107, fim := 7178, linhaInicio := 120, linhaFim := 120, ponteiroJson := "" }, { papel := "paragrafo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-06-30;866", sourceId := 1439112593, snapshot := "txt/1439112593.txt", sha256 := "43e5c5174f57fd8ee490a5252fdaf7a3a65655cbb8e1e1dc9ef2660ac922a60c", trechoExato := "§ 3° - O Quadro Demonstrativo da Despesa – QDD, poderá ser detalhado em", inicio := 7191, fim := 7262, linhaInicio := 122, linhaFim := 122, ponteiroJson := "" }]
theorem salto_par_54af4a34b6eaae87 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_par_54af4a34b6eaae87_evidencias ((BrLaw.saltos [100, 315]).contains (100, 315) = true) := by decide +kernel

-- LC 28/2015 | verificada_no_kernel | Salto na numeração de parágrafos em Art. 66: § 1º seguido de § 3º
private def salto_par_c16f1af12de3b03c_c0 : String := "§ 1º  Será observado o critério de dupla visita para lavratura de autos de \ninfração, salvo, na ocorrência de reincidência, fraude, resistência ou embaraço à \nfiscalização.  \n"
private def salto_par_c16f1af12de3b03c_c1 : String := "  § 3º  As atividades e situações cujo grau de risco seja considerado alto e que "
def salto_par_c16f1af12de3b03c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2015-12-18;28", sourceId := 174667300, snapshot := "txt/174667300.txt", sha256 := "61d0e965326afd5d3a8019c27768906523c425e48785d01007943863e32b511a", trechoExato := "", inicio := 78000, fim := 78256, linhaInicio := 1216, linhaFim := 1219, ponteiroJson := "", trechoPartes := [salto_par_c16f1af12de3b03c_c0, salto_par_c16f1af12de3b03c_c1] }
private def salto_par_c16f1af12de3b03c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 175, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_par_c16f1af12de3b03c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_par_c16f1af12de3b03c_c0 = some (salto_par_c16f1af12de3b03c_s0, [(.cabecalho .paragrafo 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_par_c16f1af12de3b03c_f1 : List Char := [Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 100, Char.ofNat 105, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 106, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 117, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 32, Char.ofNat 111, Char.ofNat 106, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 186, Char.ofNat 51, Char.ofNat 32, Char.ofNat 167, Char.ofNat 32, Char.ofNat 32]
private def salto_par_c16f1af12de3b03c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_par_c16f1af12de3b03c_f1 :: salto_par_c16f1af12de3b03c_s0.curFragsRev, charCount := 256, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_par_c16f1af12de3b03c_p1 : BrLaw.Evidencia.escanearParte salto_par_c16f1af12de3b03c_s0 salto_par_c16f1af12de3b03c_c1 = some (salto_par_c16f1af12de3b03c_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_par_c16f1af12de3b03c_s0) (p := salto_par_c16f1af12de3b03c_c1) (frag := salto_par_c16f1af12de3b03c_f1) (n := 81) (by decide +kernel) rfl (by decide)
private theorem salto_par_c16f1af12de3b03c_fim : BrLaw.Evidencia.finalizarScan salto_par_c16f1af12de3b03c_s1 = some (.cabecalho .paragrafo 300 false, false) := by decide +kernel
theorem salto_par_c16f1af12de3b03c : BrLaw.Evidencia.SaltoExtraidoConfere salto_par_c16f1af12de3b03c_evidencia .paragrafo 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_c16f1af12de3b03c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_par_c16f1af12de3b03c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_par_c16f1af12de3b03c_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_par_c16f1af12de3b03c_fim (by decide +kernel)

end BrLaw.Achados.Nsr
