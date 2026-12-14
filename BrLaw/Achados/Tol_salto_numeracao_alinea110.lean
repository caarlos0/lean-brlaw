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

-- LO 2344/2021 | verificada_no_kernel | Salto na numeração de alíneas em Art. 6, inciso VII: h) seguida de j)
private def salto_ali_75df8c73fa526701_c0 : String := "h) promover a valorização dos servidores públicos municipais de Toledo;\n\n1) viabilizar atendimentos nas áreas de saúde para os servidores;\n\n"
private def salto_ali_75df8c73fa526701_c1 : String := "j) promover a capacitação e a qualificação dos servidores públicos"
def salto_ali_75df8c73fa526701_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-15;2344", sourceId := 1748, snapshot := "txt/1748.txt", sha256 := "a40058af727834f42cabe77578b5cbdc01bb0a3ed12f6ac7fae0f297ca4f29b2", trechoExato := "", inicio := 34689, fim := 34895, linhaInicio := 1054, linhaFim := 1058, ponteiroJson := "", trechoPartes := [salto_ali_75df8c73fa526701_c0, salto_ali_75df8c73fa526701_c1] }
private def salto_ali_75df8c73fa526701_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 140, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_75df8c73fa526701_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_75df8c73fa526701_c0 = some (salto_ali_75df8c73fa526701_s0, [(.cabecalho .alinea 800 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_75df8c73fa526701_f1 : List Char := [Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 112, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 41, Char.ofNat 106]
private def salto_ali_75df8c73fa526701_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_ali_75df8c73fa526701_f1 :: salto_ali_75df8c73fa526701_s0.curFragsRev, charCount := 206, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_75df8c73fa526701_p1 : BrLaw.Evidencia.escanearParte salto_ali_75df8c73fa526701_s0 salto_ali_75df8c73fa526701_c1 = some (salto_ali_75df8c73fa526701_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_ali_75df8c73fa526701_s0) (p := salto_ali_75df8c73fa526701_c1) (frag := salto_ali_75df8c73fa526701_f1) (n := 66) (by decide +kernel) rfl (by decide)
private theorem salto_ali_75df8c73fa526701_fim : BrLaw.Evidencia.finalizarScan salto_ali_75df8c73fa526701_s1 = some (.cabecalho .alinea 1000 false, false) := by decide +kernel
theorem salto_ali_75df8c73fa526701 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_75df8c73fa526701_evidencia .alinea 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_75df8c73fa526701_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_75df8c73fa526701_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_75df8c73fa526701_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_75df8c73fa526701_fim (by decide +kernel)

-- LO 2344/2021 | verificada_no_kernel | Salto na numeração de alíneas em Art. 6, inciso XVII: k) seguida de m)
private def salto_ali_80082f0a09f54ffa_c0 : String := "k) implantar, manter e operar sistema de estacionamento rotativo pago nas\nvias;\n\n1) arrecadar valores provenientes de estada e remoção de veículos e objetos e\n"
private def salto_ali_80082f0a09f54ffa_c1 : String := "de escolta de veículos de cargas superdimensionadas ou perigosas;\n\nm) credenciar os serviços de escolta, fiscalizar e adotar medidas de segurança"
def salto_ali_80082f0a09f54ffa_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-15;2344", sourceId := 1748, snapshot := "txt/1748.txt", sha256 := "a40058af727834f42cabe77578b5cbdc01bb0a3ed12f6ac7fae0f297ca4f29b2", trechoExato := "", inicio := 52565, fim := 52869, linhaInicio := 1515, linhaFim := 1521, ponteiroJson := "", trechoPartes := [salto_ali_80082f0a09f54ffa_c0, salto_ali_80082f0a09f54ffa_c1] }
private def salto_ali_80082f0a09f54ffa_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem salto_ali_80082f0a09f54ffa_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_80082f0a09f54ffa_c0 = some (salto_ali_80082f0a09f54ffa_s0, [(.cabecalho .alinea 1100 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_80082f0a09f54ffa_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 115, Char.ofNat 105, Char.ofNat 102, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 116, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 231, Char.ofNat 105, Char.ofNat 118, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 32, Char.ofNat 41, Char.ofNat 109]], charCount := 304, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_80082f0a09f54ffa_p1 : BrLaw.Evidencia.escanearParte salto_ali_80082f0a09f54ffa_s0 salto_ali_80082f0a09f54ffa_c1 = some (salto_ali_80082f0a09f54ffa_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_ali_80082f0a09f54ffa_fim : BrLaw.Evidencia.finalizarScan salto_ali_80082f0a09f54ffa_s1 = some (.cabecalho .alinea 1300 false, false) := by decide +kernel
theorem salto_ali_80082f0a09f54ffa : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_80082f0a09f54ffa_evidencia .alinea 1100 1300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_80082f0a09f54ffa_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_80082f0a09f54ffa_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_80082f0a09f54ffa_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_80082f0a09f54ffa_fim (by decide +kernel)

-- LC 20/2016 | verificada_no_kernel | Salto na numeração de alíneas em Art. 53, inciso I: i) seguida de k)
def salto_ali_8b832cdefd6aa103_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei.complementar:2016-09-16;20", sourceId := 896, snapshot := "txt/896.txt", sha256 := "b7dcbbe6f58e386b4864525fd4cfaff0667c5eb8fd9fffaadbbf84364bbd8bc6", trechoExato := "i) código de obras e edificações;\n\n)) código de posturas;\n\nk) planos de desenvolvimento econômico e social;", inicio := 45360, fim := 45467, linhaInicio := 1148, linhaFim := 1152, ponteiroJson := "" }
theorem salto_ali_8b832cdefd6aa103 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_8b832cdefd6aa103_evidencia .alinea 900 1100 := by decide +kernel

