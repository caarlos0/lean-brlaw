import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1363/2015 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: IV seguido de VII
private def salto_inc_db97e62da2044d37_c0 : String := "IV - administrar e normatizar a implantação dos programas de incentivo ao\nRua Dr. Oswaldo Cruz, 555 - Fone/Fax (45) 3256-8000 - CEP 85.998-000 - Mercedes - PRo\n"
private def salto_inc_db97e62da2044d37_c1 : String := "e-mail: mercedes@mercedes.pr.gov.br - CNPJ 95.719.373/0001-23\nwww.mercedes.pr.gov.br\nMunicipio de Mercedes\nEstado do Parana\n"
private def salto_inc_db97e62da2044d37_c2 : String := "desenvolvimento industrial, agroindustrial e de apoio as microempresas e\nempresas de pequeno porte;\nVII - implantar projetos de incubadora agroambiental, industriais e"
def salto_inc_db97e62da2044d37_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2015-07-08;1363", sourceId := 487593024916, snapshot := "txt/487593024916.txt", sha256 := "b656c60448561a98c1b65bda3a1672fd44f188d695671199bfdac173bdc4d42d", trechoExato := "", inicio := 1601, fim := 2052, linhaInicio := 46, linhaFim := 54, ponteiroJson := "", trechoPartes := [salto_inc_db97e62da2044d37_c0, salto_inc_db97e62da2044d37_c1, salto_inc_db97e62da2044d37_c2] }
private def salto_inc_db97e62da2044d37_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 160, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_db97e62da2044d37_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_db97e62da2044d37_c0 = some (salto_inc_db97e62da2044d37_s0, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_db97e62da2044d37_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 284, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_db97e62da2044d37_p1 : BrLaw.Evidencia.escanearParte salto_inc_db97e62da2044d37_s0 salto_inc_db97e62da2044d37_c1 = some (salto_inc_db97e62da2044d37_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_db97e62da2044d37_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 117, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 105, Char.ofNat 98, Char.ofNat 109, Char.ofNat 97, Char.ofNat 111, Char.ofNat 114, Char.ofNat 103, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 98, Char.ofNat 117, Char.ofNat 99, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 451, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_db97e62da2044d37_p2 : BrLaw.Evidencia.escanearParte salto_inc_db97e62da2044d37_s1 salto_inc_db97e62da2044d37_c2 = some (salto_inc_db97e62da2044d37_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_db97e62da2044d37_fim : BrLaw.Evidencia.finalizarScan salto_inc_db97e62da2044d37_s2 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem salto_inc_db97e62da2044d37 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_db97e62da2044d37_evidencia .inciso 400 700 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_db97e62da2044d37_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_db97e62da2044d37_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_db97e62da2044d37_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_db97e62da2044d37_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_db97e62da2044d37_fim (by decide +kernel)

end BrLaw.Achados.Mer
