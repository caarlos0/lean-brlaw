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

-- DEC 144/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: III seguido de V
private def salto_inc_1eaa78dcd9ad9dee_c0 : String := "III - Representantes do Pré-Escolar Vivendo a Infância:\n     a)       Eloni Teresinha Grando; e\n     b)       Clarice Gambatto.\n     IV-Representantes do Pré-Escolar Pequeno Polegar:\n"
private def salto_inc_1eaa78dcd9ad9dee_c1 : String := "     a)       Marclei Wandscher.\n     V- Representantes do EMEI Criança Feliz:"
def salto_inc_1eaa78dcd9ad9dee_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2025-09-29;144", sourceId := 7619637, snapshot := "txt/7619637.txt", sha256 := "993a578ccbc352f0a4c83edaa082eeec1cca64e5266bd0c9ac67a407a956a303", trechoExato := "", inicio := 1587, fim := 1848, linhaInicio := 34, linhaFim := 39, ponteiroJson := "", trechoPartes := [salto_inc_1eaa78dcd9ad9dee_c0, salto_inc_1eaa78dcd9ad9dee_c1] }
private def salto_inc_1eaa78dcd9ad9dee_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 183, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1eaa78dcd9ad9dee_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_1eaa78dcd9ad9dee_c0 = some (salto_inc_1eaa78dcd9ad9dee_s0, [(.cabecalho .inciso 300 false, false), (.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_1eaa78dcd9ad9dee_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 101, Char.ofNat 70, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 67, Char.ofNat 32, Char.ofNat 73, Char.ofNat 69, Char.ofNat 77, Char.ofNat 69, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 45, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 261, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_1eaa78dcd9ad9dee_p1 : BrLaw.Evidencia.escanearParte salto_inc_1eaa78dcd9ad9dee_s0 salto_inc_1eaa78dcd9ad9dee_c1 = some (salto_inc_1eaa78dcd9ad9dee_s1, [(.cabecalho .alinea 100 false, false)]) := by decide +kernel
private theorem salto_inc_1eaa78dcd9ad9dee_fim : BrLaw.Evidencia.finalizarScan salto_inc_1eaa78dcd9ad9dee_s1 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_1eaa78dcd9ad9dee : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_1eaa78dcd9ad9dee_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1eaa78dcd9ad9dee_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_1eaa78dcd9ad9dee_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_1eaa78dcd9ad9dee_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_1eaa78dcd9ad9dee_fim (by decide +kernel)

-- DEC 16/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 6: I seguido de III
private def salto_inc_43792aaf4bfc8600_c0 : String := "I - Não possuam débito de qualquer espécie com o Município de Iporã do Oeste;\n\x0cII - Comprovem a condição de agricultor, conforme o art. 2º. da Lei Municipal nº 1.775/2017;\n"
private def salto_inc_43792aaf4bfc8600_c1 : String := "III - Tenham cadastro atualizado junto à unidade conveniada da Fazenda Estadual e senha de acesso ao"
def salto_inc_43792aaf4bfc8600_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-02-04;16", sourceId := 7964326, snapshot := "txt/7964326.txt", sha256 := "970a829f67ad2cc4630fb9ab46cf98d7707b72108ba1e79cc5fec0e1108aa306", trechoExato := "", inicio := 7729, fim := 8001, linhaInicio := 111, linhaFim := 113, ponteiroJson := "", trechoPartes := [salto_inc_43792aaf4bfc8600_c0, salto_inc_43792aaf4bfc8600_c1] }
private def salto_inc_43792aaf4bfc8600_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 172, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_43792aaf4bfc8600_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_43792aaf4bfc8600_c0 = some (salto_inc_43792aaf4bfc8600_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_43792aaf4bfc8600_f1 : List Char := [Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 69, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 122, Char.ofNat 97, Char.ofNat 70, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 105, Char.ofNat 110, Char.ofNat 101, Char.ofNat 118, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 117, Char.ofNat 106, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 109, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 101, Char.ofNat 84, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73]
private def salto_inc_43792aaf4bfc8600_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_43792aaf4bfc8600_f1 :: salto_inc_43792aaf4bfc8600_s0.curFragsRev, charCount := 272, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_43792aaf4bfc8600_p1 : BrLaw.Evidencia.escanearParte salto_inc_43792aaf4bfc8600_s0 salto_inc_43792aaf4bfc8600_c1 = some (salto_inc_43792aaf4bfc8600_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_43792aaf4bfc8600_s0) (p := salto_inc_43792aaf4bfc8600_c1) (frag := salto_inc_43792aaf4bfc8600_f1) (n := 100) (by decide +kernel) rfl (by decide)
private theorem salto_inc_43792aaf4bfc8600_fim : BrLaw.Evidencia.finalizarScan salto_inc_43792aaf4bfc8600_s1 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem salto_inc_43792aaf4bfc8600 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_43792aaf4bfc8600_evidencia .inciso 100 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_43792aaf4bfc8600_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_43792aaf4bfc8600_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_43792aaf4bfc8600_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_43792aaf4bfc8600_fim (by decide +kernel)

-- DEC 140/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
private def salto_inc_78a5791d237974d2_c0 : String := "II – Secretaria Municipal de Saúde\na) Titular: Karin Dettenborn Blatt\nb) Suplente: Izabel Ganzer de Souza\n\x0cIII – Secretaria Municipal de Desenvolvimento Social\n"
private def salto_inc_78a5791d237974d2_c1 : String := "a) Titular: Izabel C. S. Schafer\nb) Suplente: Marília Reck\nIV – Secretaria Municipal de Administração e Finanças"
def salto_inc_78a5791d237974d2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-11-11;140", sourceId := 8905730, snapshot := "txt/8905730.txt", sha256 := "0dab477f36594375950f9f0a6c07d29e6e7c521199026bb1ce52f65455f2c0d9", trechoExato := "", inicio := 2039, fim := 2311, linhaInicio := 37, linhaFim := 43, ponteiroJson := "", trechoPartes := [salto_inc_78a5791d237974d2_c0, salto_inc_78a5791d237974d2_c1] }
private def salto_inc_78a5791d237974d2_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_78a5791d237974d2_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_78a5791d237974d2_c0 = some (salto_inc_78a5791d237974d2_s0, [(.cabecalho .inciso 200 false, false), (.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_78a5791d237974d2_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 110, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 110, Char.ofNat 105, Char.ofNat 109, Char.ofNat 100, Char.ofNat 65, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 272, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_78a5791d237974d2_p1 : BrLaw.Evidencia.escanearParte salto_inc_78a5791d237974d2_s0 salto_inc_78a5791d237974d2_c1 = some (salto_inc_78a5791d237974d2_s1, [(.cabecalho .alinea 100 false, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private theorem salto_inc_78a5791d237974d2_fim : BrLaw.Evidencia.finalizarScan salto_inc_78a5791d237974d2_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_78a5791d237974d2 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_78a5791d237974d2_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_78a5791d237974d2_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_78a5791d237974d2_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_78a5791d237974d2_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_78a5791d237974d2_fim (by decide +kernel)

-- DEC 78/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: IX seguido de XI
def salto_inc_8be884db1e8f4044_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-05-20;78", sourceId := 8347435, snapshot := "txt/8347435.txt", sha256 := "e02595fdafa9e394d656f1ece5060df73ad2caaad6e221b89a71d280f743f1c3", trechoExato := "IX-     Secretaria Municipal de Saúde – Mariane Liane Terezinha Schroeder e Juliane Nitsch;\n\x0cX-      Assistência Social – Fabiane Heiser;\nXI-     Conselho Tutelar – Janete Wuitschick;", inicio := 2133, fim := 2316, linhaInicio := 40, linhaFim := 42, ponteiroJson := "" }
theorem salto_inc_8be884db1e8f4044 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8be884db1e8f4044_evidencia .inciso 900 1100 := by decide +kernel

-- DEC 92/2026 | verificada_no_kernel | Salto na numeração de incisos em Art. 17: II seguido de IV
def salto_inc_ceeead214a91b6af_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-06-22;92", sourceId := 8444803, snapshot := "txt/8444803.txt", sha256 := "e8bc235cf5997be82b1f7db3725ee54fde35aa987599062b24163e003b365bd8", trechoExato := "II — representar o Conselho;\nIV — assinar atas e resoluções;", inicio := 4268, fim := 4328, linhaInicio := 133, linhaFim := 134, ponteiroJson := "" }
theorem salto_inc_ceeead214a91b6af : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ceeead214a91b6af_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Ido
