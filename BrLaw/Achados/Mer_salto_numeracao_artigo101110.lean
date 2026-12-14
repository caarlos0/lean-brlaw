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

-- LO 1672/2021 | verificada_no_kernel | Salto na numeração de artigos: Art. 6 seguido de Art. 8
private def salto_art_c69ef57e6ff2b027_c0 : String := "Art. 6º - Cabe ao Presidente do Conselho Municipal de Educação, no prazo de 60 dias\nntes de findar o mandato dos conselheiros, comunicar às entidades sobre os prazos, e mobilizar\n"
private def salto_art_c69ef57e6ff2b027_c1 : String := "S instituições e órgãos que tem representação no colegiado, para convocação das assembleias\n\nu reuniões, para escolha ou indicação dos representantes para os novos mandatos de\n\n"
private def salto_art_c69ef57e6ff2b027_c2 : String := "- - 998-000 - Mercedes - PR\n\nDr. Oswaldo Cruz, 555 - Fone/Fax (45) 3256-8000 - CEP 85.\n\ne e-mail: mercedes(Qmercedes.pr.gov.br - CNPJ 95.719.373/0001-23\nwww.mercedes.pr.gov.br\n\n"
private def salto_art_c69ef57e6ff2b027_c3 : String := "2 ed o a SS SE a e a E a a cr a s\n\nO afastamento involuntário e injustificado da condição de conselheiro antes do\ntérmino do mandato, ou das condições e dos prazos esti\ndesignado.\n\n"
private def salto_art_c69ef57e6ff2b027_c4 : String := "pulados em Lei, para o qual tenha sido\n\nParágrafo único. Os Conselheiros que são representantes do Poder Executivo deverão\n"
private def salto_art_c69ef57e6ff2b027_c5 : String := "por seu cargo à disposição, toda vez que houver troca de Prefeito, devendo o novo Chefe do\nExecutivo se pronunciar sobre sua manutenção, ou opinar pela indicação de novos conselheiros,\n"
private def salto_art_c69ef57e6ff2b027_c6 : String := "apenas para completar os mandatos em curso, seguindo-se posteriormente o critério normal de\nsuas indicações e a duração de seus mandatos.\n\n"
private def salto_art_c69ef57e6ff2b027_c7 : String := "Art. 8º — A escolha dos conselheiros titulares e seus respectivos suplentes serão feita por"
def salto_art_c69ef57e6ff2b027_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2021-03-16;1672", sourceId := 849963277370, snapshot := "txt/849963277370.txt", sha256 := "1358f90ae5dc9f8f9fc118634987690917dd2f929275309f159ae903796701f5", trechoExato := "", inicio := 6282, fim := 7534, linhaInicio := 155, linhaFim := 182, ponteiroJson := "", trechoPartes := [salto_art_c69ef57e6ff2b027_c0, salto_art_c69ef57e6ff2b027_c1, salto_art_c69ef57e6ff2b027_c2, salto_art_c69ef57e6ff2b027_c3, salto_art_c69ef57e6ff2b027_c4, salto_art_c69ef57e6ff2b027_c5, salto_art_c69ef57e6ff2b027_c6, salto_art_c69ef57e6ff2b027_c7] }
private def salto_art_c69ef57e6ff2b027_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 179, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_art_c69ef57e6ff2b027_c0 = some (salto_art_c69ef57e6ff2b027_s0, [(.cabecalho .artigo 600 false, false), (.texto, false)]) := by decide +kernel
private def salto_art_c69ef57e6ff2b027_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 356, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p1 : BrLaw.Evidencia.escanearParte salto_art_c69ef57e6ff2b027_s0 salto_art_c69ef57e6ff2b027_c1 = some (salto_art_c69ef57e6ff2b027_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c69ef57e6ff2b027_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 533, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p2 : BrLaw.Evidencia.escanearParte salto_art_c69ef57e6ff2b027_s1 salto_art_c69ef57e6ff2b027_c2 = some (salto_art_c69ef57e6ff2b027_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c69ef57e6ff2b027_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 714, lineCount := 19, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p3 : BrLaw.Evidencia.escanearParte salto_art_c69ef57e6ff2b027_s2 salto_art_c69ef57e6ff2b027_c3 = some (salto_art_c69ef57e6ff2b027_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c69ef57e6ff2b027_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 837, lineCount := 22, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p4 : BrLaw.Evidencia.escanearParte salto_art_c69ef57e6ff2b027_s3 salto_art_c69ef57e6ff2b027_c4 = some (salto_art_c69ef57e6ff2b027_s4, [(.texto, false), (.texto, false), (.cabecalho .paragrafo 1 false, false)]) := by decide +kernel
private def salto_art_c69ef57e6ff2b027_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1022, lineCount := 24, prevRefArt := true, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p5 : BrLaw.Evidencia.escanearParte salto_art_c69ef57e6ff2b027_s4 salto_art_c69ef57e6ff2b027_c5 = some (salto_art_c69ef57e6ff2b027_s5, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c69ef57e6ff2b027_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1161, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p6 : BrLaw.Evidencia.escanearParte salto_art_c69ef57e6ff2b027_s5 salto_art_c69ef57e6ff2b027_c6 = some (salto_art_c69ef57e6ff2b027_s6, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_art_c69ef57e6ff2b027_f7 : List Char := [Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 116, Char.ofNat 105, Char.ofNat 101, Char.ofNat 102, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 114, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 99, Char.ofNat 101, Char.ofNat 112, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 117, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 117, Char.ofNat 116, Char.ofNat 105, Char.ofNat 116, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 114, Char.ofNat 105, Char.ofNat 101, Char.ofNat 104, Char.ofNat 108, Char.ofNat 101, Char.ofNat 115, Char.ofNat 110, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 104, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 65, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 186, Char.ofNat 56, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def salto_art_c69ef57e6ff2b027_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := salto_art_c69ef57e6ff2b027_f7 :: salto_art_c69ef57e6ff2b027_s6.curFragsRev, charCount := 1252, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem salto_art_c69ef57e6ff2b027_p7 : BrLaw.Evidencia.escanearParte salto_art_c69ef57e6ff2b027_s6 salto_art_c69ef57e6ff2b027_c7 = some (salto_art_c69ef57e6ff2b027_s7, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := salto_art_c69ef57e6ff2b027_s6) (p := salto_art_c69ef57e6ff2b027_c7) (frag := salto_art_c69ef57e6ff2b027_f7) (n := 91) (by decide +kernel) rfl (by decide)
private theorem salto_art_c69ef57e6ff2b027_fim : BrLaw.Evidencia.finalizarScan salto_art_c69ef57e6ff2b027_s7 = some (.cabecalho .artigo 800 false, false) := by decide +kernel
theorem salto_art_c69ef57e6ff2b027 : BrLaw.Evidencia.SaltoExtraidoConfere salto_art_c69ef57e6ff2b027_evidencia .artigo 600 800 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_art_c69ef57e6ff2b027_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_art_c69ef57e6ff2b027_s7)))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_art_c69ef57e6ff2b027_fim (by decide +kernel)

end BrLaw.Achados.Mer
