import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 5: I seguido de IV
private def salto_inc_334e839ae6dfdfc1_c0 : String := "I — garantia do direito a uma cidade sustentável, entendido como o direito à\nterra urbana, à moradia, ao saneamento ambiental, à infraestrutura urbana, ao transporte e\n"
private def salto_inc_334e839ae6dfdfc1_c1 : String := "aos serviços públicos, ao trabalho e ao lazer, para a presente e futuras gerações;\n\nIH — gestão democrática por meio da participação da população e de\n"
private def salto_inc_334e839ae6dfdfc1_c2 : String := "associações representativas dos vários segmentos da comunidade na formulação, execução\ne acompanhamento de planos, programas e projetos de desenvolvimento urbano;\n\n"
private def salto_inc_334e839ae6dfdfc1_c3 : String := "HI — cooperação entre governos, a iniciativa privada e os demais setores da\nsociedade no processo de urbanização, em atendimento ao interesse social;\n\n"
private def salto_inc_334e839ae6dfdfc1_c4 : String := "IV — planejamento do desenvolvimento da cidade, da distribuição espacial"
def salto_inc_334e839ae6dfdfc1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 2686, fim := 3392, linhaInicio := 65, linhaFim := 76, ponteiroJson := "", trechoPartes := [salto_inc_334e839ae6dfdfc1_c0, salto_inc_334e839ae6dfdfc1_c1, salto_inc_334e839ae6dfdfc1_c2, salto_inc_334e839ae6dfdfc1_c3, salto_inc_334e839ae6dfdfc1_c4] }
private def salto_inc_334e839ae6dfdfc1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 168, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_334e839ae6dfdfc1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_334e839ae6dfdfc1_c0 = some (salto_inc_334e839ae6dfdfc1_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_334e839ae6dfdfc1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 319, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_334e839ae6dfdfc1_p1 : BrLaw.Evidencia.escanearParte salto_inc_334e839ae6dfdfc1_s0 salto_inc_334e839ae6dfdfc1_c1 = some (salto_inc_334e839ae6dfdfc1_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_334e839ae6dfdfc1_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 483, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_334e839ae6dfdfc1_p2 : BrLaw.Evidencia.escanearParte salto_inc_334e839ae6dfdfc1_s1 salto_inc_334e839ae6dfdfc1_c2 = some (salto_inc_334e839ae6dfdfc1_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_334e839ae6dfdfc1_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 634, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_334e839ae6dfdfc1_p3 : BrLaw.Evidencia.escanearParte salto_inc_334e839ae6dfdfc1_s2 salto_inc_334e839ae6dfdfc1_c3 = some (salto_inc_334e839ae6dfdfc1_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_334e839ae6dfdfc1_f4 : List Char := [Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 105, Char.ofNat 117, Char.ofNat 98, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 118, Char.ofNat 108, Char.ofNat 111, Char.ofNat 118, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 106, Char.ofNat 101, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_334e839ae6dfdfc1_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_334e839ae6dfdfc1_f4 :: salto_inc_334e839ae6dfdfc1_s3.curFragsRev, charCount := 706, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_334e839ae6dfdfc1_p4 : BrLaw.Evidencia.escanearParte salto_inc_334e839ae6dfdfc1_s3 salto_inc_334e839ae6dfdfc1_c4 = some (salto_inc_334e839ae6dfdfc1_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_334e839ae6dfdfc1_s3) (p := salto_inc_334e839ae6dfdfc1_c4) (frag := salto_inc_334e839ae6dfdfc1_f4) (n := 72) (by decide +kernel) rfl (by decide)
private theorem salto_inc_334e839ae6dfdfc1_fim : BrLaw.Evidencia.finalizarScan salto_inc_334e839ae6dfdfc1_s4 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_334e839ae6dfdfc1 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_334e839ae6dfdfc1_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_334e839ae6dfdfc1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_334e839ae6dfdfc1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_334e839ae6dfdfc1_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_334e839ae6dfdfc1_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_334e839ae6dfdfc1_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_334e839ae6dfdfc1_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_334e839ae6dfdfc1_fim (by decide +kernel)

end BrLaw.Achados.Tol
