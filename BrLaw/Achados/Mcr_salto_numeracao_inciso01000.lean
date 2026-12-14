import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LC 136/2021 | verificada_no_kernel | Salto na numeração de incisos em Art. 54, § 4º: VIII seguido de X
private def salto_inc_3f495e70be84d67a_c0 : String := "VIII - Certidão negativa de débitos tributários e de dívida ativa estadual\nreferente ao (s) loteador (es);\n25\n\nMUNICÍPIO DE MARECHAL CÂNDIDO RONDON\nESTADO DO PARANÁ\n"
private def salto_inc_3f495e70be84d67a_c1 : String := "X - Certidão negativa de tributos municipais relativos ao imóvel a ser loteado"
def salto_inc_3f495e70be84d67a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2021-12-09;136", sourceId := 10482, snapshot := "txt/10482.txt", sha256 := "c0a198fbeb44501e511e71f59d5fa18db3c50fbf8cdd4db9d82a357805fb4aae", trechoExato := "", inicio := 65475, fim := 65718, linhaInicio := 1123, linhaFim := 1129, ponteiroJson := "", trechoPartes := [salto_inc_3f495e70be84d67a_c0, salto_inc_3f495e70be84d67a_c1] }
private def salto_inc_3f495e70be84d67a_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 165, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3f495e70be84d67a_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_3f495e70be84d67a_c0 = some (salto_inc_3f495e70be84d67a_s0, [(.cabecalho .inciso 800 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_3f495e70be84d67a_f1 : List Char := [Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 243, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 98, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 101, Char.ofNat 67, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88]
private def salto_inc_3f495e70be84d67a_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_3f495e70be84d67a_f1 :: salto_inc_3f495e70be84d67a_s0.curFragsRev, charCount := 243, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_3f495e70be84d67a_p1 : BrLaw.Evidencia.escanearParte salto_inc_3f495e70be84d67a_s0 salto_inc_3f495e70be84d67a_c1 = some (salto_inc_3f495e70be84d67a_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_3f495e70be84d67a_s0) (p := salto_inc_3f495e70be84d67a_c1) (frag := salto_inc_3f495e70be84d67a_f1) (n := 78) (by decide +kernel) rfl (by decide)
private theorem salto_inc_3f495e70be84d67a_fim : BrLaw.Evidencia.finalizarScan salto_inc_3f495e70be84d67a_s1 = some (.cabecalho .inciso 1000 false, false) := by decide +kernel
theorem salto_inc_3f495e70be84d67a : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_3f495e70be84d67a_evidencia .inciso 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3f495e70be84d67a_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_3f495e70be84d67a_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_3f495e70be84d67a_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_3f495e70be84d67a_fim (by decide +kernel)

-- LC 136/2021 | verificada_no_kernel | Salto na numeração de incisos em Art. 54: VIII seguido de X
private def salto_inc_5b95d4ead7cb9562_c0 : String := "VIII - Anotação de Responsabilidade Técnica (ART) ou Registro de\nResponsabilidade Técnica (RRT), com comprovante de quitação bancária, dos projetos,\n"
private def salto_inc_5b95d4ead7cb9562_c1 : String := "memoriais e execução dos serviços, assinados pelo profissional responsável e proprietário\nou representante legal.\nX - Licença de Instalação emitida pelo Instituto Água e Terra - IAT;"
def salto_inc_5b95d4ead7cb9562_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2021-12-09;136", sourceId := 10482, snapshot := "txt/10482.txt", sha256 := "c0a198fbeb44501e511e71f59d5fa18db3c50fbf8cdd4db9d82a357805fb4aae", trechoExato := "", inicio := 63536, fim := 63867, linhaInicio := 1092, linhaFim := 1096, ponteiroJson := "", trechoPartes := [salto_inc_5b95d4ead7cb9562_c0, salto_inc_5b95d4ead7cb9562_c1] }
private def salto_inc_5b95d4ead7cb9562_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 149, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_5b95d4ead7cb9562_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_5b95d4ead7cb9562_c0 = some (salto_inc_5b95d4ead7cb9562_s0, [(.cabecalho .inciso 800 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_5b95d4ead7cb9562_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 84, Char.ofNat 65, Char.ofNat 73, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 114, Char.ofNat 101, Char.ofNat 84, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 103, Char.ofNat 193, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 105, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 73, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 105, Char.ofNat 76, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88]], charCount := 331, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_5b95d4ead7cb9562_p1 : BrLaw.Evidencia.escanearParte salto_inc_5b95d4ead7cb9562_s0 salto_inc_5b95d4ead7cb9562_c1 = some (salto_inc_5b95d4ead7cb9562_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_5b95d4ead7cb9562_fim : BrLaw.Evidencia.finalizarScan salto_inc_5b95d4ead7cb9562_s1 = some (.cabecalho .inciso 1000 false, false) := by decide +kernel
theorem salto_inc_5b95d4ead7cb9562 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5b95d4ead7cb9562_evidencia .inciso 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5b95d4ead7cb9562_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_5b95d4ead7cb9562_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_5b95d4ead7cb9562_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_5b95d4ead7cb9562_fim (by decide +kernel)

end BrLaw.Achados.Mcr
