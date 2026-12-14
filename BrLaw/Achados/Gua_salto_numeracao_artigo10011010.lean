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

-- LO 1890/2014 | verificada_no_kernel | Salto na numeração de artigos: Art. 68 seguido de Art. 70
private def salto_art_43410d1f9c3e42ef_c0 : String := "Art. 68. O bem tombado não poderá ser descaracterizado, sem prévia aprovação do\nCOMPAC.\n\n8 1º. A restauração reparação ou adequação do bem tombado, somente poderá ser feita\n"
private def salto_art_43410d1f9c3e42ef_c1 : String := "em cumprimento aos parâmetros estabelecidos na decisão do COMPAC cabendo a Diretoria de Cultura da\n"
private def salto_art_43410d1f9c3e42ef_c2 : String := "Secretaria Municipal de Educação e Cultura ou seu equivalente, a conveniente orientação e acompanhamento\n\nde sua execução.\n\n"
private def salto_art_43410d1f9c3e42ef_c3 : String := "& 22. Havendo dúvidas às prescrições do COMPAC, deverá haver novo pronunciamento\n"
private def salto_art_43410d1f9c3e42ef_c4 : String := "que, em caso de urgência, poderá ser feito, ad referendum, pela Diretoria de Cultura da Secretaria Municipal de\nEducação e Cultura ou seu equivalente.\n\n"
private def salto_art_43410d1f9c3e42ef_c5 : String := "- Art. 69. As construções, demolições, paisagismo, no entorno do bem tombado deverão\n"
private def salto_art_43410d1f9c3e42ef_c6 : String := "seguir as restrições impostas por ocasião do tombamento. Em caso de dúvida ou omissão deverá ser ouvido o\n\nCOMPAC.\n\n"
private def salto_art_43410d1f9c3e42ef_c7 : String := "Art. 70. Ouvido o COMPAC, a Diretoria de Cultura da Secretaria Municipal de Educação e"
def salto_art_43410d1f9c3e42ef_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2014-06-30;1890", sourceId := 124, snapshot := "txt/124.txt", sha256 := "12ee9ad832163ef06f02fdebe8ed1fe75f715a70b62518fd95135be6c3089ef5", trechoExato := "", inicio := 43510, fim := 44426, linhaInicio := 1044, linhaFim := 1062, ponteiroJson := "", trechoPartes := [salto_art_43410d1f9c3e42ef_c0, salto_art_43410d1f9c3e42ef_c1, salto_art_43410d1f9c3e42ef_c2, salto_art_43410d1f9c3e42ef_c3, salto_art_43410d1f9c3e42ef_c4, salto_art_43410d1f9c3e42ef_c5, salto_art_43410d1f9c3e42ef_c6, salto_art_43410d1f9c3e42ef_c7] }
private def salto_art_43410d1f9c3e42ef_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 173, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_art_43410d1f9c3e42ef_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_43410d1f9c3e42ef_c0 = some (salto_art_43410d1f9c3e42ef_s0, [(.cabecalho .artigo 6800 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_43410d1f9c3e42ef_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 272, lineCount := 5, prevRefArt := true, prevRefSub := true }
private theorem salto_art_43410d1f9c3e42ef_p1 : BrLaw.Evidencia.escanearParte salto_art_43410d1f9c3e42ef_s0 salto_art_43410d1f9c3e42ef_c1 = some (salto_art_43410d1f9c3e42ef_s1, [(.texto, false)]) := by decide +kernel
private def salto_art_43410d1f9c3e42ef_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 396, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem salto_art_43410d1f9c3e42ef_p2 : BrLaw.Evidencia.escanearParte salto_art_43410d1f9c3e42ef_s1 salto_art_43410d1f9c3e42ef_c2 = some (salto_art_43410d1f9c3e42ef_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_43410d1f9c3e42ef_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 477, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_43410d1f9c3e42ef_p3 : BrLaw.Evidencia.escanearParte salto_art_43410d1f9c3e42ef_s2 salto_art_43410d1f9c3e42ef_c3 = some (salto_art_43410d1f9c3e42ef_s3, [(.texto, false)]) := by decide +kernel
private def salto_art_43410d1f9c3e42ef_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 629, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_43410d1f9c3e42ef_p4 : BrLaw.Evidencia.escanearParte salto_art_43410d1f9c3e42ef_s3 salto_art_43410d1f9c3e42ef_c4 = some (salto_art_43410d1f9c3e42ef_s4, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_43410d1f9c3e42ef_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 714, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_art_43410d1f9c3e42ef_p5 : BrLaw.Evidencia.escanearParte salto_art_43410d1f9c3e42ef_s4 salto_art_43410d1f9c3e42ef_c5 = some (salto_art_43410d1f9c3e42ef_s5, [(.texto, false)]) := by decide +kernel
private def salto_art_43410d1f9c3e42ef_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 830, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem salto_art_43410d1f9c3e42ef_p6 : BrLaw.Evidencia.escanearParte salto_art_43410d1f9c3e42ef_s5 salto_art_43410d1f9c3e42ef_c6 = some (salto_art_43410d1f9c3e42ef_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_43410d1f9c3e42ef_f7 : List Char := [Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 117, Char.ofNat 100, Char.ofNat 69, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 116, Char.ofNat 108, Char.ofNat 117, Char.ofNat 67, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 67, Char.ofNat 65, Char.ofNat 80, Char.ofNat 77, Char.ofNat 79, Char.ofNat 67, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 118, Char.ofNat 117, Char.ofNat 79, Char.ofNat 32, Char.ofNat 46, Char.ofNat 48, Char.ofNat 55, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_43410d1f9c3e42ef_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_43410d1f9c3e42ef_f7 :: salto_art_43410d1f9c3e42ef_s6.curFragsRev, charCount := 916, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem salto_art_43410d1f9c3e42ef_p7 : BrLaw.Evidencia.escanearParte salto_art_43410d1f9c3e42ef_s6 salto_art_43410d1f9c3e42ef_c7 = some (salto_art_43410d1f9c3e42ef_s7, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_43410d1f9c3e42ef_s6) (p := salto_art_43410d1f9c3e42ef_c7) (frag := salto_art_43410d1f9c3e42ef_f7) (n := 86) (by decide +kernel) rfl (by decide)
private theorem salto_art_43410d1f9c3e42ef_fim : BrLaw.Evidencia.finalizarScan salto_art_43410d1f9c3e42ef_s7 = some (.cabecalho .artigo 7000 false, false) := by decide +kernel
theorem salto_art_43410d1f9c3e42ef : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_43410d1f9c3e42ef_evidencia .artigo 6800 7000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_43410d1f9c3e42ef_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_43410d1f9c3e42ef_s7)))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_43410d1f9c3e42ef_fim (by decide +kernel)

end BrLaw.Achados.Gua
