import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 78/2025 | verificada_no_kernel | Salto na numeração de artigos: Art. 1 seguido de Art. 6
private def salto_art_bc8a24df999f4b4e_c0 : String := "Art. 1º Fica reajustado o valor do auxílio alimentação dos servidores municipais do Município de\n"
private def salto_art_bc8a24df999f4b4e_c1 : String := "Iporã do Oeste, do valor de R$ 19,29 (dezenove reais e vinte e nove centavos) para R$ 20,32 (vinte reais e\n"
private def salto_art_bc8a24df999f4b4e_c2 : String := "trinta e dois centavos), com base na variação de 5,32% (cinco virgula trinta e dois por cento) do\nINPC/IBGE, acumulado no período de 1º de maio de 2024 a 30 de abril de 2025.\n\n"
private def salto_art_bc8a24df999f4b4e_c3 : String := "     Art. 6º Este Decreto entra em vigor na data de sua publicação."
def salto_art_bc8a24df999f4b4e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-05-12;78", sourceId := 7213007, snapshot := "txt/7213007.txt", sha256 := "9cc28ec4c0d73d633ac0e71c0d6489a8638ea150c59d917916626a2b57895a6e", trechoExato := "", inicio := 542, fim := 989, linhaInicio := 16, linhaFim := 21, ponteiroJson := "", trechoPartes := [salto_art_bc8a24df999f4b4e_c0, salto_art_bc8a24df999f4b4e_c1, salto_art_bc8a24df999f4b4e_c2, salto_art_bc8a24df999f4b4e_c3] }
private def salto_art_bc8a24df999f4b4e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 97, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem salto_art_bc8a24df999f4b4e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_bc8a24df999f4b4e_c0 = some (salto_art_bc8a24df999f4b4e_s0, [(.cabecalho .artigo 100 false, false)]) := by decide +kernel
private def salto_art_bc8a24df999f4b4e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 204, lineCount := 2, prevRefArt := true, prevRefSub := false }
private theorem salto_art_bc8a24df999f4b4e_p1 : BrLaw.Evidencia.escanearParte salto_art_bc8a24df999f4b4e_s0 salto_art_bc8a24df999f4b4e_c1 = some (salto_art_bc8a24df999f4b4e_s1, [(.texto, false)]) := by decide +kernel
private def salto_art_bc8a24df999f4b4e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 380, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_bc8a24df999f4b4e_p2 : BrLaw.Evidencia.escanearParte salto_art_bc8a24df999f4b4e_s1 salto_art_bc8a24df999f4b4e_c2 = some (salto_art_bc8a24df999f4b4e_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_bc8a24df999f4b4e_f3 : List Char := [Char.ofNat 46, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 117, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 103, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 186, Char.ofNat 54, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_art_bc8a24df999f4b4e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_bc8a24df999f4b4e_f3 :: salto_art_bc8a24df999f4b4e_s2.curFragsRev, charCount := 447, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_art_bc8a24df999f4b4e_p3 : BrLaw.Evidencia.escanearParte salto_art_bc8a24df999f4b4e_s2 salto_art_bc8a24df999f4b4e_c3 = some (salto_art_bc8a24df999f4b4e_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_bc8a24df999f4b4e_s2) (p := salto_art_bc8a24df999f4b4e_c3) (frag := salto_art_bc8a24df999f4b4e_f3) (n := 67) (by decide +kernel) rfl (by decide)
private theorem salto_art_bc8a24df999f4b4e_fim : BrLaw.Evidencia.finalizarScan salto_art_bc8a24df999f4b4e_s3 = some (.cabecalho .artigo 600 false, false) := by decide +kernel
theorem salto_art_bc8a24df999f4b4e : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_bc8a24df999f4b4e_evidencia .artigo 100 600 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_bc8a24df999f4b4e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_bc8a24df999f4b4e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_bc8a24df999f4b4e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_bc8a24df999f4b4e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_bc8a24df999f4b4e_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_bc8a24df999f4b4e_fim (by decide +kernel)

end BrLaw.Achados.Ido
