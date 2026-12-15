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

-- LO 3708/2010 | verificada_no_kernel | Salto na numeração de incisos em Art. 3: II seguido de IV
private def salto_inc_87c057e696d54cbf_c0 : String := "II - garantir o atendimento às necessidades educacionais especiais de alunos surdos, desde\na educação infantil, nas salas de aula e, também, em salas de recursos específicos, em turno\n"
private def salto_inc_87c057e696d54cbf_c1 : String := "contrário ao da escolarização regular;\n\nIV - apoiar, na comunidade escolar, o uso e a difusão de LIBRAS entre professores, alunos,"
def salto_inc_87c057e696d54cbf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2010-06-09;3708", sourceId := 4197, snapshot := "txt/4197.txt", sha256 := "460bc501d24d61777e341ad015ef17b6804dfe136c4208b22f9d7b3b24a1f764", trechoExato := "", inicio := 2194, fim := 2508, linhaInicio := 62, linhaFim := 66, ponteiroJson := "", trechoPartes := [salto_inc_87c057e696d54cbf_c0, salto_inc_87c057e696d54cbf_c1] }
private def salto_inc_87c057e696d54cbf_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 184, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_87c057e696d54cbf_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_87c057e696d54cbf_c0 = some (salto_inc_87c057e696d54cbf_s0, [(.cabecalho .inciso 200 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_87c057e696d54cbf_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 44, Char.ofNat 115, Char.ofNat 111, Char.ofNat 110, Char.ofNat 117, Char.ofNat 108, Char.ofNat 97, Char.ofNat 32, Char.ofNat 44, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 111, Char.ofNat 115, Char.ofNat 115, Char.ofNat 101, Char.ofNat 102, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 101, Char.ofNat 114, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 83, Char.ofNat 65, Char.ofNat 82, Char.ofNat 66, Char.ofNat 73, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 115, Char.ofNat 117, Char.ofNat 102, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 32, Char.ofNat 111, Char.ofNat 115, Char.ofNat 117, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 44, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 44, Char.ofNat 114, Char.ofNat 97, Char.ofNat 105, Char.ofNat 111, Char.ofNat 112, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 86, Char.ofNat 73]], charCount := 314, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_87c057e696d54cbf_p1 : BrLaw.Evidencia.escanearParte salto_inc_87c057e696d54cbf_s0 salto_inc_87c057e696d54cbf_c1 = some (salto_inc_87c057e696d54cbf_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_87c057e696d54cbf_fim : BrLaw.Evidencia.finalizarScan salto_inc_87c057e696d54cbf_s1 = some (.cabecalho .inciso 400 false, false) := by decide +kernel
theorem salto_inc_87c057e696d54cbf : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_87c057e696d54cbf_evidencia .inciso 200 400 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_87c057e696d54cbf_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_87c057e696d54cbf_p1 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_87c057e696d54cbf_s1)))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_87c057e696d54cbf_fim (by decide +kernel)

end BrLaw.Achados.Foz
