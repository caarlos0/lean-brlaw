import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 52/2025 | verificada_no_kernel | Inciso duplicado em Art. 10: III
private def inc_dup_7abd342d2b640897_c0 : String := "III - discutit sobre os desafi.os enftentados e as possibilidades de agdo qtanto ao Governo\nDigrtal e i efici6nciapibhca;\n"
private def inc_dup_7abd342d2b640897_c1 : String := "          fV - ptospect^t novas tecnologias pata facilttar a ptestagZ.o de sewigos priblicos\ndisponibilizados em meio digital, o fomecimento de informag6es e a paticipagio social por meios\n"
private def inc_dup_7abd342d2b640897_c2 : String := "digitais.\n\n        Pafi,grafo rinico. Podetlo pzfrapar das redes de conhecimento as unidades da\nadminis trag tro di r eta municipal.\n\n                                            Segio IV\n"
private def inc_dup_7abd342d2b640897_c3 : String := "                                 Dos Componentes do Governo Digital\n                                           Subsegdo I\n                                          Da Definigdo\n"
private def inc_dup_7abd342d2b640897_c4 : String := "       Lrt. 14. Sio componefltes essenciais patz- prestagao digrtal dos servigos priblicos na\nadministagio priblica:                           ^\n"
private def inc_dup_7abd342d2b640897_c5 : String := "        I - a Base muni.cipal de Setvigos da cimara municipal;\n        II - a Carta de Servigos ao Usu6do, disponibilizada no portal da cirnara municipal.\n"
private def inc_dup_7abd342d2b640897_c6 : String := "        III - a Plataforma de Governo Drgt\"l."
def inc_dup_7abd342d2b640897_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2025-05-28;52", sourceId := 479, snapshot := "txt/479.txt", sha256 := "d893679b70c53c0a2b0ab2c7d2be812b7e562f75e85ebbbaeafd3608f2f10524", trechoExato := "", inicio := 13623, fim := 14643, linhaInicio := 216, linhaFim := 233, ponteiroJson := "", trechoPartes := [inc_dup_7abd342d2b640897_c0, inc_dup_7abd342d2b640897_c1, inc_dup_7abd342d2b640897_c2, inc_dup_7abd342d2b640897_c3, inc_dup_7abd342d2b640897_c4, inc_dup_7abd342d2b640897_c5, inc_dup_7abd342d2b640897_c6] }
private def inc_dup_7abd342d2b640897_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 122, lineCount := 2, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7abd342d2b640897_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial inc_dup_7abd342d2b640897_c0 = some (inc_dup_7abd342d2b640897_s0, [(.cabecalho .inciso 300 false, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7abd342d2b640897_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 311, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7abd342d2b640897_p1 : BrLaw.Evidencia.escanearParte inc_dup_7abd342d2b640897_s0 inc_dup_7abd342d2b640897_c1 = some (inc_dup_7abd342d2b640897_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7abd342d2b640897_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 498, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7abd342d2b640897_p2 : BrLaw.Evidencia.escanearParte inc_dup_7abd342d2b640897_s1 inc_dup_7abd342d2b640897_c2 = some (inc_dup_7abd342d2b640897_s2, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7abd342d2b640897_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 675, lineCount := 13, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7abd342d2b640897_p3 : BrLaw.Evidencia.escanearParte inc_dup_7abd342d2b640897_s2 inc_dup_7abd342d2b640897_c3 = some (inc_dup_7abd342d2b640897_s3, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7abd342d2b640897_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 820, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7abd342d2b640897_p4 : BrLaw.Evidencia.escanearParte inc_dup_7abd342d2b640897_s3 inc_dup_7abd342d2b640897_c4 = some (inc_dup_7abd342d2b640897_s4, [(.texto, false), (.texto, false)]) := by decide +kernel
private def inc_dup_7abd342d2b640897_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 975, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7abd342d2b640897_p5 : BrLaw.Evidencia.escanearParte inc_dup_7abd342d2b640897_s4 inc_dup_7abd342d2b640897_c5 = some (inc_dup_7abd342d2b640897_s5, [(.cabecalho .inciso 100 false, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def inc_dup_7abd342d2b640897_f6 : List Char := [Char.ofNat 46, Char.ofNat 108, Char.ofNat 34, Char.ofNat 116, Char.ofNat 103, Char.ofNat 114, Char.ofNat 68, Char.ofNat 32, Char.ofNat 111, Char.ofNat 110, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 111, Char.ofNat 71, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 109, Char.ofNat 114, Char.ofNat 111, Char.ofNat 102, Char.ofNat 97, Char.ofNat 116, Char.ofNat 97, Char.ofNat 108, Char.ofNat 80, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 45, Char.ofNat 32, Char.ofNat 73, Char.ofNat 73, Char.ofNat 73, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32, Char.ofNat 32]
private def inc_dup_7abd342d2b640897_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := inc_dup_7abd342d2b640897_f6 :: inc_dup_7abd342d2b640897_s5.curFragsRev, charCount := 1020, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem inc_dup_7abd342d2b640897_p6 : BrLaw.Evidencia.escanearParte inc_dup_7abd342d2b640897_s5 inc_dup_7abd342d2b640897_c6 = some (inc_dup_7abd342d2b640897_s6, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := inc_dup_7abd342d2b640897_s5) (p := inc_dup_7abd342d2b640897_c6) (frag := inc_dup_7abd342d2b640897_f6) (n := 45) (by decide +kernel) rfl (by decide)
private theorem inc_dup_7abd342d2b640897_fim : BrLaw.Evidencia.finalizarScan inc_dup_7abd342d2b640897_s6 = some (.cabecalho .inciso 300 false, false) := by decide +kernel
theorem inc_dup_7abd342d2b640897 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_7abd342d2b640897_evidencia .inciso [300] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7abd342d2b640897_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7abd342d2b640897_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7abd342d2b640897_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7abd342d2b640897_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7abd342d2b640897_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7abd342d2b640897_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty inc_dup_7abd342d2b640897_p6 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty inc_dup_7abd342d2b640897_s6))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 inc_dup_7abd342d2b640897_fim (by decide +kernel)

end BrLaw.Achados.Cac
