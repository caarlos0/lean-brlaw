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

-- LO 47/2018 | verificada_no_kernel | Alínea duplicada em Art. 3, inciso I: a), b), c)
private def ali_dup_4dcbdc725d273f82_c0 : String := "a) Receitas de Alienações de Ativos - fonte 501, no valor de R$\n32.780,00 (trinta e dois mil setecentos e oitenta reais);\n\nb) Convênio nº 118/2015 SEDS/FIA Programa Acolhimento\n"
private def ali_dup_4dcbdc725d273f82_c1 : String := "Institucional - fonte 10094, no valor de R$ 6.658,55 (seis mil seiscentos e\ncinquenta e oito reais e cinquenta e cinco centavos);\n\nc) Convênio nº 117/2015 SEDS/FIA Programa Acolhimento\n"
private def ali_dup_4dcbdc725d273f82_c2 : String := "Institucional - fonte 10104, no valor de R$ 13.902,12 (treze mil novecentos e dois\nreais e doze centavos).\n\nHI - transferência de recursos financeiros provenientes das seguintes\nfontes:\n\n"
private def ali_dup_4dcbdc725d273f82_c3 : String := "a) Bloco de Investimento na Rede de Serviços Públicos de Saúde -\nfonte 518, no valor de R$ 80.000,00 (oitenta mil reais);\n\nb) Convênio com o Ministério da Agricultura, Pecuária e\n"
private def ali_dup_4dcbdc725d273f82_c4 : String := "Abastecimento, para pavimentação da Linha Carvalho - fonte 10114, no valor de\nR$ 11.430,00 (onze mil quatrocentos e trinta reais);\n\n"
private def ali_dup_4dcbdc725d273f82_c5 : String := "c) Convênio com a CAIXA - Programa Minha Casa Minha Vida -"
def ali_dup_4dcbdc725d273f82_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-06-29;47", sourceId := 1206, snapshot := "txt/1206.txt", sha256 := "6636d0213ce4e23e6b97f36e6e74762bfa587294487e9ce86399406c39a7ba7f", trechoExato := "", inicio := 19333, fim := 20251, linhaInicio := 268, linhaFim := 289, ponteiroJson := "", trechoPartes := [ali_dup_4dcbdc725d273f82_c0, ali_dup_4dcbdc725d273f82_c1, ali_dup_4dcbdc725d273f82_c2, ali_dup_4dcbdc725d273f82_c3, ali_dup_4dcbdc725d273f82_c4, ali_dup_4dcbdc725d273f82_c5] }
private def ali_dup_4dcbdc725d273f82_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 177, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4dcbdc725d273f82_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_4dcbdc725d273f82_c0 = some (ali_dup_4dcbdc725d273f82_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def ali_dup_4dcbdc725d273f82_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 362, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4dcbdc725d273f82_p1 : BrLaw.Evidencia.escanearParte ali_dup_4dcbdc725d273f82_s0 ali_dup_4dcbdc725d273f82_c1 = some (ali_dup_4dcbdc725d273f82_s1, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 300 false, false)]) := by decide +kernel
private def ali_dup_4dcbdc725d273f82_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 549, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4dcbdc725d273f82_p2 : BrLaw.Evidencia.escanearParte ali_dup_4dcbdc725d273f82_s1 ali_dup_4dcbdc725d273f82_c2 = some (ali_dup_4dcbdc725d273f82_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4dcbdc725d273f82_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 728, lineCount := 18, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_4dcbdc725d273f82_p3 : BrLaw.Evidencia.escanearParte ali_dup_4dcbdc725d273f82_s2 ali_dup_4dcbdc725d273f82_c3 = some (ali_dup_4dcbdc725d273f82_s3, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def ali_dup_4dcbdc725d273f82_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 860, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4dcbdc725d273f82_p4 : BrLaw.Evidencia.escanearParte ali_dup_4dcbdc725d273f82_s3 ali_dup_4dcbdc725d273f82_c4 = some (ali_dup_4dcbdc725d273f82_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_4dcbdc725d273f82_f5 : List Char := [Char.ofNat 45, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 86, Char.ofNat 32, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 115, Char.ofNat 97, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 104, Char.ofNat 110, Char.ofNat 105, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 65, Char.ofNat 88, Char.ofNat 73, Char.ofNat 65, Char.ofNat 67, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 110, Char.ofNat 234, Char.ofNat 118, Char.ofNat 110, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 41, Char.ofNat 99]
private def ali_dup_4dcbdc725d273f82_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_4dcbdc725d273f82_f5 :: ali_dup_4dcbdc725d273f82_s4.curFragsRev, charCount := 918, lineCount := 21, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_4dcbdc725d273f82_p5 : BrLaw.Evidencia.escanearParte ali_dup_4dcbdc725d273f82_s4 ali_dup_4dcbdc725d273f82_c5 = some (ali_dup_4dcbdc725d273f82_s5, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_4dcbdc725d273f82_s4) (p := ali_dup_4dcbdc725d273f82_c5) (frag := ali_dup_4dcbdc725d273f82_f5) (n := 58) (by decide +kernel) rfl (by decide)
private theorem ali_dup_4dcbdc725d273f82_fim : BrLaw.Evidencia.finalizarScan ali_dup_4dcbdc725d273f82_s5 = some (.cabecalho .alinea 300 false, false) := by decide +kernel
theorem ali_dup_4dcbdc725d273f82 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_4dcbdc725d273f82_evidencia .alinea [100, 200, 300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4dcbdc725d273f82_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4dcbdc725d273f82_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4dcbdc725d273f82_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4dcbdc725d273f82_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4dcbdc725d273f82_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_4dcbdc725d273f82_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_4dcbdc725d273f82_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_4dcbdc725d273f82_fim (by decide +kernel)

end BrLaw.Achados.Tol
