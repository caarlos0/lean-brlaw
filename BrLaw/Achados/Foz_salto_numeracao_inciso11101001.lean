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

-- LO 3149/2005 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: II seguido de IV
private def salto_inc_307a21f00151927e_c0 : String := "II - horas máquinas para pequenos serviços, drenagens, depósitos de água para irrigação. reparos\nem curvas de nível na preservação do solo e combate a erosão.\n\n"
private def salto_inc_307a21f00151927e_c1 : String := "NI - auxílio de horas máquinas para construção de aviários, esterqueiras, galpões, silos,\n"
private def salto_inc_307a21f00151927e_c2 : String := "bebedouros, abastecedouros, açudes para piscicultura, currais, pocilgas e granjas de cunicultura.\n\nIV - readequações e cascalhamento dos acessos e instalações das propriedades rurais."
def salto_inc_307a21f00151927e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-12-16;3149", sourceId := 4622, snapshot := "txt/4622.txt", sha256 := "7f17f7f37a4856bf86ccd198359cef2c32f830af13f2c42d5708fce095a3eb76", trechoExato := "", inicio := 1349, fim := 1782, linhaInicio := 29, linhaFim := 35, ponteiroJson := "", trechoPartes := [salto_inc_307a21f00151927e_c0, salto_inc_307a21f00151927e_c1, salto_inc_307a21f00151927e_c2] }
private def salto_inc_307a21f00151927e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_307a21f00151927e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_307a21f00151927e_c0 = some (salto_inc_307a21f00151927e_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_307a21f00151927e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 250, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_307a21f00151927e_p1 : BrLaw.Evidencia.escanearParte salto_inc_307a21f00151927e_s0 salto_inc_307a21f00151927e_c1 = some (salto_inc_307a21f00151927e_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_307a21f00151927e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 101, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 104, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 433, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_307a21f00151927e_p2 : BrLaw.Evidencia.escanearParte salto_inc_307a21f00151927e_s1 salto_inc_307a21f00151927e_c2 = some (salto_inc_307a21f00151927e_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_307a21f00151927e_fim : BrLaw.Evidencia.finalizarScan salto_inc_307a21f00151927e_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_307a21f00151927e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_307a21f00151927e_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_307a21f00151927e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_307a21f00151927e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_307a21f00151927e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_307a21f00151927e_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_307a21f00151927e_fim (by decide +kernel)

end BrLaw.Achados.Foz
