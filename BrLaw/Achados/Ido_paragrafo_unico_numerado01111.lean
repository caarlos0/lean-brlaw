import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- LC 114/2018 | verificada_no_kernel | Art. 3 possui apenas § 1º; LC 95/1998, art. 10, II prevê 'Parágrafo único'
private def par_isolado_7d8a4ced09182f6e_c0 : String := "Art. 3º. Fica alterado o Anexo I - Grupo II – Quadro Permanente e Remuneração da Lei Complementar nº 013, de 08 de setembro de 1997.\n"
private def par_isolado_7d8a4ced09182f6e_c1 : String := "§ 1º. Inclusões e alterações no ANEXO I – QUADRO PERMANENTE DE PESSOAL - TABELA DE CARGOS:\nGRUPO/CATEGORIA NÍVEL VAGAS\nII – SERVIÇOS OPERACIONAIS – SOP\n"
private def par_isolado_7d8a4ced09182f6e_c2 : String := "02.02 – Agente Administrativo 23 17\n02.05 – Operador de Máquinas 25 16\n"
private def par_isolado_7d8a4ced09182f6e_c3 : String := "Art. 4º. Fica igualmente o Executivo Municipal autorizado a compilar a presente Lei Complementar à Lei Complementar Municipal nº 013/1997."
def par_isolado_7d8a4ced09182f6e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei.complementar:2018-03-06;114", sourceId := 1548275, snapshot := "txt/1548275.txt", sha256 := "68a7b9ce82739f9aa0c7207353142cc3635ace0fd40b5eddd2adeefd8d23bcd9", trechoExato := "", inicio := 758, fim := 1252, linhaInicio := 6, linhaFim := 12, ponteiroJson := "", trechoPartes := [par_isolado_7d8a4ced09182f6e_c0, par_isolado_7d8a4ced09182f6e_c1, par_isolado_7d8a4ced09182f6e_c2, par_isolado_7d8a4ced09182f6e_c3] }
private def par_isolado_7d8a4ced09182f6e_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 133, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_7d8a4ced09182f6e_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_isolado_7d8a4ced09182f6e_c0 = some (par_isolado_7d8a4ced09182f6e_s0, [(.cabecalho .artigo 300 false, false)]) := by decide +kernel
private def par_isolado_7d8a4ced09182f6e_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 285, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_7d8a4ced09182f6e_p1 : BrLaw.Evidencia.escanearParte par_isolado_7d8a4ced09182f6e_s0 par_isolado_7d8a4ced09182f6e_c1 = some (par_isolado_7d8a4ced09182f6e_s1, [(.cabecalho .paragrafo 100 false, false), (.texto, false), (.cabecalho .inciso 200 false, false)]) := by decide +kernel
private def par_isolado_7d8a4ced09182f6e_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 356, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_7d8a4ced09182f6e_p2 : BrLaw.Evidencia.escanearParte par_isolado_7d8a4ced09182f6e_s1 par_isolado_7d8a4ced09182f6e_c2 = some (par_isolado_7d8a4ced09182f6e_s2, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_isolado_7d8a4ced09182f6e_f3 : List Char := [Char.ofNat 46, Char.ofNat 55, Char.ofNat 57, Char.ofNat 57, Char.ofNat 49, Char.ofNat 47, Char.ofNat 51, Char.ofNat 49, Char.ofNat 48, Char.ofNat 32, Char.ofNat 186, Char.ofNat 110, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 224, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 101, Char.ofNat 108, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 67, Char.ofNat 32, Char.ofNat 105, Char.ofNat 101, Char.ofNat 76, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 114, Char.ofNat 112, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 97, Char.ofNat 108, Char.ofNat 105, Char.ofNat 112, Char.ofNat 109, Char.ofNat 111, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 122, Char.ofNat 105, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 117, Char.ofNat 97, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 112, Char.ofNat 105, Char.ofNat 99, Char.ofNat 105, Char.ofNat 110, Char.ofNat 117, Char.ofNat 77, Char.ofNat 32, Char.ofNat 111, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 117, Char.ofNat 99, Char.ofNat 101, Char.ofNat 120, Char.ofNat 69, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 108, Char.ofNat 97, Char.ofNat 117, Char.ofNat 103, Char.ofNat 105, Char.ofNat 32, Char.ofNat 97, Char.ofNat 99, Char.ofNat 105, Char.ofNat 70, Char.ofNat 32, Char.ofNat 46, Char.ofNat 186, Char.ofNat 52, Char.ofNat 32, Char.ofNat 46, Char.ofNat 116, Char.ofNat 114, Char.ofNat 65]
private def par_isolado_7d8a4ced09182f6e_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := par_isolado_7d8a4ced09182f6e_f3 :: par_isolado_7d8a4ced09182f6e_s2.curFragsRev, charCount := 494, lineCount := 6, prevRefArt := false, prevRefSub := false }
private theorem par_isolado_7d8a4ced09182f6e_p3 : BrLaw.Evidencia.escanearParte par_isolado_7d8a4ced09182f6e_s2 par_isolado_7d8a4ced09182f6e_c3 = some (par_isolado_7d8a4ced09182f6e_s3, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := par_isolado_7d8a4ced09182f6e_s2) (p := par_isolado_7d8a4ced09182f6e_c3) (frag := par_isolado_7d8a4ced09182f6e_f3) (n := 138) (by decide +kernel) rfl (by decide)
private theorem par_isolado_7d8a4ced09182f6e_fim : BrLaw.Evidencia.finalizarScan par_isolado_7d8a4ced09182f6e_s3 = some (.cabecalho .artigo 400 false, false) := by decide +kernel
theorem par_isolado_7d8a4ced09182f6e : BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere par_isolado_7d8a4ced09182f6e_evidencia 300 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_7d8a4ced09182f6e_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_7d8a4ced09182f6e_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_7d8a4ced09182f6e_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_isolado_7d8a4ced09182f6e_p3 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_isolado_7d8a4ced09182f6e_s3)))))
  exact BrLaw.Evidencia.paragrafoUnicoNumeradoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_isolado_7d8a4ced09182f6e_fim (by decide +kernel)

end BrLaw.Achados.Ido
