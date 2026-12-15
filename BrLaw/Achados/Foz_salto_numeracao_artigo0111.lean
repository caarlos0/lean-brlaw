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

-- LO 2841/2003 | verificada_no_kernel | Salto na numeração de artigos: Art. 7 seguido de Art. 10
private def salto_art_35a039e507c7a727_c0 : String := "Art. 7º Os estabelecimentos a que se refere o artigo 1º desta Lei, estão sujeitos\nao cumprimento das normas municipais sobre coleta, coleta seletiva e disposição final de\n"
private def salto_art_35a039e507c7a727_c1 : String := "resíduos sólidos, conforme legislação específica.\n\nLitera de Manicfpio de Hey do Iguaço\n\nESTADO DO PARANÁ\n\n..Leinº 2.841 — fls. 03\n\n"
private def salto_art_35a039e507c7a727_c2 : String := "Parágrafo único. Entende-se por serviços de hotelaria eventualmente prestados,\nos serviços de lavanderia, sauna e salas de jogos.\n\n"
private def salto_art_35a039e507c7a727_c3 : String := "e Art. 9º O Poder Executivo poderá regulamentar esta Lei, sendo a Secretaria\nMunicipal da Fazenda, através do setor competente, o órgão responsável pelo seu fiel\n\ncumprimento.\n\n"
private def salto_art_35a039e507c7a727_c4 : String := "Art. 10. As despesas com a execução desta Lei correrão à conta das dotações"
def salto_art_35a039e507c7a727_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-11-21;2841", sourceId := 5003, snapshot := "txt/5003.txt", sha256 := "3f4cac03fedee6b16e2d7ef60f0cfd2c1d37e6d86b0ac83dce1c3d87a2c668b9", trechoExato := "", inicio := 3643, fim := 4329, linhaInicio := 87, linhaFim := 105, ponteiroJson := "", trechoPartes := [salto_art_35a039e507c7a727_c0, salto_art_35a039e507c7a727_c1, salto_art_35a039e507c7a727_c2, salto_art_35a039e507c7a727_c3, salto_art_35a039e507c7a727_c4] }
private def salto_art_35a039e507c7a727_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 171, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_35a039e507c7a727_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_35a039e507c7a727_c0 = some (salto_art_35a039e507c7a727_s0, [(.cabecalho .artigo 700 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_35a039e507c7a727_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 303, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_art_35a039e507c7a727_p1 : BrLaw.Evidencia.escanearParte salto_art_35a039e507c7a727_s0 salto_art_35a039e507c7a727_c1 = some (salto_art_35a039e507c7a727_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_35a039e507c7a727_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 434, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_35a039e507c7a727_p2 : BrLaw.Evidencia.escanearParte salto_art_35a039e507c7a727_s1 salto_art_35a039e507c7a727_c2 = some (salto_art_35a039e507c7a727_s2, [(.cabecalho .paragrafo 1 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_35a039e507c7a727_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 611, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem salto_art_35a039e507c7a727_p3 : BrLaw.Evidencia.escanearParte salto_art_35a039e507c7a727_s2 salto_art_35a039e507c7a727_c3 = some (salto_art_35a039e507c7a727_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_35a039e507c7a727_f4 : List Char := [Char.ofNat 115, Char.ofNat 101, Char.ofNat 245, Char.ofNat 231, Char.ofNat 97, Char.ofNat 116, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 115, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 65, Char.ofNat 32, Char.ofNat 46, Char.ofNat 48, Char.ofNat 49, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_35a039e507c7a727_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_35a039e507c7a727_f4 :: salto_art_35a039e507c7a727_s3.curFragsRev, charCount := 686, lineCount := 18, prevRefArt := false, prevRefSub := false }
private theorem salto_art_35a039e507c7a727_p4 : BrLaw.Evidencia.escanearParte salto_art_35a039e507c7a727_s3 salto_art_35a039e507c7a727_c4 = some (salto_art_35a039e507c7a727_s4, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_35a039e507c7a727_s3) (p := salto_art_35a039e507c7a727_c4) (frag := salto_art_35a039e507c7a727_f4) (n := 75) (by decide +kernel) rfl (by decide)
private theorem salto_art_35a039e507c7a727_fim : BrLaw.Evidencia.finalizarScan salto_art_35a039e507c7a727_s4 = some (.cabecalho .artigo 1000 false, false) := by decide +kernel
theorem salto_art_35a039e507c7a727 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_35a039e507c7a727_evidencia .artigo 700 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_35a039e507c7a727_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_35a039e507c7a727_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_35a039e507c7a727_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_35a039e507c7a727_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_35a039e507c7a727_p4 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_35a039e507c7a727_s4))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_35a039e507c7a727_fim (by decide +kernel)

end BrLaw.Achados.Foz
