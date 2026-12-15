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

-- LO 4672/2018 | verificada_no_kernel | Inciso duplicado em Art. 4: I, II
private def inc_dup_72dd01ad9849ff01_c0 : String := "I- as atas relativas aos incisos II, II e IV do art. 3º, desta Lei;\nIH - o ato administrativo de nomeação do CAE; e\nII - a ata de eleição do Presidente e do Vice Presidente do Conselho.\n\n"
private def inc_dup_72dd01ad9849ff01_c1 : String := "$ 6º A presidência e a vice-presidência do CAE somente poderão ser exercidas pelos\nrepresentantes indicados nos incisos II, Il e IV do art. 3º desta Lei.\n\n"
private def inc_dup_72dd01ad9849ff01_c2 : String := "$7º O CAE terá um Presidente e um Vice-Presidente, eleitos dentre os membros titulares, por\n"
private def inc_dup_72dd01ad9849ff01_c3 : String := "no mínimo, 2/3 (dois terços) dos conselheiros titulares, em sessão plenária especialmente voltada para\n"
private def inc_dup_72dd01ad9849ff01_c4 : String := "este fim, com o mandato coincidente com o do Conselho, podendo ser reeleitos uma única vez\nconsecutiva.\n\n"
private def inc_dup_72dd01ad9849ff01_c5 : String := "$ 8º O Presidente e/ou o Vice-Presidente poderão ser destituídos, em conformidade com o\ndisposto no Regimento Interno do CAE, sendo imediatamente eleito (s) outro (s) membro (s).\n\nA\n\n"
private def inc_dup_72dd01ad9849ff01_c6 : String := "E Psfiuterea do Mianicipio de Hop do Tquaçu\n\nEE ESTADO DO PARANÁ\n\n= ——————.\nLei nº 4.672 — fl. 04\n\n"
private def inc_dup_72dd01ad9849ff01_c7 : String := "$ 9º Após a nomeação dos membros do CAE, as substituições dar-se-ão somente nos seguintes\ncasos:\n\nI - mediante renúncia expressa do conselheiro;\n"
private def inc_dup_72dd01ad9849ff01_c8 : String := "II - por deliberação do segmento representado;"
def inc_dup_72dd01ad9849ff01_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2018-11-14;4672", sourceId := 42, snapshot := "txt/42.txt", sha256 := "70fd18737ef305218e3be8e368fe4600f0b45a91fbc9c0b7eeff6593dbcc187e", trechoExato := "", inicio := 6645, fim := 7760, linhaInicio := 151, linhaFim := 179, ponteiroJson := "", trechoPartes := [inc_dup_72dd01ad9849ff01_c0, inc_dup_72dd01ad9849ff01_c1, inc_dup_72dd01ad9849ff01_c2, inc_dup_72dd01ad9849ff01_c3, inc_dup_72dd01ad9849ff01_c4, inc_dup_72dd01ad9849ff01_c5, inc_dup_72dd01ad9849ff01_c6, inc_dup_72dd01ad9849ff01_c7, inc_dup_72dd01ad9849ff01_c8] }
private def inc_dup_72dd01ad9849ff01_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 187, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_72dd01ad9849ff01_c0 = some (inc_dup_72dd01ad9849ff01_s0, [(.cabecalho .inciso 100 false, false), (.texto, false), (.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 342, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p1 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s0 inc_dup_72dd01ad9849ff01_c1 = some (inc_dup_72dd01ad9849ff01_s1, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 434, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p2 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s1 inc_dup_72dd01ad9849ff01_c2 = some (inc_dup_72dd01ad9849ff01_s2, [(.texto, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 537, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p3 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s2 inc_dup_72dd01ad9849ff01_c3 = some (inc_dup_72dd01ad9849ff01_s3, [(.texto, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 642, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p4 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s3 inc_dup_72dd01ad9849ff01_c4 = some (inc_dup_72dd01ad9849ff01_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 825, lineCount := 17, prevRefArt := true, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p5 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s4 inc_dup_72dd01ad9849ff01_c5 = some (inc_dup_72dd01ad9849ff01_s5, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 924, lineCount := 24, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p6 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s5 inc_dup_72dd01ad9849ff01_c6 = some (inc_dup_72dd01ad9849ff01_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1069, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p7 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s6 inc_dup_72dd01ad9849ff01_c7 = some (inc_dup_72dd01ad9849ff01_s7, [(.texto, false), (.texto, false), (.texto, false), (.cabecalho .inciso 100 false, false)]) := by decide +kernel
private def inc_dup_72dd01ad9849ff01_f8 : List Char := [Char.ofNat 59, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 103, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 114, Char.ofNat 101, Char.ofNat 98, Char.ofNat 105, Char.ofNat 108, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73]
private def inc_dup_72dd01ad9849ff01_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_72dd01ad9849ff01_f8 :: inc_dup_72dd01ad9849ff01_s7.curFragsRev, charCount := 1115, lineCount := 28, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_72dd01ad9849ff01_p8 : BrLaw.Evidencia.escanearParte inc_dup_72dd01ad9849ff01_s7 inc_dup_72dd01ad9849ff01_c8 = some (inc_dup_72dd01ad9849ff01_s8, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_72dd01ad9849ff01_s7) (p := inc_dup_72dd01ad9849ff01_c8) (frag := inc_dup_72dd01ad9849ff01_f8) (n := 46) (by decide +kernel) rfl (by decide)
private theorem inc_dup_72dd01ad9849ff01_fim : BrLaw.Evidencia.finalizarScan inc_dup_72dd01ad9849ff01_s8 = some (.cabecalho .inciso 200 false, false) := by decide +kernel
theorem inc_dup_72dd01ad9849ff01 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_72dd01ad9849ff01_evidencia .inciso [100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_72dd01ad9849ff01_p8 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_72dd01ad9849ff01_s8))))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_72dd01ad9849ff01_fim (by decide +kernel)

-- LO 4041/2012 | verificada_no_kernel | Inciso duplicado em Art. 14: II
def inc_dup_f8386c4c227f5a20_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2012-11-12;4041", sourceId := 2273, snapshot := "txt/2273.txt", sha256 := "d070e52ba568bbc947bc634ea4ca9cafaea7915422ad1029eb7f3a8e19e093b4", trechoExato := "II - um representante do Instituto Federal do Paraná — IFPR —, Campus Foz do Iguaçu;\nII - um representante do Instituto de Tecnologia Aplicada e Inovação — ITAI;", inicio := 12074, fim := 12235, linhaInicio := 336, linhaFim := 337, ponteiroJson := "" }
theorem inc_dup_f8386c4c227f5a20 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f8386c4c227f5a20_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Foz
