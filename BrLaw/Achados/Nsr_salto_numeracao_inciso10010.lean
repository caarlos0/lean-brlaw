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

-- LO 2187/2023 | verificada_no_kernel | Salto na numeração de incisos em Art. 15: VI seguido de VIII
private def salto_inc_02c4b286f2df5738_c0 : String := "VI - implantar e implementar a estrutura prevista no Artigo 6º desta lei;\n\n              Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n"
private def salto_inc_02c4b286f2df5738_c1 : String := "            www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001-09\n\n\n"
private def salto_inc_02c4b286f2df5738_c2 : String := "                                                                                                             7\n"
private def salto_inc_02c4b286f2df5738_c3 : String := "\x0c             VII - cofinanciar e implementar o aprimoramento da gestão e dos serviços,\nprogramas e projetos de Assistência Social, em âmbito Municipal;\n\n               VIII - realizar:"
def salto_inc_02c4b286f2df5738_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-09-05;2187", sourceId := 914634997, snapshot := "txt/914634997.txt", sha256 := "c065dff8b996d15b1e02e27ea24ef31d90fc91996f1075343edb67a6a9e0341a", trechoExato := "", inicio := 19595, fim := 20179, linhaInicio := 346, linhaFim := 356, ponteiroJson := "", trechoPartes := [salto_inc_02c4b286f2df5738_c0, salto_inc_02c4b286f2df5738_c1, salto_inc_02c4b286f2df5738_c2, salto_inc_02c4b286f2df5738_c3] }
private def salto_inc_02c4b286f2df5738_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_02c4b286f2df5738_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_02c4b286f2df5738_c0 = some (salto_inc_02c4b286f2df5738_s0, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_02c4b286f2df5738_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 288, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_02c4b286f2df5738_p1 : BrLaw.Evidencia.escanearParte salto_inc_02c4b286f2df5738_s0 salto_inc_02c4b286f2df5738_c1 = some (salto_inc_02c4b286f2df5738_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_02c4b286f2df5738_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 399, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_02c4b286f2df5738_p2 : BrLaw.Evidencia.escanearParte salto_inc_02c4b286f2df5738_s1 salto_inc_02c4b286f2df5738_c2 = some (salto_inc_02c4b286f2df5738_s2, [(.texto, false)]) := by decide +kernel
private def salto_inc_02c4b286f2df5738_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 584, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_02c4b286f2df5738_p3 : BrLaw.Evidencia.escanearParte salto_inc_02c4b286f2df5738_s2 salto_inc_02c4b286f2df5738_c3 = some (salto_inc_02c4b286f2df5738_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_02c4b286f2df5738_fim : BrLaw.Evidencia.finalizarScan salto_inc_02c4b286f2df5738_s3 = some (.cabecalho .inciso 800 false, false) := by decide +kernel
theorem salto_inc_02c4b286f2df5738 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_02c4b286f2df5738_evidencia .inciso 600 800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_02c4b286f2df5738_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_02c4b286f2df5738_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_02c4b286f2df5738_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_02c4b286f2df5738_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_02c4b286f2df5738_s3)))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_02c4b286f2df5738_fim (by decide +kernel)

-- LO 2282/2025 | verificada_no_kernel | Salto na numeração de incisos em Art. 25: III seguido de V
private def salto_inc_616fa133ae53effb_c0 : String := "III – Redução do número de estagiários contratados;\n\n        Avenida Tucunduva, 833 • CEP: 85930-503 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n"
private def salto_inc_616fa133ae53effb_c1 : String := "      www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09\n"
private def salto_inc_616fa133ae53effb_c2 : String := "\x0c                           IV – Redução das despesas com serviços de energia, telefone e\nágua;\n                           V – Redução dos custos de manutenção dos veículos"
def salto_inc_616fa133ae53effb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-09-16;2282", sourceId := 1155259776, snapshot := "txt/1155259776.txt", sha256 := "588016f18f5677ceaec52d6a24648f1bd9955f766285ef26f3f652a6453aac75", trechoExato := "", inicio := 20431, fim := 20852, linhaInicio := 394, linhaFim := 400, ponteiroJson := "", trechoPartes := [salto_inc_616fa133ae53effb_c0, salto_inc_616fa133ae53effb_c1, salto_inc_616fa133ae53effb_c2] }
private def salto_inc_616fa133ae53effb_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 150, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_616fa133ae53effb_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_616fa133ae53effb_c0 = some (salto_inc_616fa133ae53effb_s0, [(.cabecalho .inciso 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_616fa133ae53effb_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 249, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_616fa133ae53effb_p1 : BrLaw.Evidencia.escanearParte salto_inc_616fa133ae53effb_s0 salto_inc_616fa133ae53effb_c1 = some (salto_inc_616fa133ae53effb_s1, [(.texto, false)]) := by decide +kernel
private def salto_inc_616fa133ae53effb_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 115, Char.ofNat 111, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 237, Char.ofNat 101, Char.ofNat 118, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 117, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 115, Char.ofNat 117, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 100, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 8211, Char.ofNat 32, Char.ofNat 86, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 421, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_616fa133ae53effb_p2 : BrLaw.Evidencia.escanearParte salto_inc_616fa133ae53effb_s1 salto_inc_616fa133ae53effb_c2 = some (salto_inc_616fa133ae53effb_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_616fa133ae53effb_fim : BrLaw.Evidencia.finalizarScan salto_inc_616fa133ae53effb_s2 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem salto_inc_616fa133ae53effb : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_616fa133ae53effb_evidencia .inciso 300 500 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_616fa133ae53effb_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_616fa133ae53effb_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_616fa133ae53effb_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_616fa133ae53effb_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_616fa133ae53effb_fim (by decide +kernel)

end BrLaw.Achados.Nsr
