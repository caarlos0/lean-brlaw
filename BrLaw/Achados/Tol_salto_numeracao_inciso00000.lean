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

-- LO 127/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 9, parágrafo único: II seguido de IV
def salto_inc_5d48686b3f084aff_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-12-12;127", sourceId := 1120, snapshot := "txt/1120.txt", sha256 := "fa53d74484c2e9d94b38c3d80ec07effb4b1d2d836d74fc68cebeab4537a9765", trechoExato := "II - ao cálculo dos índices atribuídos;\n\nHI - ao valor da contribuição;\n\nIV - ao número de prestações.", inicio := 6354, fim := 6456, linhaInicio := 135, linhaFim := 139, ponteiroJson := "" }
theorem salto_inc_5d48686b3f084aff : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5d48686b3f084aff_evidencia .inciso 200 400 := by decide +kernel

-- LO 73/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: VII seguido de IX
def salto_inc_5d8c1ed96aebf6e8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-08-30;73", sourceId := 1084, snapshot := "txt/1084.txt", sha256 := "ce1dcd0753187c504948cee541740e2d535d7b3d3f4c0309e0b4f43d2cff0611", trechoExato := "VII - o Anexo de Riscos Fiscais;\n\nIX - as disposições gerais.", inicio := 1404, fim := 1465, linhaInicio := 44, linhaFim := 46, ponteiroJson := "" }
theorem salto_inc_5d8c1ed96aebf6e8 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_5d8c1ed96aebf6e8_evidencia .inciso 700 900 := by decide +kernel

-- LO 2485/2022 | verificada_no_kernel | Salto na numeração de incisos em Art. 2, parágrafo único: II seguido de IV
def salto_inc_72ba62bd7b75d8ec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-09-05;2485", sourceId := 2326, snapshot := "txt/2326.txt", sha256 := "946f7995f4968a731f37d5a3132d4243391fe919b8ae1c6d39fe80f8aedbab98", trechoExato := "II - de mais 100 (cem) de Professor IT20;\n\nIV - de mais 10 (dez) de Professor IT20 Bilíngue de Apoio;", inicio := 1072, fim := 1173, linhaInicio := 30, linhaFim := 32, ponteiroJson := "" }
theorem salto_inc_72ba62bd7b75d8ec : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_72ba62bd7b75d8ec_evidencia .inciso 200 400 := by decide +kernel

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de incisos em Art. 22: II seguido de IV
private def salto_inc_740d55bb97e99b48_c0 : String := "II — fortalecimento da Rede de Atenção à Saúde da população no Município,\ntendo como ordenadora do cuidado a Atenção Básica;\n\n"
private def salto_inc_740d55bb97e99b48_c1 : String := "NI — ampliação da cobertura da Atenção Básica através da implantação de\nnovas equipes de Estratégia Saúde da Família;\n\nE, MUNICÍPIO DE TOLEDO\nJus /s Estado do Paraná\n\n"
private def salto_inc_740d55bb97e99b48_c2 : String := "IV — fortalecimento do Sistema Público Municipal de Saúde, através da"
def salto_inc_740d55bb97e99b48_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "", inicio := 16903, fim := 17265, linhaInicio := 439, linhaFim := 448, ponteiroJson := "", trechoPartes := [salto_inc_740d55bb97e99b48_c0, salto_inc_740d55bb97e99b48_c1, salto_inc_740d55bb97e99b48_c2] }
private def salto_inc_740d55bb97e99b48_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 126, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_740d55bb97e99b48_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_740d55bb97e99b48_c0 = some (salto_inc_740d55bb97e99b48_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_740d55bb97e99b48_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 293, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_740d55bb97e99b48_p1 : BrLaw.Evidencia.escanearParte salto_inc_740d55bb97e99b48_s0 salto_inc_740d55bb97e99b48_c1 = some (salto_inc_740d55bb97e99b48_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_740d55bb97e99b48_f2 : List Char := [Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 233, Char.ofNat 118, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 101, Char.ofNat 100, Char.ofNat 250, Char.ofNat 97, Char.ofNat 83, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 101, Char.ofNat 116, Char.ofNat 115, Char.ofNat 105, Char.ofNat 83, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]
private def salto_inc_740d55bb97e99b48_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_740d55bb97e99b48_f2 :: salto_inc_740d55bb97e99b48_s1.curFragsRev, charCount := 362, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_740d55bb97e99b48_p2 : BrLaw.Evidencia.escanearParte salto_inc_740d55bb97e99b48_s1 salto_inc_740d55bb97e99b48_c2 = some (salto_inc_740d55bb97e99b48_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_740d55bb97e99b48_s1) (p := salto_inc_740d55bb97e99b48_c2) (frag := salto_inc_740d55bb97e99b48_f2) (n := 69) (by decide +kernel) rfl (by decide)
private theorem salto_inc_740d55bb97e99b48_fim : BrLaw.Evidencia.finalizarScan salto_inc_740d55bb97e99b48_s2 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_740d55bb97e99b48 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_740d55bb97e99b48_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_740d55bb97e99b48_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_740d55bb97e99b48_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_740d55bb97e99b48_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_740d55bb97e99b48_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_740d55bb97e99b48_fim (by decide +kernel)

end BrLaw.Achados.Tol
