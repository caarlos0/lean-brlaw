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

-- LC 135/2021 | verificada_no_kernel | Inciso duplicado em Art. 48, § 1º: V
def inc_dup_08fd259ae837253b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2021-12-09;135", sourceId := 10478, snapshot := "txt/10478.txt", sha256 := "b50107359bfb98514a9461c209cdb34821b2002f030c6743e398fda5b3fb17dc", trechoExato := "V - Comercial e de serviços de localização restrita;\nV - Industrial de baixo impacto.", inicio := 31017, fim := 31102, linhaInicio := 561, linhaFim := 562, ponteiroJson := "" }
theorem inc_dup_08fd259ae837253b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_08fd259ae837253b_evidencia .inciso [500] := by decide +kernel

-- LO 4737/2015 | verificada_no_kernel | Inciso duplicado em Art. 22, § 2º: II
private def inc_dup_0d26cd3455442ec1_c0 : String := "II - a inclusão, no contrato, das metas progressivas e graduais de expansão\ndos serviços, de qualidade, de eficiência e de uso racional da água, da energia e de\n"
private def inc_dup_0d26cd3455442ec1_c1 : String := "outros recursos naturais, em conformidade com os serviços a serem prestados;\nII - as prioridades de ação, compatíveis com as metas estabelecidas;"
def inc_dup_0d26cd3455442ec1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2015-03-12;4737", sourceId := 1812, snapshot := "txt/1812.txt", sha256 := "04b79cab0bc699dae664ce654d7f1e5e9bec4fe0eb76f3b7ace800778e86ee06", trechoExato := "", inicio := 14820, fim := 15126, linhaInicio := 278, linhaFim := 281, ponteiroJson := "", trechoPartes := [inc_dup_0d26cd3455442ec1_c0, inc_dup_0d26cd3455442ec1_c1] }
private def inc_dup_0d26cd3455442ec1_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 161, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_0d26cd3455442ec1_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_0d26cd3455442ec1_c0 = some (inc_dup_0d26cd3455442ec1_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_0d26cd3455442ec1_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 59, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 98, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 101, Char.ofNat 118, Char.ofNat 237, Char.ofNat 116, Char.ofNat 97, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 306, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_0d26cd3455442ec1_p1 : BrLaw.Evidencia.escanearParte inc_dup_0d26cd3455442ec1_s0 inc_dup_0d26cd3455442ec1_c1 = some (inc_dup_0d26cd3455442ec1_s1, [(.texto, false)]) := by decide +kernel
private theorem inc_dup_0d26cd3455442ec1_fim : BrLaw.Evidencia.finalizarScan inc_dup_0d26cd3455442ec1_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_0d26cd3455442ec1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_0d26cd3455442ec1_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_0d26cd3455442ec1_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_0d26cd3455442ec1_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_0d26cd3455442ec1_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_0d26cd3455442ec1_fim (by decide +kernel)

-- LO 5577/2025 | verificada_no_kernel | Inciso duplicado em Art. 163-C: VII
private def inc_dup_11e3de90c5f5eff0_c0 : String := "VII - realizar a articulação das relações da Secretaria com o departamento\nde imprensa e demais secretarias da administração municipal;\n\n"
private def inc_dup_11e3de90c5f5eff0_c1 : String := "VII - manter e alimentar as mídias sociais oficiais da Secretaria Municipal"
def inc_dup_11e3de90c5f5eff0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-05-08;5577", sourceId := 11397, snapshot := "txt/11397.txt", sha256 := "dc7dabc3cd25adb7fccad159101b78eb82a711191233a3d9fe9a0366393ba3c1", trechoExato := "", inicio := 56721, fim := 56933, linhaInicio := 1353, linhaFim := 1356, ponteiroJson := "", trechoPartes := [inc_dup_11e3de90c5f5eff0_c0, inc_dup_11e3de90c5f5eff0_c1] }
private def inc_dup_11e3de90c5f5eff0_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 137, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_11e3de90c5f5eff0_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_11e3de90c5f5eff0_c0 = some (inc_dup_11e3de90c5f5eff0_s0, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_11e3de90c5f5eff0_f1 : List Char := [Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 111, Char.ofNat 32, Char.ofNat 115, Char.ofNat 105, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 111, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 237, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_11e3de90c5f5eff0_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_11e3de90c5f5eff0_f1 :: inc_dup_11e3de90c5f5eff0_s0.curFragsRev, charCount := 212, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_11e3de90c5f5eff0_p1 : BrLaw.Evidencia.escanearParte inc_dup_11e3de90c5f5eff0_s0 inc_dup_11e3de90c5f5eff0_c1 = some (inc_dup_11e3de90c5f5eff0_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_11e3de90c5f5eff0_s0) (p := inc_dup_11e3de90c5f5eff0_c1) (frag := inc_dup_11e3de90c5f5eff0_f1) (n := 75) (by decide +kernel) rfl (by decide)
private theorem inc_dup_11e3de90c5f5eff0_fim : BrLaw.Evidencia.finalizarScan inc_dup_11e3de90c5f5eff0_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_11e3de90c5f5eff0 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_11e3de90c5f5eff0_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_11e3de90c5f5eff0_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_11e3de90c5f5eff0_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_11e3de90c5f5eff0_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_11e3de90c5f5eff0_fim (by decide +kernel)

-- LO 4772/2015 | verificada_no_kernel | Inciso duplicado em Art. 6: VIII
def inc_dup_28e476c0e970adcb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2015-07-02;4772", sourceId := 1847, snapshot := "txt/1847.txt", sha256 := "bfe4743b50eab63301b1bccba161b556a7e0ca01789b7d67dd5c59051b93ebd3", trechoExato := "VIII - das Despesas com Pessoal:\nVIII - da Gestão Patrimonial;", inicio := 4426, fim := 4488, linhaInicio := 84, linhaFim := 85, ponteiroJson := "" }
theorem inc_dup_28e476c0e970adcb : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_28e476c0e970adcb_evidencia .inciso [800] := by decide +kernel

-- LO 5534/2024 | verificada_no_kernel | Inciso duplicado em Art. 16: V
def inc_dup_2ed2376cb5d9469a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-09-25;5534", sourceId := 11244, snapshot := "txt/11244.txt", sha256 := "25c8e2716bd68a253f3a93cf84a978dfb267e8e3f8fd31645b5015478cdec29a", trechoExato := "V - não colocar os braços e cabeça para fora do veículo:\nV - colocar e manter o cinto de segurança afivelado durante todo o", inicio := 12941, fim := 13064, linhaInicio := 229, linhaFim := 230, ponteiroJson := "" }
theorem inc_dup_2ed2376cb5d9469a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2ed2376cb5d9469a_evidencia .inciso [500] := by decide +kernel

-- LO 5719/2026 | verificada_no_kernel | Inciso duplicado em Art. 30, § 1º: V
def inc_dup_5df384a085face40_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-10-27;5719", sourceId := 15100, snapshot := "txt/15100.txt", sha256 := "9fb4e7930676bfa3ff42103fbc2a2ffdc65482207721de1bedc4a6c0106408eb", trechoExato := "V - informações sobre receitas, despesas, saldos e reprogramações;\nV - demonstrativos e prestações de contas;", inicio := 21527, fim := 21636, linhaInicio := 400, linhaFim := 401, ponteiroJson := "" }
theorem inc_dup_5df384a085face40 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_5df384a085face40_evidencia .inciso [500] := by decide +kernel

-- LO 5702/2026 | verificada_no_kernel | Inciso duplicado em Art. 4: V
def inc_dup_a7ca75f5159b681c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-07-07;5702", sourceId := 12454, snapshot := "txt/12454.txt", sha256 := "4a713ce80aa852a867c45cc522f386628e5d18d5829efdd026c967048654cdfe", trechoExato := "V - Regularidade do cadastro da propriedade junto ao Município;\nV - Certidão negativa de débitos ou certidão positiva com efeito de", inicio := 3242, fim := 3373, linhaInicio := 65, linhaFim := 66, ponteiroJson := "" }
theorem inc_dup_a7ca75f5159b681c : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a7ca75f5159b681c_evidencia .inciso [500] := by decide +kernel

-- LC 139/2021 | verificada_no_kernel | Inciso duplicado em Art. 92: VII
private def inc_dup_ab5fe020ebc6427b_c0 : String := "VII - Manter animais em número acima da capacidade de provimento de\ncuidados para assegurar boas condições de saúde e de bem-estar, exceto nas situações\n"
private def inc_dup_ab5fe020ebc6427b_c1 : String := "transitórias de transporte e comercialização;\n\nVII — Manter o animal em local desprovido das condições mínimas de"
def inc_dup_ab5fe020ebc6427b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2021-12-09;139", sourceId := 10486, snapshot := "txt/10486.txt", sha256 := "4b8086e29d3a70a8a6c050904711d866cd35dc2475f0953dacdfaba07f1773a6", trechoExato := "", inicio := 33283, fim := 33549, linhaInicio := 826, linhaFim := 830, ponteiroJson := "", trechoPartes := [inc_dup_ab5fe020ebc6427b_c0, inc_dup_ab5fe020ebc6427b_c1] }
private def inc_dup_ab5fe020ebc6427b_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 153, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ab5fe020ebc6427b_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_ab5fe020ebc6427b_c0 = some (inc_dup_ab5fe020ebc6427b_s0, [(.cabecalho .inciso 700 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ab5fe020ebc6427b_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 109, Char.ofNat 105, Char.ofNat 110, Char.ofNat 237, Char.ofNat 109, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 109, Char.ofNat 105, Char.ofNat 110, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 97, Char.ofNat 77, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 86]], charCount := 266, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ab5fe020ebc6427b_p1 : BrLaw.Evidencia.escanearParte inc_dup_ab5fe020ebc6427b_s0 inc_dup_ab5fe020ebc6427b_c1 = some (inc_dup_ab5fe020ebc6427b_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_ab5fe020ebc6427b_fim : BrLaw.Evidencia.finalizarScan inc_dup_ab5fe020ebc6427b_s1 = some (.cabecalho .inciso 700 false, false) := by decide +kernel
theorem inc_dup_ab5fe020ebc6427b : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_ab5fe020ebc6427b_evidencia .inciso [700] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ab5fe020ebc6427b_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ab5fe020ebc6427b_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_ab5fe020ebc6427b_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_ab5fe020ebc6427b_fim (by decide +kernel)

-- LO 5061/2018 | verificada_no_kernel | Inciso duplicado em Art. 40: V
def inc_dup_b74d67ba7e1fd2f3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2018-06-29;5061", sourceId := 9497, snapshot := "txt/9497.txt", sha256 := "2d5ad0303a9cf3bdd2947bd6c3510b9148ad55de7c8e08e5732a6cec8bf0c8d6", trechoExato := "V - racionalização de despesas com horas extras;\nV - exoneração de servidores ocupantes de cargos em comissão; e", inicio := 27315, fim := 27427, linhaInicio := 481, linhaFim := 482, ponteiroJson := "" }
theorem inc_dup_b74d67ba7e1fd2f3 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b74d67ba7e1fd2f3_evidencia .inciso [500] := by decide +kernel

-- LC 137/2021 | verificada_no_kernel | Inciso duplicado em Art. 2: V
def inc_dup_bb6d506fffdc3a7a_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2021-12-09;137", sourceId := 10484, snapshot := "txt/10484.txt", sha256 := "7e55beadc111f8dd42294b8f505f562ebf13dd3e6a038588cebf95697022d3cb", trechoExato := "V - Promover a implantação de um sistema de ciclovias, como meio de\nlocomoção integrado à malha viária;\nV - Definir parâmetros para abertura de novas vias tanto de iniciativa pública", inicio := 2123, fim := 2305, linhaInicio := 37, linhaFim := 39, ponteiroJson := "" }
theorem inc_dup_bb6d506fffdc3a7a : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_bb6d506fffdc3a7a_evidencia .inciso [500] := by decide +kernel

-- LO 5719/2026 | verificada_no_kernel | Inciso duplicado em Art. 38, parágrafo único: V
def inc_dup_d9330a73333cff02_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-10-27;5719", sourceId := 15100, snapshot := "txt/15100.txt", sha256 := "9fb4e7930676bfa3ff42103fbc2a2ffdc65482207721de1bedc4a6c0106408eb", trechoExato := "V - o processo eletivo para escolha da Presidência e da Vice-Presidência;\nV - o processo de eleição dos conselheiros representantes da sociedade civil,", inicio := 26164, fim := 26315, linhaInicio := 489, linhaFim := 490, ponteiroJson := "" }
theorem inc_dup_d9330a73333cff02 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_d9330a73333cff02_evidencia .inciso [500] := by decide +kernel

-- LO 4677/2014 | verificada_no_kernel | Inciso duplicado em Art. 4: II
private def inc_dup_ee1eca2c02afb667_c0 : String := "II - evitar a utilização de água potável onde seja possível com o reuso ou\nuso de água da chuva;\nIII - o despertar de um sentido ecológico e da importância em não\ndesperdiçar água;\n"
private def inc_dup_ee1eca2c02afb667_c1 : String := "IV - o encorajamento da conservação da água através do uso de meios\nalternativos de abastecimento para a produção rural.\nII - DO PROJETO PILOTO"
def inc_dup_ee1eca2c02afb667_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2014-07-02;4677", sourceId := 1733, snapshot := "txt/1733.txt", sha256 := "22144ba3f91903f4d0ac4771b4c383ff615436d6602bc7d42b0189a16dbcb90b", trechoExato := "", inicio := 1256, fim := 1580, linhaInicio := 26, linhaFim := 32, ponteiroJson := "", trechoPartes := [inc_dup_ee1eca2c02afb667_c0, inc_dup_ee1eca2c02afb667_c1] }
private def inc_dup_ee1eca2c02afb667_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee1eca2c02afb667_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_ee1eca2c02afb667_c0 = some (inc_dup_ee1eca2c02afb667_s0, [(.cabecalho .inciso 200 false, false), (.texto, false), (.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee1eca2c02afb667_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 79, Char.ofNat 84, Char.ofNat 79, Char.ofNat 76, Char.ofNat 73, Char.ofNat 80, Char.ofNat 32, Char.ofNat 79, Char.ofNat 84, Char.ofNat 69, Char.ofNat 74, Char.ofNat 79, Char.ofNat 82, Char.ofNat 80, Char.ofNat 32, Char.ofNat 79, Char.ofNat 68, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 324, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee1eca2c02afb667_p1 : BrLaw.Evidencia.escanearParte inc_dup_ee1eca2c02afb667_s0 inc_dup_ee1eca2c02afb667_c1 = some (inc_dup_ee1eca2c02afb667_s1, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_ee1eca2c02afb667_fim : BrLaw.Evidencia.finalizarScan inc_dup_ee1eca2c02afb667_s1 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_ee1eca2c02afb667 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_ee1eca2c02afb667_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee1eca2c02afb667_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee1eca2c02afb667_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_ee1eca2c02afb667_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_ee1eca2c02afb667_fim (by decide +kernel)

-- LC 97/2015 | verificada_no_kernel | Inciso duplicado em Art. 7, § 2º: V
private def inc_dup_fdc056056494f1d3_c0 : String := "V - natureza da obra (alvenaria, madeira, mista, etc);\n(Segue fI. 09)\n\nMUNICÍPIO DE MARECHAL CÂNDIDO RONDON\nESTADO DO PARANÁ\n(Lel Compiementar n° 097, 11/06/2015 / FL 09)\n"
private def inc_dup_fdc056056494f1d3_c1 : String := "V - croqui de localização do lote:"
def inc_dup_fdc056056494f1d3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2015-06-11;97", sourceId := 1837, snapshot := "txt/1837.txt", sha256 := "c6b794beae68458beccd269c18ea87cf534a965ae29adf3f31ab8d2ff0373f4f", trechoExato := "", inicio := 15630, fim := 15835, linhaInicio := 318, linhaFim := 324, ponteiroJson := "", trechoPartes := [inc_dup_fdc056056494f1d3_c0, inc_dup_fdc056056494f1d3_c1] }
private def inc_dup_fdc056056494f1d3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 171, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_fdc056056494f1d3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_fdc056056494f1d3_c0 = some (inc_dup_fdc056056494f1d3_s0, [(.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_fdc056056494f1d3_f1 : List Char := [Char.ofNat 58, Char.ofNat 101, Char.ofNat 116, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 105, Char.ofNat 117, Char.ofNat 113, Char.ofNat 111, Char.ofNat 114, Char.ofNat 99, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]
private def inc_dup_fdc056056494f1d3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_fdc056056494f1d3_f1 :: inc_dup_fdc056056494f1d3_s0.curFragsRev, charCount := 205, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_fdc056056494f1d3_p1 : BrLaw.Evidencia.escanearParte inc_dup_fdc056056494f1d3_s0 inc_dup_fdc056056494f1d3_c1 = some (inc_dup_fdc056056494f1d3_s1, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_fdc056056494f1d3_s0) (p := inc_dup_fdc056056494f1d3_c1) (frag := inc_dup_fdc056056494f1d3_f1) (n := 34) (by decide +kernel) rfl (by decide)
private theorem inc_dup_fdc056056494f1d3_fim : BrLaw.Evidencia.finalizarScan inc_dup_fdc056056494f1d3_s1 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem inc_dup_fdc056056494f1d3 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_fdc056056494f1d3_evidencia .inciso [500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fdc056056494f1d3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_fdc056056494f1d3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_fdc056056494f1d3_s1)))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_fdc056056494f1d3_fim (by decide +kernel)

end BrLaw.Achados.Mcr
