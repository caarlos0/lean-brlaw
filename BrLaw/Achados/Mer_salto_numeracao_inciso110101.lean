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

-- LO 1432/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 7: I seguido de IV
private def salto_inc_293bb28a0ec39b7d_c0 : String := "I - garantir a composi<;ao minima das Equipes de Aten<;ao Basica (incluindo a\nequipe     de    saude   bucal)    participantes     do      Programa,    com     seus   profissionais\n"
private def salto_inc_293bb28a0ec39b7d_c1 : String := "devidamente      cadastrados      no   Cadastro    Nacional     dos    Estabelecimentos de     Saude\n(CNES);\n\n\n"
private def salto_inc_293bb28a0ec39b7d_c2 : String := "         11 - garantir oferta minima de a<;öes de saude para a popula<;ao coberta por cada\nEquipe de Saude da Familia e Equipe de Saude da Familia com Saude Bucal, de\n"
private def salto_inc_293bb28a0ec39b7d_c3 : String := "acordo     com   a   Politica   Nacional   de     Aten<;ao    Basica     (PNAB)   e   traduzidas   nos\nindicadores e padröes de qualidade definidos pelo Programa;\n\n\n"
private def salto_inc_293bb28a0ec39b7d_c4 : String := "         111 - realizar pactua<;ao com os profissionais das equipes de Aten<;ao Basica,\nEquipes de Saude da Familia e Equipes de Saude da Familia com Saude Bucal, para\n"
private def salto_inc_293bb28a0ec39b7d_c5 : String := "recontratualizar a participa<;ao no PMAQ;\n\n\n         IV - aplicar os recursos do Programa em a<;öes que promovam a qualifica<;ao da"
def salto_inc_293bb28a0ec39b7d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2017-03-15;1432", sourceId := 119041380032, snapshot := "txt/119041380032.txt", sha256 := "8a8259a01412163d97b27ece7676b6c69a20a279e60b38b1f6ed380e2d432685", trechoExato := "", inicio := 7000, fim := 7923, linhaInicio := 160, linhaFim := 177, ponteiroJson := "", trechoPartes := [salto_inc_293bb28a0ec39b7d_c0, salto_inc_293bb28a0ec39b7d_c1, salto_inc_293bb28a0ec39b7d_c2, salto_inc_293bb28a0ec39b7d_c3, salto_inc_293bb28a0ec39b7d_c4, salto_inc_293bb28a0ec39b7d_c5] }
private def salto_inc_293bb28a0ec39b7d_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 181, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_293bb28a0ec39b7d_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_293bb28a0ec39b7d_c0 = some (salto_inc_293bb28a0ec39b7d_s0, [(.cabecalho .inciso 100 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_293bb28a0ec39b7d_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 292, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_293bb28a0ec39b7d_p1 : BrLaw.Evidencia.escanearParte salto_inc_293bb28a0ec39b7d_s0 salto_inc_293bb28a0ec39b7d_c1 = some (salto_inc_293bb28a0ec39b7d_s1, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_293bb28a0ec39b7d_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 459, lineCount := 8, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_293bb28a0ec39b7d_p2 : BrLaw.Evidencia.escanearParte salto_inc_293bb28a0ec39b7d_s1 salto_inc_293bb28a0ec39b7d_c2 = some (salto_inc_293bb28a0ec39b7d_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_293bb28a0ec39b7d_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 624, lineCount := 12, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_293bb28a0ec39b7d_p3 : BrLaw.Evidencia.escanearParte salto_inc_293bb28a0ec39b7d_s2 salto_inc_293bb28a0ec39b7d_c3 = some (salto_inc_293bb28a0ec39b7d_s3, [(.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_293bb28a0ec39b7d_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 792, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_293bb28a0ec39b7d_p4 : BrLaw.Evidencia.escanearParte salto_inc_293bb28a0ec39b7d_s3 salto_inc_293bb28a0ec39b7d_c4 = some (salto_inc_293bb28a0ec39b7d_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_293bb28a0ec39b7d_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 59, Char.ofNat 60, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 102, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 97, Char.ofNat 118, Char.ofNat 111, Char.ofNat 109, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 246, Char.ofNat 59, Char.ofNat 60, Char.ofNat 97, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 97, Char.ofNat 114, Char.ofNat 103, Char.ofNat 111, Char.ofNat 114, Char.ofNat 80, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 115, Char.ofNat 114, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 115, Char.ofNat 111, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 108, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]], charCount := 923, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_293bb28a0ec39b7d_p5 : BrLaw.Evidencia.escanearParte salto_inc_293bb28a0ec39b7d_s4 salto_inc_293bb28a0ec39b7d_c5 = some (salto_inc_293bb28a0ec39b7d_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_293bb28a0ec39b7d_fim : BrLaw.Evidencia.finalizarScan salto_inc_293bb28a0ec39b7d_s5 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_293bb28a0ec39b7d : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_293bb28a0ec39b7d_evidencia .inciso 100 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_293bb28a0ec39b7d_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_293bb28a0ec39b7d_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_293bb28a0ec39b7d_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_293bb28a0ec39b7d_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_293bb28a0ec39b7d_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_293bb28a0ec39b7d_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_293bb28a0ec39b7d_s5)))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_293bb28a0ec39b7d_fim (by decide +kernel)

-- LO 890/2009 | verificada_no_kernel | Salto na numeração de incisos em Art. 1: XIII seguido de XIX
def salto_inc_cbf5953ea593eec9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-08-13;890", sourceId := 737182302436, snapshot := "txt/737182302436.txt", sha256 := "90928ca030c3a5d7ac95200e37146dd3f2739784e3ceff1f91e0d571a5461d17", trechoExato := "XIII - dos órgãos de imprensa local;\n\nXIX - dos clubes de serviço e demais parceiros.                  '-------", inicio := 2480, fim := 2591, linhaInicio := 55, linhaFim := 57, ponteiroJson := "" }
theorem salto_inc_cbf5953ea593eec9 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_cbf5953ea593eec9_evidencia .inciso 1300 1900 := by decide +kernel

-- LO 994/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: IV seguido de VI
def salto_inc_f711d6cdf9b099d0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-06-24;994", sourceId := 162596752160, snapshot := "txt/162596752160.txt", sha256 := "22934ffd4aa719327538daa4abee20655df32953098d5c3b1608868489cb9267", trechoExato := "IV - buscar constantemente a formac;:ao de parcerlas entre entidades Iigadas ao\nsetor agropecuario;\n\n\n       VI - manifestar-se. quando consultado pelo Poder Executivo Municipal, e", inicio := 4520, fim := 4700, linhaInicio := 116, linhaFim := 120, ponteiroJson := "" }
theorem salto_inc_f711d6cdf9b099d0 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_f711d6cdf9b099d0_evidencia .inciso 400 600 := by decide +kernel

end BrLaw.Achados.Mer
