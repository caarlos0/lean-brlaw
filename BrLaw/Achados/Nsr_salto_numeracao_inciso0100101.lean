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

-- LO 2156/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 17: III seguido de V
private def salto_inc_8596509df5b30edf_c0 : String := "III- Secretaria Geral;\n\n\n\n\n                   Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_8596509df5b30edf_c1 : String := "                 www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001 -09\n\x0c                 IV- Comissões Permanentes;\n"
private def salto_inc_8596509df5b30edf_c2 : String := "                 V- Comissões Transitórias."
def salto_inc_8596509df5b30edf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-03-23;2156", sourceId := 75389525, snapshot := "txt/75389525.txt", sha256 := "0aa26d178e9e593313e3f97fd6973d0cf96ab32d6bbbc1ad59da8349d6b6b50f", trechoExato := "", inicio := 15820, fim := 16154, linhaInicio := 230, linhaFim := 238, ponteiroJson := "", trechoPartes := [salto_inc_8596509df5b30edf_c0, salto_inc_8596509df5b30edf_c1, salto_inc_8596509df5b30edf_c2] }
private def salto_inc_8596509df5b30edf_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 135, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8596509df5b30edf_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_8596509df5b30edf_c0 = some (salto_inc_8596509df5b30edf_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8596509df5b30edf_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 291, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8596509df5b30edf_p1 : BrLaw.Evidencia.escanearParte salto_inc_8596509df5b30edf_s0 salto_inc_8596509df5b30edf_c1 = some (salto_inc_8596509df5b30edf_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_8596509df5b30edf_f2 : List Char := [Char.ofNat 46, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 243, Char.ofNat 116, Char.ofNat 105, Char.ofNat 115, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 84, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 115, Char.ofNat 115, Char.ofNat 105, Char.ofNat 109, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 45, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def salto_inc_8596509df5b30edf_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_inc_8596509df5b30edf_f2 :: salto_inc_8596509df5b30edf_s1.curFragsRev, charCount := 334, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_8596509df5b30edf_p2 : BrLaw.Evidencia.escanearParte salto_inc_8596509df5b30edf_s1 salto_inc_8596509df5b30edf_c2 = some (salto_inc_8596509df5b30edf_s2, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_inc_8596509df5b30edf_s1) (p := salto_inc_8596509df5b30edf_c2) (frag := salto_inc_8596509df5b30edf_f2) (n := 43) (by decide +kernel) rfl (by decide)
private theorem salto_inc_8596509df5b30edf_fim : BrLaw.Evidencia.finalizarScan salto_inc_8596509df5b30edf_s2 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_8596509df5b30edf : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_8596509df5b30edf_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8596509df5b30edf_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8596509df5b30edf_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_8596509df5b30edf_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_8596509df5b30edf_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_8596509df5b30edf_fim (by decide +kernel)

-- LO 1656/2014 | verificada_no_kernel | Salto na numeração de incisos em Art. 9: III seguido de V
private def salto_inc_ecdcb78e266db33b_c0 : String := "III – será utilizada preferencialmente uma mesma espécie de árvore em\num mesmo lado da via pública, obedecendo aos critérios técnicos e a existência ou não\n"
private def salto_inc_ecdcb78e266db33b_c1 : String := "de eletrificação na via;\n       Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_ecdcb78e266db33b_c2 : String := "     www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n"
private def salto_inc_ecdcb78e266db33b_c3 : String := "\x0c              IV – nos passeios totalmente pavimentados deverá existir uma área livre\nde pavimentação ao redor das árvores, destinada à infiltração de águas pluviais,\n"
private def salto_inc_ecdcb78e266db33b_c4 : String := "formando um quadrado com, pelo menos, 0,30 m (trinta centímetros) além dos limites\nda árvore, observado o mínimo de 1,20m x 1,20 m (um metro e vinte por um metro e\n"
private def salto_inc_ecdcb78e266db33b_c5 : String := "vinte centímetros), conforme o inciso VI, do Art. 99, da Lei Complementar nº 07/2008;\n              V – aquele que executar a arborização deverá prover a proteção para as"
def salto_inc_ecdcb78e266db33b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2014-07-15;1656", sourceId := 1269684211, snapshot := "txt/1269684211.txt", sha256 := "b55d54dfd32e31b7e4474b5fce3a047154b2365d305fb66a05d5f7d42cdf2222", trechoExato := "", inicio := 5430, fim := 6310, linhaInicio := 95, linhaFim := 105, ponteiroJson := "", trechoPartes := [salto_inc_ecdcb78e266db33b_c0, salto_inc_ecdcb78e266db33b_c1, salto_inc_ecdcb78e266db33b_c2, salto_inc_ecdcb78e266db33b_c3, salto_inc_ecdcb78e266db33b_c4, salto_inc_ecdcb78e266db33b_c5] }
private def salto_inc_ecdcb78e266db33b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 156, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecdcb78e266db33b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_ecdcb78e266db33b_c0 = some (salto_inc_ecdcb78e266db33b_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ecdcb78e266db33b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 278, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecdcb78e266db33b_p1 : BrLaw.Evidencia.escanearParte salto_inc_ecdcb78e266db33b_s0 salto_inc_ecdcb78e266db33b_c1 = some (salto_inc_ecdcb78e266db33b_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ecdcb78e266db33b_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 378, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecdcb78e266db33b_p2 : BrLaw.Evidencia.escanearParte salto_inc_ecdcb78e266db33b_s1 salto_inc_ecdcb78e266db33b_c2 = some (salto_inc_ecdcb78e266db33b_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_ecdcb78e266db33b_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 546, lineCount := 7, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_ecdcb78e266db33b_p3 : BrLaw.Evidencia.escanearParte salto_inc_ecdcb78e266db33b_s2 salto_inc_ecdcb78e266db33b_c3 = some (salto_inc_ecdcb78e266db33b_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ecdcb78e266db33b_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 710, lineCount := 9, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_ecdcb78e266db33b_p4 : BrLaw.Evidencia.escanearParte salto_inc_ecdcb78e266db33b_s3 salto_inc_ecdcb78e266db33b_c4 = some (salto_inc_ecdcb78e266db33b_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_ecdcb78e266db33b_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 225, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 98, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 97, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 880, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_ecdcb78e266db33b_p5 : BrLaw.Evidencia.escanearParte salto_inc_ecdcb78e266db33b_s4 salto_inc_ecdcb78e266db33b_c5 = some (salto_inc_ecdcb78e266db33b_s5, [(.texto, false)]) := by decide +kernel
private theorem salto_inc_ecdcb78e266db33b_fim : BrLaw.Evidencia.finalizarScan salto_inc_ecdcb78e266db33b_s5 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_ecdcb78e266db33b : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_ecdcb78e266db33b_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecdcb78e266db33b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecdcb78e266db33b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecdcb78e266db33b_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecdcb78e266db33b_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecdcb78e266db33b_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_ecdcb78e266db33b_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_ecdcb78e266db33b_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_ecdcb78e266db33b_fim (by decide +kernel)

end BrLaw.Achados.Nsr
