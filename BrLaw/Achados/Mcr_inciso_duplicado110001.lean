import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LO 5222/2021 | verificada_no_kernel | Inciso duplicado em Art. 2: VII
private def inc_dup_768cb7706e315584_c0 : String := "VII- 01 (um) cargo de Assessor de Gabinete do Vice-Prefeito; N\n(Seguey/FIs.02)\n\n4 a\nwants MUNICÍPIO DE MARECHAL CÂNDIDO RONDON\nNie < y' ESTADO DO PARANÁ\nA,\nEs\n"
private def inc_dup_768cb7706e315584_c1 : String := "(Lei nº 5.222, de 02/02/2021 / Fls.02)\nVII — 10 (dez) cargos de Chefe de Coordenação Regional;"
def inc_dup_768cb7706e315584_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2021-02-02;5222", sourceId := 10239, snapshot := "txt/10239.txt", sha256 := "bc308ca470ff965deb95d71fe3f675ed25d125b64e7adafbdb8d7431c192499d", trechoExato := "", inicio := 1716, fim := 1969, linhaInicio := 37, linhaFim := 46, ponteiroJson := "", trechoPartes := [inc_dup_768cb7706e315584_c0, inc_dup_768cb7706e315584_c1] }
private def inc_dup_768cb7706e315584_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 159, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_768cb7706e315584_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_768cb7706e315584_c0 = some (inc_dup_768cb7706e315584_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_768cb7706e315584_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 108, Char.ofNat 97, Char.ofNat 110, Char.ofNat 111, Char.ofNat 105, Char.ofNat 103, Char.ofNat 101, Char.ofNat 82, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 110, Char.ofNat 101, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 102, Char.ofNat 101, Char.ofNat 104, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 103, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 32, Char.ofNat 41, Char.ofNat 122, Char.ofNat 101, Char.ofNat 100, Char.ofNat 40, Char.ofNat 32, Char.ofNat 48, Char.ofNat 49, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 253, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_768cb7706e315584_p1 : BrLaw.Evidencia.escanearParte inc_dup_768cb7706e315584_s0 inc_dup_768cb7706e315584_c1 = some (inc_dup_768cb7706e315584_s1, [(.texto, false)]) := by decide +kernel
private theorem inc_dup_768cb7706e315584_fim : BrLaw.Evidencia.finalizarScan inc_dup_768cb7706e315584_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_768cb7706e315584 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_768cb7706e315584_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_768cb7706e315584_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_768cb7706e315584_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_768cb7706e315584_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_768cb7706e315584_fim (by decide +kernel)

-- LO 5172/2020 | verificada_no_kernel | Inciso duplicado em Art. 3, § 1º: I
def inc_dup_8288aa29aaf60f0c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-04-14;5172", sourceId := 10017, snapshot := "txt/10017.txt", sha256 := "f4e57be03f839b0ea1652c4af8620c2f451ae496eeedd2f12ec65420b5b9a93c", trechoExato := "I - data e hora da identificação   da infração:\n               I - identificação do proprietário do imóvel;", inicio := 2666, fim := 2773, linhaInicio := 57, linhaFim := 58, ponteiroJson := "" }
theorem inc_dup_8288aa29aaf60f0c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8288aa29aaf60f0c_evidencia .inciso [100] := by decide +kernel

-- LO 4628/2013 | verificada_no_kernel | Inciso duplicado em Art. 10, § 2º-O: V
private def inc_dup_c62e1ad9cc1cf9af_c0 : String := "V - suplementar dotações para atender despesas com pessoal e encargos\nsociais, com amortização e encargos da dívida pública e com sentenças judiciais;\n"
private def inc_dup_c62e1ad9cc1cf9af_c1 : String := "V - suplementar dotações de projetos, atividades e operações especiais"
def inc_dup_c62e1ad9cc1cf9af_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2013-12-19;4628", sourceId := 1673, snapshot := "txt/1673.txt", sha256 := "e2bf282ddff44ffc78e8b9502c9f4fb7b584942e5761e81f509e8e2af8f11f7a", trechoExato := "", inicio := 17482, fim := 17703, linhaInicio := 403, linhaFim := 405, ponteiroJson := "", trechoPartes := [inc_dup_c62e1ad9cc1cf9af_c0, inc_dup_c62e1ad9cc1cf9af_c1] }
private def inc_dup_c62e1ad9cc1cf9af_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 151, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c62e1ad9cc1cf9af_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_c62e1ad9cc1cf9af_c0 = some (inc_dup_c62e1ad9cc1cf9af_s0, [(.cabecalho .inciso 500 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_c62e1ad9cc1cf9af_f1 : List Char := [Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 106, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]
private def inc_dup_c62e1ad9cc1cf9af_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_c62e1ad9cc1cf9af_f1 :: inc_dup_c62e1ad9cc1cf9af_s0.curFragsRev, charCount := 221, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c62e1ad9cc1cf9af_p1 : BrLaw.Evidencia.escanearParte inc_dup_c62e1ad9cc1cf9af_s0 inc_dup_c62e1ad9cc1cf9af_c1 = some (inc_dup_c62e1ad9cc1cf9af_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_c62e1ad9cc1cf9af_s0) (p := inc_dup_c62e1ad9cc1cf9af_c1) (frag := inc_dup_c62e1ad9cc1cf9af_f1) (n := 70) (by decide +kernel) rfl (by decide)
private theorem inc_dup_c62e1ad9cc1cf9af_fim : BrLaw.Evidencia.finalizarScan inc_dup_c62e1ad9cc1cf9af_s1 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem inc_dup_c62e1ad9cc1cf9af : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c62e1ad9cc1cf9af_evidencia .inciso [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c62e1ad9cc1cf9af_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c62e1ad9cc1cf9af_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_c62e1ad9cc1cf9af_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_c62e1ad9cc1cf9af_fim (by decide +kernel)

-- LO 4939/2017 | verificada_no_kernel | Inciso duplicado em Art. 5: II
private def inc_dup_fcf2e7e4d4221c32_c0 : String := "II - evitar a utilização de água potável onde seja possível o reuso ou uso da\nágua da chuva;\nIII - o despertar de um sentido ecológico e da importância em não desper-\ndiçar água;\n"
private def inc_dup_fcf2e7e4d4221c32_c1 : String := "IV - o encorajamento da conservação da água através do uso de meios\nalternativos de abastecimento para a produção rural;\n"
private def inc_dup_fcf2e7e4d4221c32_c2 : String := "V - medidas que demonstrem a preocupação e a atitude exemplar do\npoder público em adotar sistemas que proporcionem economia de água potável.\nII - DO PROGRAMA"
def inc_dup_fcf2e7e4d4221c32_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2017-06-23;4939", sourceId := 9076, snapshot := "txt/9076.txt", sha256 := "ecc8fa8ffc87faa6c487c9dfe633479cc3f96e21d717d29e8f72f695d7310d06", trechoExato := "", inicio := 2035, fim := 2492, linhaInicio := 45, linhaFim := 53, ponteiroJson := "", trechoPartes := [inc_dup_fcf2e7e4d4221c32_c0, inc_dup_fcf2e7e4d4221c32_c1, inc_dup_fcf2e7e4d4221c32_c2] }
private def inc_dup_fcf2e7e4d4221c32_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_fcf2e7e4d4221c32_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_fcf2e7e4d4221c32_c0 = some (inc_dup_fcf2e7e4d4221c32_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_fcf2e7e4d4221c32_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 300, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_fcf2e7e4d4221c32_p1 : BrLaw.Evidencia.escanearParte inc_dup_fcf2e7e4d4221c32_s0 inc_dup_fcf2e7e4d4221c32_c1 = some (inc_dup_fcf2e7e4d4221c32_s1, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_fcf2e7e4d4221c32_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 65, Char.ofNat 77, Char.ofNat 65, Char.ofNat 82, Char.ofNat 71, Char.ofNat 79, Char.ofNat 82, Char.ofNat 80, Char.ofNat 32, Char.ofNat 79, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 457, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_fcf2e7e4d4221c32_p2 : BrLaw.Evidencia.escanearParte inc_dup_fcf2e7e4d4221c32_s1 inc_dup_fcf2e7e4d4221c32_c2 = some (inc_dup_fcf2e7e4d4221c32_s2, [(.cabecalho .inciso 500 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_fcf2e7e4d4221c32_fim : BrLaw.Evidencia.finalizarScan inc_dup_fcf2e7e4d4221c32_s2 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_fcf2e7e4d4221c32 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_fcf2e7e4d4221c32_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fcf2e7e4d4221c32_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fcf2e7e4d4221c32_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fcf2e7e4d4221c32_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_fcf2e7e4d4221c32_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_fcf2e7e4d4221c32_fim (by decide +kernel)

end BrLaw.Achados.Mcr
