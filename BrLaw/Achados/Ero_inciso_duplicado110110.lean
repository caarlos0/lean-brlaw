import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3444/2025 | verificada_no_kernel | Inciso duplicado em Art. 26: IX
private def inc_dup_c67db119b0094f77_c0 : String := "IX - atender ou mandar atender, durante o expediente, as pessoas que os procurarem\npara tratar de assuntos de serviço;\nX - abonar faltas e atrasos dos servidores sob sua subordinação;\n"
private def inc_dup_c67db119b0094f77_c1 : String := "XI - remeter ou fazer remeter ao arquivo da Prefeitura, todos os processos e papéis\ndevidamente ultimados e requisitar aqueles que interessem aos respectivos órgãos;\n"
private def inc_dup_c67db119b0094f77_c2 : String := "XII - manter os registros das atividades das respectivas unidades administrativas;\nXIII - fazer cumprir, rigorosamente, o horário de trabalho do pessoal a seu encargo;\n"
private def inc_dup_c67db119b0094f77_c3 : String := "IX - propor ao nível de direção imediatamente superior a realização de sindicâncias para"
def inc_dup_c67db119b0094f77_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-01-16;3444", sourceId := 698, snapshot := "txt/698.txt", sha256 := "d76d941de8938c8c5620f8ca2a92d32a85f3e946b3f2dc4e2362c89896563796", trechoExato := "", inicio := 74792, fim := 75398, linhaInicio := 1223, linhaFim := 1230, ponteiroJson := "", trechoPartes := [inc_dup_c67db119b0094f77_c0, inc_dup_c67db119b0094f77_c1, inc_dup_c67db119b0094f77_c2, inc_dup_c67db119b0094f77_c3] }
private def inc_dup_c67db119b0094f77_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 184, lineCount := 3, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c67db119b0094f77_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_c67db119b0094f77_c0 = some (inc_dup_c67db119b0094f77_s0, [(.cabecalho .inciso 900 false, false), (.texto, false), (.cabecalho .inciso 1000 false, false)]) := by decide +kernel
private def inc_dup_c67db119b0094f77_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 350, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c67db119b0094f77_p1 : BrLaw.Evidencia.escanearParte inc_dup_c67db119b0094f77_s0 inc_dup_c67db119b0094f77_c1 = some (inc_dup_c67db119b0094f77_s1, [(.cabecalho .inciso 1100 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_c67db119b0094f77_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 518, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c67db119b0094f77_p2 : BrLaw.Evidencia.escanearParte inc_dup_c67db119b0094f77_s1 inc_dup_c67db119b0094f77_c2 = some (inc_dup_c67db119b0094f77_s2, [(.cabecalho .inciso 1200 false, false), (.cabecalho .inciso 1300 false, false)]) := by decide +kernel
private def inc_dup_c67db119b0094f77_f3 : List Char := [Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 226, Char.ofNat 99, Char.ofNat 105, Char.ofNat 100, Char.ofNat 110, Char.ofNat 105, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 108, Char.ofNat 97, Char.ofNat 101, Char.ofNat 114, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 105, Char.ofNat 114, Char.ofNat 101, Char.ofNat 112, Char.ofNat 117, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 109, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 100, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 108, Char.ofNat 101, Char.ofNat 118, Char.ofNat 237, Char.ofNat 110, Char.ofNat 32, Char.ofNat 111, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 112, Char.ofNat 111, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 88, Char.ofNat 73]
private def inc_dup_c67db119b0094f77_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_c67db119b0094f77_f3 :: inc_dup_c67db119b0094f77_s2.curFragsRev, charCount := 606, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_c67db119b0094f77_p3 : BrLaw.Evidencia.escanearParte inc_dup_c67db119b0094f77_s2 inc_dup_c67db119b0094f77_c3 = some (inc_dup_c67db119b0094f77_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_c67db119b0094f77_s2) (p := inc_dup_c67db119b0094f77_c3) (frag := inc_dup_c67db119b0094f77_f3) (n := 88) (by decide +kernel) rfl (by decide)
private theorem inc_dup_c67db119b0094f77_fim : BrLaw.Evidencia.finalizarScan inc_dup_c67db119b0094f77_s3 = some (.cabecalho .inciso 900 false, false) := by decide +kernel
theorem inc_dup_c67db119b0094f77 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_c67db119b0094f77_evidencia .inciso [900] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c67db119b0094f77_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c67db119b0094f77_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c67db119b0094f77_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_c67db119b0094f77_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_c67db119b0094f77_s3)))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_c67db119b0094f77_fim (by decide +kernel)

end BrLaw.Achados.Ero
