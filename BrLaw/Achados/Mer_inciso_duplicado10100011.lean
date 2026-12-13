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

-- LC 47/2019 | verificada_no_kernel | Inciso duplicado em Art. 22: I, II, IV, V
private def inc_dup_b1cb5f0cdd2b0ba7_c0 : String := "I - de incentivo ao fomento produtivo local; \nII - de incentivo à instalação de hortas comunitárias; \nIII - de distribuição e comercialização dos produtos hortifrutigranjeiros \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c1 : String := "produzidos em Mercedes; \nIV - de melhoria da qualidade da produção local; \nV - de qualificação da mão-de-obra local, incluindo: \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c2 : String := "Rua Dr. Oswaldo Cruz, 555 - Fone/Faz (45) 3256-8000 - CEP 85.998-000 - Mercedes - PR . \n•..• _rYl~iI· rYlorrono<;:/Í])ml\"rrl\"nl\",_numv.br - CNPJ 95.719.373/0001-23 \n\n"
private def inc_dup_b1cb5f0cdd2b0ba7_c3 : String := "Município de Mercedes \nEstado do Paraná \na) desenvolvimento de núcleos de formação e capacitação baseados nas \nvocações profissionais e produtivas locais; \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c4 : String := "b) apoio a organização e capacitação permanente do setor informal para \nfabricação e comercialização de produtos regionais. \nSEÇÃO 111 \nDO TURISMO \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c5 : String := "São diretrizes gerais para o desenvolvimento de atividades Art.23. \nturísticas: \nI - elaborar, desenvolver e implantar ofertas turísticas para os diversos \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c6 : String := "segmentos turísticos, tais como: lazer, náutica e de terceira idade; \nII - promover e integrar as ações turísticas aos programas de geração de \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c7 : String := "trabalho, renda e conscientização ambiental; \n111 - incentivar o turismo ecológico aproveitando os recursos naturais \nmunicipais; \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c8 : String := "IV - integrar o turismo ao desenvolvimento da produção cultural local, \nespecialmente, a gastronomia para gerar trabalho e renda para população; \n"
private def inc_dup_b1cb5f0cdd2b0ba7_c9 : String := "V - articular atrativos turísticos com municípios vizinhos para implementar "
def inc_dup_b1cb5f0cdd2b0ba7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "9f81d0f3ac4cedfbf125b1d35f9fba542350d767b052d9f268a714753fe89cc8", trechoExato := "", inicio := 14867, fim := 16296, linhaInicio := 311, linhaFim := 338, ponteiroJson := "", trechoPartes := [inc_dup_b1cb5f0cdd2b0ba7_c0, inc_dup_b1cb5f0cdd2b0ba7_c1, inc_dup_b1cb5f0cdd2b0ba7_c2, inc_dup_b1cb5f0cdd2b0ba7_c3, inc_dup_b1cb5f0cdd2b0ba7_c4, inc_dup_b1cb5f0cdd2b0ba7_c5, inc_dup_b1cb5f0cdd2b0ba7_c6, inc_dup_b1cb5f0cdd2b0ba7_c7, inc_dup_b1cb5f0cdd2b0ba7_c8, inc_dup_b1cb5f0cdd2b0ba7_c9] }
private def inc_dup_b1cb5f0cdd2b0ba7_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_b1cb5f0cdd2b0ba7_c0 = some (inc_dup_b1cb5f0cdd2b0ba7_s0, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 306, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p1 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s0 inc_dup_b1cb5f0cdd2b0ba7_c1 = some (inc_dup_b1cb5f0cdd2b0ba7_s1, [(.texto, false), (.cabecalho .inciso 400 false, false), (.cabecalho .inciso 500 false, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 472, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p2 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s1 inc_dup_b1cb5f0cdd2b0ba7_c2 = some (inc_dup_b1cb5f0cdd2b0ba7_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 628, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p3 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s2 inc_dup_b1cb5f0cdd2b0ba7_c3 = some (inc_dup_b1cb5f0cdd2b0ba7_s3, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 776, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p4 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s3 inc_dup_b1cb5f0cdd2b0ba7_c4 = some (inc_dup_b1cb5f0cdd2b0ba7_s4, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 932, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p5 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s4 inc_dup_b1cb5f0cdd2b0ba7_c5 = some (inc_dup_b1cb5f0cdd2b0ba7_s5, [(.texto, false), (.texto, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1076, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p6 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s5 inc_dup_b1cb5f0cdd2b0ba7_c6 = some (inc_dup_b1cb5f0cdd2b0ba7_s6, [(.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1207, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p7 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s6 inc_dup_b1cb5f0cdd2b0ba7_c7 = some (inc_dup_b1cb5f0cdd2b0ba7_s7, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1353, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p8 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s7 inc_dup_b1cb5f0cdd2b0ba7_c8 = some (inc_dup_b1cb5f0cdd2b0ba7_s8, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_b1cb5f0cdd2b0ba7_f9 : List Char := [Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 122, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 105, Char.ofNat 112, Char.ofNat 237, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 237, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 99, Char.ofNat 105, Char.ofNat 116, Char.ofNat 114, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86]
private def inc_dup_b1cb5f0cdd2b0ba7_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_b1cb5f0cdd2b0ba7_f9 :: inc_dup_b1cb5f0cdd2b0ba7_s8.curFragsRev, charCount := 1429, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_b1cb5f0cdd2b0ba7_p9 : BrLaw.Evidencia.escanearParte inc_dup_b1cb5f0cdd2b0ba7_s8 inc_dup_b1cb5f0cdd2b0ba7_c9 = some (inc_dup_b1cb5f0cdd2b0ba7_s9, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_b1cb5f0cdd2b0ba7_s8) (p := inc_dup_b1cb5f0cdd2b0ba7_c9) (frag := inc_dup_b1cb5f0cdd2b0ba7_f9) (n := 76) (by decide +kernel) rfl (by decide)
private theorem inc_dup_b1cb5f0cdd2b0ba7_fim : BrLaw.Evidencia.finalizarScan inc_dup_b1cb5f0cdd2b0ba7_s9 = some (.cabecalho .inciso 500 false, false) := by decide +kernel
theorem inc_dup_b1cb5f0cdd2b0ba7 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b1cb5f0cdd2b0ba7_evidencia .inciso [100, 200, 400, 500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_b1cb5f0cdd2b0ba7_p9 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_b1cb5f0cdd2b0ba7_s9)))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_b1cb5f0cdd2b0ba7_fim (by decide +kernel)

end BrLaw.Achados.Mer