-- LO 2344/2021 | verificada_no_kernel | Salto na numeração de alíneas em Art. 6, inciso I: k) seguida de m)
private def salto_ali_a78274f5b8290a65_c0 : String := "k) manter o serviço fotográfico do Município;\n\n1) promover a publicação de atos oficiais do Município, nos termos da Lei\nOrgânica;\n\n"
private def salto_ali_a78274f5b8290a65_c1 : String := "m) executar outras atividades, no setor de comunicação social, que lhe forem"
def salto_ali_a78274f5b8290a65_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-15;2344", sourceId := 1748, snapshot := "txt/1748.txt", sha256 := "a40058af727834f42cabe77578b5cbdc01bb0a3ed12f6ac7fae0f297ca4f29b2", trechoExato := "", inicio := 18336, fim := 18544, linhaInicio := 665, linhaFim := 670, ponteiroJson := "", trechoPartes := [salto_ali_a78274f5b8290a65_c0, salto_ali_a78274f5b8290a65_c1] }
private def salto_ali_a78274f5b8290a65_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 132, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_a78274f5b8290a65_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_a78274f5b8290a65_c0 = some (salto_ali_a78274f5b8290a65_s0, [(.cabecalho .alinea 1100 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_a78274f5b8290a65_f1 : List Char := [Char.ofNat 109, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 32, Char.ofNat 101, Char.ofNat 104, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 41, Char.ofNat 109]
private def salto_ali_a78274f5b8290a65_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_ali_a78274f5b8290a65_f1 :: salto_ali_a78274f5b8290a65_s0.curFragsRev, charCount := 208, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_a78274f5b8290a65_p1 : BrLaw.Evidencia.escanearParte salto_ali_a78274f5b8290a65_s0 salto_ali_a78274f5b8290a65_c1 = some (salto_ali_a78274f5b8290a65_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_ali_a78274f5b8290a65_s0) (p := salto_ali_a78274f5b8290a65_c1) (frag := salto_ali_a78274f5b8290a65_f1) (n := 76) (by decide +kernel) rfl (by decide)
private theorem salto_ali_a78274f5b8290a65_fim : BrLaw.Evidencia.finalizarScan salto_ali_a78274f5b8290a65_s1 = some (.cabecalho .alinea 1300 false, false) := by decide +kernel
theorem salto_ali_a78274f5b8290a65 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_a78274f5b8290a65_evidencia .alinea 1100 1300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_a78274f5b8290a65_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_a78274f5b8290a65_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_a78274f5b8290a65_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_a78274f5b8290a65_fim (by decide +kernel)

end BrLaw.Achados.Tol
