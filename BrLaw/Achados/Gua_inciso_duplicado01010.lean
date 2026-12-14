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

-- LO 2119/2019 | verificada_no_kernel | Inciso duplicado em Art. 44: II
private def inc_dup_8119de2d6700d81d_c0 : String := "II - Viabilizar a melhoria da eficiência administrativa e a promoção\nda racionalização e da transparência da gestão da receita e do gasto público municipal, por\n"
private def inc_dup_8119de2d6700d81d_c1 : String := "meio de apoio técnico e financeiro na elaboração e execução de projetos para a\nmodernização e o fortalecimento da gestão fiscal e da qualidade da execução das funções\n"
private def inc_dup_8119de2d6700d81d_c2 : String := "sociais, especialmente as de atendimento ao cidadão e ao contribuinte, através da\ncelebração de convênio junto a Caixa Econômica Federal, através de seus programas, em\n"
private def inc_dup_8119de2d6700d81d_c3 : String := "especial, PNAFM, PMAT, BNDES e/ou, outros financiamentos a bancos internacionais que\ncontemplem ações que visem a modernização da gestão administrativa e fiscal, tais como:\n"
private def inc_dup_8119de2d6700d81d_c4 : String := "- capacitação de técnicos e gestores municipais, implementação de ações e sistemas\ndestinados ao controle da arrecadação, atendimento ao cidadão, comunicação de dados,\n"
private def inc_dup_8119de2d6700d81d_c5 : String := "controle financeiro, recursos humanos, consultorias, aquisição de equipamentos de\ninformática, infraestrutura e geoprocessamento referenciado e, ainda, possibilita ao\n"
private def inc_dup_8119de2d6700d81d_c6 : String := "município a elaboração e implementação de Plano Diretor, Cadastro Multifinalitário e Planta\nGenérica de Valores\n\nII — reestruturar o quadro de pessoal, com criação, extinção ou"
def inc_dup_8119de2d6700d81d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-12-11;2119", sourceId := 371, snapshot := "txt/371.txt", sha256 := "2931450c23481709a65b25c778141fa52d8bd072b53edf09c29018ebe64a43eb", trechoExato := "", inicio := 31290, fim := 32470, linhaInicio := 711, linhaFim := 726, ponteiroJson := "", trechoPartes := [inc_dup_8119de2d6700d81d_c0, inc_dup_8119de2d6700d81d_c1, inc_dup_8119de2d6700d81d_c2, inc_dup_8119de2d6700d81d_c3, inc_dup_8119de2d6700d81d_c4, inc_dup_8119de2d6700d81d_c5, inc_dup_8119de2d6700d81d_c6] }
private def inc_dup_8119de2d6700d81d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 161, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8119de2d6700d81d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_8119de2d6700d81d_c0 = some (inc_dup_8119de2d6700d81d_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8119de2d6700d81d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 328, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8119de2d6700d81d_p1 : BrLaw.Evidencia.escanearParte inc_dup_8119de2d6700d81d_s0 inc_dup_8119de2d6700d81d_c1 = some (inc_dup_8119de2d6700d81d_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8119de2d6700d81d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 496, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8119de2d6700d81d_p2 : BrLaw.Evidencia.escanearParte inc_dup_8119de2d6700d81d_s1 inc_dup_8119de2d6700d81d_c2 = some (inc_dup_8119de2d6700d81d_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8119de2d6700d81d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 669, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8119de2d6700d81d_p3 : BrLaw.Evidencia.escanearParte inc_dup_8119de2d6700d81d_s2 inc_dup_8119de2d6700d81d_c3 = some (inc_dup_8119de2d6700d81d_s3, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8119de2d6700d81d_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 837, lineCount := 10, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_8119de2d6700d81d_p4 : BrLaw.Evidencia.escanearParte inc_dup_8119de2d6700d81d_s3 inc_dup_8119de2d6700d81d_c4 = some (inc_dup_8119de2d6700d81d_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8119de2d6700d81d_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1004, lineCount := 12, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_8119de2d6700d81d_p5 : BrLaw.Evidencia.escanearParte inc_dup_8119de2d6700d81d_s4 inc_dup_8119de2d6700d81d_c5 = some (inc_dup_8119de2d6700d81d_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_8119de2d6700d81d_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 110, Char.ofNat 105, Char.ofNat 116, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 44, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 44, Char.ofNat 108, Char.ofNat 97, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 114, Char.ofNat 100, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 117, Char.ofNat 114, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]], charCount := 1180, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_8119de2d6700d81d_p6 : BrLaw.Evidencia.escanearParte inc_dup_8119de2d6700d81d_s5 inc_dup_8119de2d6700d81d_c6 = some (inc_dup_8119de2d6700d81d_s6, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem inc_dup_8119de2d6700d81d_fim : BrLaw.Evidencia.finalizarScan inc_dup_8119de2d6700d81d_s6 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_8119de2d6700d81d : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8119de2d6700d81d_evidencia .inciso [200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8119de2d6700d81d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8119de2d6700d81d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8119de2d6700d81d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8119de2d6700d81d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8119de2d6700d81d_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8119de2d6700d81d_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_8119de2d6700d81d_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_8119de2d6700d81d_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_8119de2d6700d81d_fim (by decide +kernel)

-- LO 2119/2019 | verificada_no_kernel | Inciso duplicado em Art. 31: II
def inc_dup_c831617c4097fbe1_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2019-12-11;2119", sourceId := 371, snapshot := "txt/371.txt", sha256 := "2931450c23481709a65b25c778141fa52d8bd072b53edf09c29018ebe64a43eb", trechoExato := "II — associações e cooperativas;\n\nII — que se ache em dia quanto ao pagamento de tributos devidos ao", inicio := 23200, fim := 23300, linhaInicio := 541, linhaFim := 543, ponteiroJson := "" }
theorem inc_dup_c831617c4097fbe1 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c831617c4097fbe1_evidencia .inciso [200] := by decide +kernel

-- LO 2015/2017 | verificada_no_kernel | Inciso duplicado em Art. 23: II
def inc_dup_e02a18731c1d9212_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-07-06;2015", sourceId := 266, snapshot := "txt/266.txt", sha256 := "f2d1e5313735980bf228972b04248dd1b9206e52c878c7d3aa80765af0f5f0e2", trechoExato := "II — Ao pagamento de precatórios judiciários;\n\nII — Ao cumprimento de sentenças judiciais transitadas em julgado", inicio := 15691, fim := 15803, linhaInicio := 395, linhaFim := 397, ponteiroJson := "" }
theorem inc_dup_e02a18731c1d9212 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_e02a18731c1d9212_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Gua
