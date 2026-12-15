import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LC 131/2007 | verificada_no_kernel | Inciso duplicado em Art. 7: II
def inc_dup_4aeaad61ed2e2749_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2007-12-12;131", sourceId := 3745, snapshot := "txt/3745.txt", sha256 := "9af18717826c4f730fbce0af1561177ce5d8ba97ab12fbdfb8079e19388b587f", trechoExato := "II - aos requisitos comuns a todos os parcelamentos;\n\nII - ao dimensionamento das vias internas, de acesso e saída do loteamento;", inicio := 5514, fim := 5643, linhaInicio := 137, linhaFim := 139, ponteiroJson := "" }
theorem inc_dup_4aeaad61ed2e2749 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_4aeaad61ed2e2749_evidencia .inciso [200] := by decide +kernel

-- LC 207/2013 | verificada_no_kernel | Inciso duplicado em Art. 14: I
private def inc_dup_ee99a2948ff51099_c0 : String := "I - o julgamento poderá ser precedido de etapa de qualificação de propostas técnicas,\n"
private def inc_dup_ee99a2948ff51099_c1 : String := "desclassificando-se os licitantes que não alcançarem a pontuação mínima, os quais não participarão\ndas etapas seguintes;\n\n"
private def inc_dup_ee99a2948ff51099_c2 : String := "II - c julgamento poderá adotar como critérios, além dos previstos nos incisos Ie V, do art.\n15, da Lei Federal nº 8.987/1995, os seguintes:\n\n"
private def inc_dup_ee99a2948ff51099_c3 : String := "a) menor valor da contraprestação a ser paga pela Administração Pública;\n\nb) melhor proposta em razão da combinação do critério da alínea “a” com o de melhor\n"
private def inc_dup_ee99a2948ff51099_c4 : String := "técnica, de acordo com os pesos estabelecidos no edital;\n\nc) outros critérios a serem definidos pela Administração Pública.\n\n"
private def inc_dup_ee99a2948ff51099_c5 : String := "HI - o edital definirá a forma de apresentação das propostas econômicas, admitindo-se:\n\na) propostas escritas em envelopes lacrados; ou\n\n"
private def inc_dup_ee99a2948ff51099_c6 : String := "b) propostas escritas, seguidas de lances em viva voz; ou\n\nc) por meio eletrônico, como no pregão.\n\n"
private def inc_dup_ee99a2948ff51099_c7 : String := "IV - o edital poderá prever a possibilidade de saneamento de falhas, de complementação de\ninsuficiências ou ainda de correções de caráter formal no curso do procedimento, desde que o\n"
private def inc_dup_ee99a2948ff51099_c8 : String := "licitante possa satisfazer as exigências dentro do prazo fixado no instrumento convocatório.\n\n$ 1º Na hipótese da alínea “b”, do inciso III, do caput deste artigo:\n\n"
private def inc_dup_ee99a2948ff51099_c9 : String := "I - os lances em viva voz serão sempre oferecidos na ordem inversa da classificação das"
def inc_dup_ee99a2948ff51099_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2013-07-16;207", sourceId := 2445, snapshot := "txt/2445.txt", sha256 := "862f0dd09a9e12fffd219a24c01cf53280b0a80ed6b7adb5965502d80c568fd0", trechoExato := "", inicio := 15885, fim := 17190, linhaInicio := 387, linhaFim := 415, ponteiroJson := "", trechoPartes := [inc_dup_ee99a2948ff51099_c0, inc_dup_ee99a2948ff51099_c1, inc_dup_ee99a2948ff51099_c2, inc_dup_ee99a2948ff51099_c3, inc_dup_ee99a2948ff51099_c4, inc_dup_ee99a2948ff51099_c5, inc_dup_ee99a2948ff51099_c6, inc_dup_ee99a2948ff51099_c7, inc_dup_ee99a2948ff51099_c8, inc_dup_ee99a2948ff51099_c9] }
private def inc_dup_ee99a2948ff51099_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 86, lineCount := 1, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_ee99a2948ff51099_c0 = some (inc_dup_ee99a2948ff51099_s0, [(.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 208, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p1 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s0 inc_dup_ee99a2948ff51099_c1 = some (inc_dup_ee99a2948ff51099_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 350, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p2 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s1 inc_dup_ee99a2948ff51099_c2 = some (inc_dup_ee99a2948ff51099_s2, [(.cabecalho .inciso 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 508, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p3 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s2 inc_dup_ee99a2948ff51099_c3 = some (inc_dup_ee99a2948ff51099_s3, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 633, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p4 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s3 inc_dup_ee99a2948ff51099_c4 = some (inc_dup_ee99a2948ff51099_s4, [(.texto, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 770, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p5 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s4 inc_dup_ee99a2948ff51099_c5 = some (inc_dup_ee99a2948ff51099_s5, [(.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 870, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p6 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s5 inc_dup_ee99a2948ff51099_c6 = some (inc_dup_ee99a2948ff51099_s6, [(.cabecalho .alinea 200 false, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1053, lineCount := 24, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p7 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s6 inc_dup_ee99a2948ff51099_c7 = some (inc_dup_ee99a2948ff51099_s7, [(.cabecalho .inciso 400 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1218, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p8 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s7 inc_dup_ee99a2948ff51099_c8 = some (inc_dup_ee99a2948ff51099_s8, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_ee99a2948ff51099_f9 : List Char := [Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 115, Char.ofNat 115, Char.ofNat 97, Char.ofNat 108, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 115, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 100, Char.ofNat 114, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 101, Char.ofNat 102, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 109, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 122, Char.ofNat 111, Char.ofNat 118, Char.ofNat 32, Char.ofNat 97, Char.ofNat 118, Char.ofNat 105, Char.ofNat 118, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 99, Char.ofNat 110, Char.ofNat 97, Char.ofNat 108, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73]
private def inc_dup_ee99a2948ff51099_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_ee99a2948ff51099_f9 :: inc_dup_ee99a2948ff51099_s8.curFragsRev, charCount := 1305, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_ee99a2948ff51099_p9 : BrLaw.Evidencia.escanearParte inc_dup_ee99a2948ff51099_s8 inc_dup_ee99a2948ff51099_c9 = some (inc_dup_ee99a2948ff51099_s9, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_ee99a2948ff51099_s8) (p := inc_dup_ee99a2948ff51099_c9) (frag := inc_dup_ee99a2948ff51099_f9) (n := 87) (by decide +kernel) rfl (by decide)
private theorem inc_dup_ee99a2948ff51099_fim : BrLaw.Evidencia.finalizarScan inc_dup_ee99a2948ff51099_s9 = some (.cabecalho .inciso 100 false, false) := by decide +kernel
theorem inc_dup_ee99a2948ff51099 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_ee99a2948ff51099_evidencia .inciso [100] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_ee99a2948ff51099_p9 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_ee99a2948ff51099_s9)))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_ee99a2948ff51099_fim (by decide +kernel)

end BrLaw.Achados.Foz
