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

-- LC 47/2019 | verificada_no_kernel | Inciso duplicado em Art. 169: I, II, III, IV
private def inc_dup_2adb5b4da87f7446_c0 : String := "I - apoiar a implantação do planejamento do desenvolvimento urbano e \nambiental; \nII - auxiliar no controle e na avaliação da aplicação desta lei e da \n"
private def inc_dup_2adb5b4da87f7446_c1 : String := "legislação urbanística e ambiental; \nIII - orientar a atualização do Plano Diretor de Mercedes e os processos de \nplanejamento e gestão territorial municipal; \n"
private def inc_dup_2adb5b4da87f7446_c2 : String := "IV - propiciar o estabelecimento de iniciativas de democratização da \ninformação junto à sociedade, permitindo à população avaliar os resultados \n"
private def inc_dup_2adb5b4da87f7446_c3 : String := "alcançados, aumentando o nível de credibilidade das ações efetivadas pelo Poder \nExecutivo Municipal. \nSão diretrizes específicas para o Sistema Municipal de Art. 170. \nInformação: \n"
private def inc_dup_2adb5b4da87f7446_c4 : String := "I - integrar as bases cadastrais municipais e compatibilizar com os \ncadastros de órgãos e entidades de outras esferas governamentais e entidades \n"
private def inc_dup_2adb5b4da87f7446_c5 : String := "privadas de prestação de serviços à população; \nII - priorizar a qualidade da informação através da obtenção de dados \nconsistentes, adequar e integrar os sistemas disponíveis; \n"
private def inc_dup_2adb5b4da87f7446_c6 : String := "Rua Or. Oswaldo Cruz, 555 - Fone/Faz (45) 3256-8000 - CEP 85.998-000 - Mercedes - PR . • , .•• _ .. __ .J __ .c. ..J ~ •• L-.~ rlunl or:: 710 :27:2/flflfl1_'1::l \n\n"
private def inc_dup_2adb5b4da87f7446_c7 : String := "Município de Mercedes \nEstado do Paraná \nIII - incorporar tecnologias apropriadas e disponíveis para a melhoria da \n"
private def inc_dup_2adb5b4da87f7446_c8 : String := "produtividade das atividades relativas ao sistema municipal de informação; \nIV - atualizar o mapeamento da Cidade e de outras informações "
def inc_dup_2adb5b4da87f7446_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "9f81d0f3ac4cedfbf125b1d35f9fba542350d767b052d9f268a714753fe89cc8", trechoExato := "", inicio := 118821, fim := 120204, linhaInicio := 2236, linhaFim := 2259, ponteiroJson := "", trechoPartes := [inc_dup_2adb5b4da87f7446_c0, inc_dup_2adb5b4da87f7446_c1, inc_dup_2adb5b4da87f7446_c2, inc_dup_2adb5b4da87f7446_c3, inc_dup_2adb5b4da87f7446_c4, inc_dup_2adb5b4da87f7446_c5, inc_dup_2adb5b4da87f7446_c6, inc_dup_2adb5b4da87f7446_c7, inc_dup_2adb5b4da87f7446_c8] }
private def inc_dup_2adb5b4da87f7446_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 152, lineCount := 3, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_2adb5b4da87f7446_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_2adb5b4da87f7446_c0 = some (inc_dup_2adb5b4da87f7446_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 312, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2adb5b4da87f7446_p1 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s0 inc_dup_2adb5b4da87f7446_c1 = some (inc_dup_2adb5b4da87f7446_s1, [(.texto, false), (.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 458, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2adb5b4da87f7446_p2 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s1 inc_dup_2adb5b4da87f7446_c2 = some (inc_dup_2adb5b4da87f7446_s2, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 640, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2adb5b4da87f7446_p3 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s2 inc_dup_2adb5b4da87f7446_c3 = some (inc_dup_2adb5b4da87f7446_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 787, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2adb5b4da87f7446_p4 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s3 inc_dup_2adb5b4da87f7446_c4 = some (inc_dup_2adb5b4da87f7446_s4, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 965, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2adb5b4da87f7446_p5 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s4 inc_dup_2adb5b4da87f7446_c5 = some (inc_dup_2adb5b4da87f7446_s5, [(.texto, false), (.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1129, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2adb5b4da87f7446_p6 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s5 inc_dup_2adb5b4da87f7446_c6 = some (inc_dup_2adb5b4da87f7446_s6, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1245, lineCount := 22, prevRefArt := true, prevRefSub := true }
private theorem inc_dup_2adb5b4da87f7446_p7 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s6 inc_dup_2adb5b4da87f7446_c7 = some (inc_dup_2adb5b4da87f7446_s7, [(.texto, false), (.texto, false), (.cabecalho .inciso 300 false, false)]) := by decide +kernel
private def inc_dup_2adb5b4da87f7446_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 114, Char.ofNat 116, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 101, Char.ofNat 112, Char.ofNat 97, Char.ofNat 109, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 116, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 1383, lineCount := 23, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_2adb5b4da87f7446_p8 : BrLaw.Evidencia.escanearParte inc_dup_2adb5b4da87f7446_s7 inc_dup_2adb5b4da87f7446_c8 = some (inc_dup_2adb5b4da87f7446_s8, [(.texto, false)]) := by decide +kernel
private theorem inc_dup_2adb5b4da87f7446_fim : BrLaw.Evidencia.finalizarScan inc_dup_2adb5b4da87f7446_s8 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem inc_dup_2adb5b4da87f7446 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_2adb5b4da87f7446_evidencia .inciso [100, 200, 300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_2adb5b4da87f7446_p8 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_2adb5b4da87f7446_s8))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_2adb5b4da87f7446_fim (by decide +kernel)

-- LO 994/2010 | verificada_no_kernel | Inciso duplicado em Art. 4: VI
def inc_dup_b40e72a1ad8b6fe2_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-06-24;994", sourceId := 162596752160, snapshot := "txt/162596752160.txt", sha256 := "76c7944c9e5845ae784a48ab3a3cf0cb42ca69eabe78933bed13a1b60e710525", trechoExato := "VI - manifestar-se. quando consultado pelo Poder Executivo Municipal, e\nVI - elaborar e alterar seu reglmento interno.", inicio := 3466, fim := 3584, linhaInicio := 65, linhaFim := 66, ponteiroJson := "" }
theorem inc_dup_b40e72a1ad8b6fe2 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_b40e72a1ad8b6fe2_evidencia .inciso [600] := by decide +kernel

end BrLaw.Achados.Mer
