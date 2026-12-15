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

-- LO 3512/2008 | verificada_no_kernel | Salto na numeração de incisos em Art. 17: II seguido de IV
def salto_inc_35a9ea77ff96bb60_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2008-12-18;3512", sourceId := 4381, snapshot := "txt/4381.txt", sha256 := "9c047c095482d9bd4b387b966ffb4350080d127321080cd2d9a45862b1b94f92", trechoExato := "II - apreensão do veículo e animal;\n\nIV - suspensão da autorização do condutor;", inicio := 11273, fim := 11352, linhaInicio := 268, linhaFim := 270, ponteiroJson := "" }
theorem salto_inc_35a9ea77ff96bb60 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_35a9ea77ff96bb60_evidencia .inciso 200 400 := by decide +kernel

-- RES 14/2003 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: XI seguido de XIII
private def salto_inc_e6ec0849030c4337_c0 : String := "XI - progressão é a passagem do servidor de seu padrão de vencimento para outro,\nimediatamente superior, dentro da faixa de vencimentos da classe a que pertence, pelo critério de\n"
private def salto_inc_e6ec0849030c4337_c1 : String := "merecimento, observadas as normas estabelecidas no Capítulo III desta Resolução e em\nregulamento específico;\n\n"
private def salto_inc_e6ec0849030c4337_c2 : String := "XIII - promoção é a passagem do servidor para a classe imediatamente superior àquela a"
def salto_inc_e6ec0849030c4337_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2003-06-17;14", sourceId := 3658, snapshot := "txt/3658.txt", sha256 := "8bf69505816fd0c1da5d473c195a4b106591c568871c14e6647c7b636c962df2", trechoExato := "", inicio := 2615, fim := 2990, linhaInicio := 73, linhaFim := 78, ponteiroJson := "", trechoPartes := [salto_inc_e6ec0849030c4337_c0, salto_inc_e6ec0849030c4337_c1, salto_inc_e6ec0849030c4337_c2] }
private def salto_inc_e6ec0849030c4337_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_e6ec0849030c4337_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_e6ec0849030c4337_c0 = some (salto_inc_e6ec0849030c4337_s0, [(.cabecalho .inciso 1100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_e6ec0849030c4337_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 289, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_e6ec0849030c4337_p1 : BrLaw.Evidencia.escanearParte salto_inc_e6ec0849030c4337_s0 salto_inc_e6ec0849030c4337_c1 = some (salto_inc_e6ec0849030c4337_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_e6ec0849030c4337_f2 : List Char := [Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 224, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 103, Char.ofNat 97, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 233, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 88]
private def salto_inc_e6ec0849030c4337_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_e6ec0849030c4337_f2 :: salto_inc_e6ec0849030c4337_s1.curFragsRev, charCount := 375, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_e6ec0849030c4337_p2 : BrLaw.Evidencia.escanearParte salto_inc_e6ec0849030c4337_s1 salto_inc_e6ec0849030c4337_c2 = some (salto_inc_e6ec0849030c4337_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_e6ec0849030c4337_s1) (p := salto_inc_e6ec0849030c4337_c2) (frag := salto_inc_e6ec0849030c4337_f2) (n := 86) (by decide +kernel) rfl (by decide)
private theorem salto_inc_e6ec0849030c4337_fim : BrLaw.Evidencia.finalizarScan salto_inc_e6ec0849030c4337_s2 = some (.cabecalho .inciso 1300 false, false) := by decide +kernel
theorem salto_inc_e6ec0849030c4337 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_e6ec0849030c4337_evidencia .inciso 1100 1300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_e6ec0849030c4337_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_e6ec0849030c4337_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_e6ec0849030c4337_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_e6ec0849030c4337_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_e6ec0849030c4337_fim (by decide +kernel)

end BrLaw.Achados.Foz
