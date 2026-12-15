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

-- LO 4743/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 7: II seguido de IV
private def salto_inc_cced51fb4a509c9a_c0 : String := "II - a extensão mínima do parklet instalado em vagas de estacionamento paralelas ao\nmeio-fio deverá ser de 5,00m (cinco metros);\n\n"
private def salto_inc_cced51fb4a509c9a_c1 : String := "HI - a extensão mínima do parklet instalado em estacionamento em ângulo deverá ser de\n2,50m (dois metros e cinquenta centímetros) condicionados à angulação da vaga de\nestacionamento;\n\n"
private def salto_inc_cced51fb4a509c9a_c2 : String := "IV - em vias com inclinação até 8,33%, (oito vírgula trinta e três por cento) o piso do"
def salto_inc_cced51fb4a509c9a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-06-14;4743", sourceId := 365, snapshot := "txt/365.txt", sha256 := "a52050b9a5e948d0c092257c331682e89a729e2471d19ecf66d5f02e4718840b", trechoExato := "", inicio := 4902, fim := 5303, linhaInicio := 125, linhaFim := 132, ponteiroJson := "", trechoPartes := [salto_inc_cced51fb4a509c9a_c0, salto_inc_cced51fb4a509c9a_c1, salto_inc_cced51fb4a509c9a_c2] }
private def salto_inc_cced51fb4a509c9a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 130, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cced51fb4a509c9a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_cced51fb4a509c9a_c0 = some (salto_inc_cced51fb4a509c9a_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_cced51fb4a509c9a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 314, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cced51fb4a509c9a_p1 : BrLaw.Evidencia.escanearParte salto_inc_cced51fb4a509c9a_s0 salto_inc_cced51fb4a509c9a_c1 = some (salto_inc_cced51fb4a509c9a_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_cced51fb4a509c9a_f2 : List Char := [Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 105, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 41, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 234, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 103, Char.ofNat 114, Char.ofNat 237, Char.ofNat 118, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 105, Char.ofNat 111, Char.ofNat 40, Char.ofNat 32, Char.ofNat 44, Char.ofNat 37, Char.ofNat 51, Char.ofNat 51, Char.ofNat 44, Char.ofNat 56, Char.ofNat 32, Char.ofNat 233, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 108, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_cced51fb4a509c9a_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_cced51fb4a509c9a_f2 :: salto_inc_cced51fb4a509c9a_s1.curFragsRev, charCount := 401, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_cced51fb4a509c9a_p2 : BrLaw.Evidencia.escanearParte salto_inc_cced51fb4a509c9a_s1 salto_inc_cced51fb4a509c9a_c2 = some (salto_inc_cced51fb4a509c9a_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_cced51fb4a509c9a_s1) (p := salto_inc_cced51fb4a509c9a_c2) (frag := salto_inc_cced51fb4a509c9a_f2) (n := 87) (by decide +kernel) rfl (by decide)
private theorem salto_inc_cced51fb4a509c9a_fim : BrLaw.Evidencia.finalizarScan salto_inc_cced51fb4a509c9a_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_cced51fb4a509c9a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_cced51fb4a509c9a_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cced51fb4a509c9a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cced51fb4a509c9a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_cced51fb4a509c9a_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_cced51fb4a509c9a_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_cced51fb4a509c9a_fim (by decide +kernel)

-- LO 5089/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: I seguido de IX
def salto_inc_e41a7308d8e87ce7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2022-04-07;5089", sourceId := 1236, snapshot := "txt/1236.txt", sha256 := "0fcf1a89624d6165077e33417b08f91bd1294d61d36aa2de7104d0a9f8cf7bad", trechoExato := "I - mediante visitas externas; ou\n\nIX - mediante ligações telefônicas ou realização de chamadas por vídeo.", inicio := 4001, fim := 4107, linhaInicio := 109, linhaFim := 111, ponteiroJson := "" }
theorem salto_inc_e41a7308d8e87ce7 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e41a7308d8e87ce7_evidencia .inciso 100 900 := by decide +kernel

-- LO 4833/2019 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: II seguido de IV
def salto_inc_e671b112aa2fad3f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-12-20;4833", sourceId := 505, snapshot := "txt/505.txt", sha256 := "51ce226a4bd6fb448e69b17c0fa306e100bc6d22d4d9edf93e86920605a20bef", trechoExato := "II - comprovante de endereço atualizado:\nIV - cópia da matrícula do imóvel atualizada de, no máximo, 6 (seis) meses;", inicio := 6732, fim := 6848, linhaInicio := 168, linhaFim := 169, ponteiroJson := "" }
theorem salto_inc_e671b112aa2fad3f : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e671b112aa2fad3f_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Foz
