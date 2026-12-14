import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1911/2014 | verificada_no_kernel | Inciso duplicado em Art. 7: II
def inc_dup_1bda11f36add1979_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-11-03;1911", sourceId := 145, snapshot := "txt/145.txt", sha256 := "21c626c7a808f6e7212bc3b5bd2c2b0db5040c7f373dbca36dfeefa157f80282", trechoExato := "II — recolhimento do respectivo valor da Taxa de Vigilância Sanitária;\n\nII — realização de inspeção sanitária com parecer favorável da equipe", inicio := 3376, fim := 3517, linhaInicio := 114, linhaFim := 116, ponteiroJson := "" }
theorem inc_dup_1bda11f36add1979 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_1bda11f36add1979_evidencia .inciso [200] := by decide +kernel

-- LO 2188/2021 | verificada_no_kernel | Inciso duplicado em Art. 3: XI
private def inc_dup_2c61289d1d5a33f3_c0 : String := "XI — Secretaria Municipal de Desenvolvimento Econômico e Emprego;\n\n"
private def inc_dup_2c61289d1d5a33f3_c1 : String := "Av. Coronel Otávio Tosta, 126. Centro - Fone: (44) 3642-9900 - CNPJ: 77.857.183/0001-90 - www.guaira.pr.gov.br - CEP 85980-000 | Guaíra. PR\n\nMunicípio\nde Guaíra\n\n"
private def inc_dup_2c61289d1d5a33f3_c2 : String := "XII — Secretaria Municipal de Segurança Pública;\nXI — Delegacia de Polícia Civil."
def inc_dup_2c61289d1d5a33f3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2021-09-02;2188", sourceId := 449, snapshot := "txt/449.txt", sha256 := "0275d1f042df5f3043e9b6e48302b599d4cb8fec2a1854eed455fe6a905a5f20", trechoExato := "", inicio := 2626, fim := 2936, linhaInicio := 64, linhaFim := 72, ponteiroJson := "", trechoPartes := [inc_dup_2c61289d1d5a33f3_c0, inc_dup_2c61289d1d5a33f3_c1, inc_dup_2c61289d1d5a33f3_c2] }
private def inc_dup_2c61289d1d5a33f3_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 67, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2c61289d1d5a33f3_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_2c61289d1d5a33f3_c0 = some (inc_dup_2c61289d1d5a33f3_s0, [(.cabecalho .inciso 1100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2c61289d1d5a33f3_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 229, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2c61289d1d5a33f3_p1 : BrLaw.Evidencia.escanearParte inc_dup_2c61289d1d5a33f3_s0 inc_dup_2c61289d1d5a33f3_c1 = some (inc_dup_2c61289d1d5a33f3_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2c61289d1d5a33f3_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 108, Char.ofNat 105, Char.ofNat 118, Char.ofNat 105, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 237, Char.ofNat 108, Char.ofNat 111, Char.ofNat 80, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 97, Char.ofNat 103, Char.ofNat 101, Char.ofNat 108, Char.ofNat 101, Char.ofNat 68, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 88]], charCount := 310, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2c61289d1d5a33f3_p2 : BrLaw.Evidencia.escanearParte inc_dup_2c61289d1d5a33f3_s1 inc_dup_2c61289d1d5a33f3_c2 = some (inc_dup_2c61289d1d5a33f3_s2, [(.cabecalho .inciso 1200 false, false)]) := by decide +kernel
private theorem inc_dup_2c61289d1d5a33f3_fim : BrLaw.Evidencia.finalizarScan inc_dup_2c61289d1d5a33f3_s2 = some (.cabecalho .inciso 1100 false, false) := by decide +kernel
theorem inc_dup_2c61289d1d5a33f3 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2c61289d1d5a33f3_evidencia .inciso [1100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2c61289d1d5a33f3_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2c61289d1d5a33f3_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2c61289d1d5a33f3_p2 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_2c61289d1d5a33f3_s2))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_2c61289d1d5a33f3_fim (by decide +kernel)

-- LO 1378/2006 | verificada_no_kernel | Inciso duplicado em Art. 6: IV
private def inc_dup_2d5e23ebdb6666ff_c0 : String := "IV - promover o desenvolvimento desportivo com ênfase nos aspectos sociais,\n  educativos, de saúde e lazer;\n\n"
private def inc_dup_2d5e23ebdb6666ff_c1 : String := "        V - viabilizar as condições para transformar o desporto de rendimento em um setor\n  privilegiado para captação de recursos da iniciativa privada;\n\n"
private def inc_dup_2d5e23ebdb6666ff_c2 : String := "       VI - estabelecer um processo democrático de participação na gestão das políticas e dos\n  investimentos públicos na área desportiva;\n\n"
private def inc_dup_2d5e23ebdb6666ff_c3 : String := "       VII - implementar políticas públicas que viabilizem a cooperação técnica entre os entes\n  federados na área desportiva;\n\n"
private def inc_dup_2d5e23ebdb6666ff_c4 : String := "      VIII - articular e implementar políticas públicas que promovam a interação das práticas\n  desportivas com as demais iniciativas turísticas e sociais;\n\n"
private def inc_dup_2d5e23ebdb6666ff_c5 : String := "       IV - promover agendas e oportunidades de interlocução e a interação entre as áreas de"
def inc_dup_2d5e23ebdb6666ff_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-03-27;1378", sourceId := 1617, snapshot := "txt/1617.txt", sha256 := "a51beb075a98ae229e004414642df2897a71d5b1fe860832ac9958b3b7a003c7", trechoExato := "", inicio := 6755, fim := 7536, linhaInicio := 171, linhaFim := 186, ponteiroJson := "", trechoPartes := [inc_dup_2d5e23ebdb6666ff_c0, inc_dup_2d5e23ebdb6666ff_c1, inc_dup_2d5e23ebdb6666ff_c2, inc_dup_2d5e23ebdb6666ff_c3, inc_dup_2d5e23ebdb6666ff_c4, inc_dup_2d5e23ebdb6666ff_c5] }
private def inc_dup_2d5e23ebdb6666ff_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 109, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2d5e23ebdb6666ff_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_2d5e23ebdb6666ff_c0 = some (inc_dup_2d5e23ebdb6666ff_s0, [(.cabecalho .inciso 400 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2d5e23ebdb6666ff_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 264, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2d5e23ebdb6666ff_p1 : BrLaw.Evidencia.escanearParte inc_dup_2d5e23ebdb6666ff_s0 inc_dup_2d5e23ebdb6666ff_c1 = some (inc_dup_2d5e23ebdb6666ff_s1, [(.cabecalho .inciso 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2d5e23ebdb6666ff_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 404, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2d5e23ebdb6666ff_p2 : BrLaw.Evidencia.escanearParte inc_dup_2d5e23ebdb6666ff_s1 inc_dup_2d5e23ebdb6666ff_c2 = some (inc_dup_2d5e23ebdb6666ff_s2, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2d5e23ebdb6666ff_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 532, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2d5e23ebdb6666ff_p3 : BrLaw.Evidencia.escanearParte inc_dup_2d5e23ebdb6666ff_s2 inc_dup_2d5e23ebdb6666ff_c3 = some (inc_dup_2d5e23ebdb6666ff_s3, [(.cabecalho .inciso 700 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2d5e23ebdb6666ff_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 689, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2d5e23ebdb6666ff_p4 : BrLaw.Evidencia.escanearParte inc_dup_2d5e23ebdb6666ff_s3 inc_dup_2d5e23ebdb6666ff_c4 = some (inc_dup_2d5e23ebdb6666ff_s4, [(.cabecalho .inciso 800 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2d5e23ebdb6666ff_f5 : List Char := [Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 225, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 116, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 110, Char.ofNat 101, Char.ofNat 103, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def inc_dup_2d5e23ebdb6666ff_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_2d5e23ebdb6666ff_f5 :: inc_dup_2d5e23ebdb6666ff_s4.curFragsRev, charCount := 781, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2d5e23ebdb6666ff_p5 : BrLaw.Evidencia.escanearParte inc_dup_2d5e23ebdb6666ff_s4 inc_dup_2d5e23ebdb6666ff_c5 = some (inc_dup_2d5e23ebdb6666ff_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_2d5e23ebdb6666ff_s4) (p := inc_dup_2d5e23ebdb6666ff_c5) (frag := inc_dup_2d5e23ebdb6666ff_f5) (n := 92) (by decide +kernel) rfl (by decide)
private theorem inc_dup_2d5e23ebdb6666ff_fim : BrLaw.Evidencia.finalizarScan inc_dup_2d5e23ebdb6666ff_s5 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_2d5e23ebdb6666ff : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2d5e23ebdb6666ff_evidencia .inciso [400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2d5e23ebdb6666ff_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2d5e23ebdb6666ff_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2d5e23ebdb6666ff_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2d5e23ebdb6666ff_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2d5e23ebdb6666ff_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2d5e23ebdb6666ff_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_2d5e23ebdb6666ff_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_2d5e23ebdb6666ff_fim (by decide +kernel)

-- LO 2006/2016 | verificada_no_kernel | Inciso duplicado em Art. 11: VI
private def inc_dup_7b67a705b49bee3d_c0 : String := "VI - Análise pelo CORIPA, dos documentos, projetos e estudos ambientais apresentados e a realização de vistorias\ntécnicas, quando necessárias;\n\n"
private def inc_dup_7b67a705b49bee3d_c1 : String := "V - Solicitação pelo CORIPA de esclarecimentos e complementações em decorrência da análise dos documentos, uma\n"
private def inc_dup_7b67a705b49bee3d_c2 : String := "única vez, com prazo para apresentação de até 60 (sessenta) dias, prorrogáveis por mais 30 (trinta) dias mediante\njustificativa;\n\n"
private def inc_dup_7b67a705b49bee3d_c3 : String := "VI - Audiência pública, quando couber, de acordo com a regulamentação pertinente;"
def inc_dup_7b67a705b49bee3d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2016-12-21;2006", sourceId := 258, snapshot := "txt/258.txt", sha256 := "c59f1b41e252da1ab1c63ce67cfa7906c0bae500b54e68de45c801d15969d150", trechoExato := "", inicio := 15319, fim := 15785, linhaInicio := 246, linhaFim := 253, ponteiroJson := "", trechoPartes := [inc_dup_7b67a705b49bee3d_c0, inc_dup_7b67a705b49bee3d_c1, inc_dup_7b67a705b49bee3d_c2, inc_dup_7b67a705b49bee3d_c3] }
private def inc_dup_7b67a705b49bee3d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 144, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7b67a705b49bee3d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_7b67a705b49bee3d_c0 = some (inc_dup_7b67a705b49bee3d_s0, [(.cabecalho .inciso 600 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7b67a705b49bee3d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 255, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7b67a705b49bee3d_p1 : BrLaw.Evidencia.escanearParte inc_dup_7b67a705b49bee3d_s0 inc_dup_7b67a705b49bee3d_c1 = some (inc_dup_7b67a705b49bee3d_s1, [(.cabecalho .inciso 500 false, false)]) := by decide +kernel
private def inc_dup_7b67a705b49bee3d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 385, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7b67a705b49bee3d_p2 : BrLaw.Evidencia.escanearParte inc_dup_7b67a705b49bee3d_s1 inc_dup_7b67a705b49bee3d_c2 = some (inc_dup_7b67a705b49bee3d_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7b67a705b49bee3d_f3 : List Char := [Char.ofNat 59, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 103, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 44, Char.ofNat 114, Char.ofNat 101, Char.ofNat 98, Char.ofNat 117, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 110, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 44, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 98, Char.ofNat 250, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 105, Char.ofNat 100, Char.ofNat 117, Char.ofNat 65, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 86]
private def inc_dup_7b67a705b49bee3d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_7b67a705b49bee3d_f3 :: inc_dup_7b67a705b49bee3d_s2.curFragsRev, charCount := 466, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7b67a705b49bee3d_p3 : BrLaw.Evidencia.escanearParte inc_dup_7b67a705b49bee3d_s2 inc_dup_7b67a705b49bee3d_c3 = some (inc_dup_7b67a705b49bee3d_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_7b67a705b49bee3d_s2) (p := inc_dup_7b67a705b49bee3d_c3) (frag := inc_dup_7b67a705b49bee3d_f3) (n := 81) (by decide +kernel) rfl (by decide)
private theorem inc_dup_7b67a705b49bee3d_fim : BrLaw.Evidencia.finalizarScan inc_dup_7b67a705b49bee3d_s3 = some (.cabecalho .inciso 600 false, false) := by decide +kernel
theorem inc_dup_7b67a705b49bee3d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_7b67a705b49bee3d_evidencia .inciso [600] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7b67a705b49bee3d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7b67a705b49bee3d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7b67a705b49bee3d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7b67a705b49bee3d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_7b67a705b49bee3d_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_7b67a705b49bee3d_fim (by decide +kernel)

-- LO 2101/2019 | verificada_no_kernel | Inciso duplicado em Art. 53: I
def inc_dup_a16f611e5d536913_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-07-04;2101", sourceId := 353, snapshot := "txt/353.txt", sha256 := "533d7b07eaddbf1511f32528b753be8021a1eb2e027f72644047e50f6be90d2e", trechoExato := "I- revisão e atualização do Código Tributário Municipal;\n\nI — revisão das isenções de impostos, taxas, incentivos fiscais e outras", inicio := 35742, fim := 35872, linhaInicio := 766, linhaFim := 768, ponteiroJson := "" }
theorem inc_dup_a16f611e5d536913 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_a16f611e5d536913_evidencia .inciso [100] := by decide +kernel

end BrLaw.Achados.Gua
