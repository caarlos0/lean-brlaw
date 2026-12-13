import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3444/2025 | verificada_no_kernel | Salto na numeração de alíneas em Art. 12, § 4º, inciso I: j) seguida de l)
private def salto_ali_12cc3a0587cb63e5_c0 : String := "j) Utilização e manutenção de Servidores e serviços com MIKROTIK: Firewall de \nproteção, redirecionamentos, Garantia de serviços de alta disponibilidade, controle \n"
private def salto_ali_12cc3a0587cb63e5_c1 : String := "de banda, restrições de acesso, bloqueio, liberação e limitação de acesso a conteúdo \nnão autorizados, roteamento proteção dos ips válidos da operadora, \n"
private def salto_ali_12cc3a0587cb63e5_c2 : String := "redirecionamento de portas e serviços com suas proteções e restrições, integração \nde redes. \nl) Manutenção de rede WIFI com autenticação de usuários individuais, controle de "
def salto_ali_12cc3a0587cb63e5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-01-16;3444", sourceId := 698, snapshot := "txt/698.txt", sha256 := "8209db7de0050e27b97e877b26b3640ff860c142c459b5080c0194630fcd9363", trechoExato := "", inicio := 21323, fim := 21816, linhaInicio := 416, linhaFim := 422, ponteiroJson := "", trechoPartes := [salto_ali_12cc3a0587cb63e5_c0, salto_ali_12cc3a0587cb63e5_c1, salto_ali_12cc3a0587cb63e5_c2] }
private def salto_ali_12cc3a0587cb63e5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 164, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_12cc3a0587cb63e5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_ali_12cc3a0587cb63e5_c0 = some (salto_ali_12cc3a0587cb63e5_s0, [(.cabecalho .alinea 1000 false, false), (.texto, false)]) := by decide +kernel
private def salto_ali_12cc3a0587cb63e5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 318, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem salto_ali_12cc3a0587cb63e5_p1 : BrLaw.Evidencia.escanearParte salto_ali_12cc3a0587cb63e5_s0 salto_ali_12cc3a0587cb63e5_c1 = some (salto_ali_12cc3a0587cb63e5_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_ali_12cc3a0587cb63e5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 117, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 225, Char.ofNat 117, Char.ofNat 115, Char.ofNat 117, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 73, Char.ofNat 70, Char.ofNat 73, Char.ofNat 87, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 101, Char.ofNat 116, Char.ofNat 117, Char.ofNat 110, Char.ofNat 97, Char.ofNat 77, Char.ofNat 32, Char.ofNat 41, Char.ofNat 108]], charCount := 493, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_ali_12cc3a0587cb63e5_p2 : BrLaw.Evidencia.escanearParte salto_ali_12cc3a0587cb63e5_s1 salto_ali_12cc3a0587cb63e5_c2 = some (salto_ali_12cc3a0587cb63e5_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_ali_12cc3a0587cb63e5_fim : BrLaw.Evidencia.finalizarScan salto_ali_12cc3a0587cb63e5_s2 = some (.cabecalho .alinea 1200 false, false) := by decide +kernel
theorem salto_ali_12cc3a0587cb63e5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_12cc3a0587cb63e5_evidencia .alinea 1000 1200 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_12cc3a0587cb63e5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_12cc3a0587cb63e5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_ali_12cc3a0587cb63e5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_ali_12cc3a0587cb63e5_s2))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_ali_12cc3a0587cb63e5_fim (by decide +kernel)

-- LO 3633/2026 | verificada_no_kernel | Salto na numeração de alíneas em Art. 7, § 3º, inciso I: e) seguida de g)
def salto_ali_23b1e5b705108cf5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-08;3633", sourceId := 910, snapshot := "txt/910.txt", sha256 := "20b1efe7d0c8c8137796dbed570786c7d691943cfa23094334686b9ce36dd403", trechoExato := "e)\n0\ng)", inicio := 16919, fim := 16926, linhaInicio := 310, linhaFim := 312, ponteiroJson := "" }
theorem salto_ali_23b1e5b705108cf5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_23b1e5b705108cf5_evidencia .alinea 500 700 := by decide +kernel

-- LO 3469/2025 | verificada_no_kernel | Salto na numeração de alíneas em Art. 10, § 2º, inciso I: e) seguida de g)
def salto_ali_2b7e9c4f3fe51fad_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-04-08;3469", sourceId := 728, snapshot := "txt/728.txt", sha256 := "b56b3838b7a88b556f42563caccf8032bf096db46206dfe9fda0dbe9b2e17931", trechoExato := "e)\n0\ng)", inicio := 17538, fim := 17545, linhaInicio := 320, linhaFim := 322, ponteiroJson := "" }
theorem salto_ali_2b7e9c4f3fe51fad : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_2b7e9c4f3fe51fad_evidencia .alinea 500 700 := by decide +kernel

-- LO 3633/2026 | verificada_no_kernel | Salto na numeração de alíneas em Art. 8, inciso III: e) seguida de g)
def salto_ali_3e9780579ba42e7e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-08;3633", sourceId := 910, snapshot := "txt/910.txt", sha256 := "20b1efe7d0c8c8137796dbed570786c7d691943cfa23094334686b9ce36dd403", trechoExato := "e)\n0\ng)", inicio := 21255, fim := 21262, linhaInicio := 393, linhaFim := 395, ponteiroJson := "" }
theorem salto_ali_3e9780579ba42e7e : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_3e9780579ba42e7e_evidencia .alinea 500 700 := by decide +kernel

-- LO 3579/2025 | verificada_no_kernel | Salto na numeração de alíneas em Art. 3, inciso V: e) seguida de g)
def salto_ali_82bb818a5edf1905_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-12-09;3579", sourceId := 839, snapshot := "txt/839.txt", sha256 := "defa9fbc64b154afb4e7bc2d795a35a0a989210663680698a361c0d083479644", trechoExato := "e)\n0\ng)", inicio := 9138, fim := 9145, linhaInicio := 164, linhaFim := 166, ponteiroJson := "" }
theorem salto_ali_82bb818a5edf1905 : BrLaw.Evidencia.SaltoExtraidoConfere salto_ali_82bb818a5edf1905_evidencia .alinea 500 700 := by decide +kernel

end BrLaw.Achados.Ero
