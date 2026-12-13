import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LO 5023/2018 | verificada_no_kernel | Art. 32 declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)
private def par_conf_7a1f4c0d8f732417_c0 : String := "Art. 32. Compete ao Conselho Tutelar o exercício das atribuições previstas\nnos artigos 95, 136, 191 e 194, da Lei Federal n° 8.069/90 - Estatuto da Criança e do\n"
private def par_conf_7a1f4c0d8f732417_c1 : String := "Adolescente, e arts. 18, §2° e 20, inciso IV, da Lei Federal n° 12.594/2012, devendo, em\nqualquer caso, zelar pelo efetivo respeito aos direitos da criança e do adolescente\n"
private def par_conf_7a1f4c0d8f732417_c2 : String := "previstos em lei.\nParágrafo único - A competência do Conselho Tutelar será determinada:\n1 - pelo domicílio dos pais ou responsável;\n"
private def par_conf_7a1f4c0d8f732417_c3 : String := "II - pelo lugar onde se encontra a criança ou adolescente;\n§ 1° - Nos casos de ato infracional praticado por criança, será competente\n"
private def par_conf_7a1f4c0d8f732417_c4 : String := "o Conselho Tutelar do lugar da ação ou da omissão.\n§ 2° - O acompanhamento da execução das medidas de proteção poderá\n"
private def par_conf_7a1f4c0d8f732417_c5 : String := "ser delegada ao Conselho Tutelar do local da residência dos pais ou responsável, ou do\nlocal onde sediar-se a entidade em que a criança ou adolescente estiver acolhido."
def par_conf_7a1f4c0d8f732417_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2018-03-16;5023", sourceId := 9326, snapshot := "txt/9326.txt", sha256 := "1e3e54eb001b90c1edae13da5a30a0c1fcbb67cff661b07400591f627acf8870", trechoExato := "", inicio := 31719, fim := 32605, linhaInicio := 517, linhaFim := 529, ponteiroJson := "", trechoPartes := [par_conf_7a1f4c0d8f732417_c0, par_conf_7a1f4c0d8f732417_c1, par_conf_7a1f4c0d8f732417_c2, par_conf_7a1f4c0d8f732417_c3, par_conf_7a1f4c0d8f732417_c4, par_conf_7a1f4c0d8f732417_c5] }
private def par_conf_7a1f4c0d8f732417_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 161, lineCount := 2, prevRefArt := true, prevRefSub := true }
private theorem par_conf_7a1f4c0d8f732417_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial par_conf_7a1f4c0d8f732417_c0 = some (par_conf_7a1f4c0d8f732417_s0, [(.cabecalho .artigo 3200 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_7a1f4c0d8f732417_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 334, lineCount := 4, prevRefArt := false, prevRefSub := false }
private theorem par_conf_7a1f4c0d8f732417_p1 : BrLaw.Evidencia.escanearParte par_conf_7a1f4c0d8f732417_s0 par_conf_7a1f4c0d8f732417_c1 = some (par_conf_7a1f4c0d8f732417_s1, [(.texto, false), (.texto, false)]) := by decide +kernel
private def par_conf_7a1f4c0d8f732417_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 466, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem par_conf_7a1f4c0d8f732417_p2 : BrLaw.Evidencia.escanearParte par_conf_7a1f4c0d8f732417_s1 par_conf_7a1f4c0d8f732417_c2 = some (par_conf_7a1f4c0d8f732417_s2, [(.texto, false), (.cabecalho .paragrafo 1 false, false), (.texto, false)]) := by decide +kernel
private def par_conf_7a1f4c0d8f732417_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 600, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem par_conf_7a1f4c0d8f732417_p3 : BrLaw.Evidencia.escanearParte par_conf_7a1f4c0d8f732417_s2 par_conf_7a1f4c0d8f732417_c3 = some (par_conf_7a1f4c0d8f732417_s3, [(.cabecalho .inciso 200 false, false), (.cabecalho .paragrafo 100 false, false)]) := by decide +kernel
private def par_conf_7a1f4c0d8f732417_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 718, lineCount := 11, prevRefArt := false, prevRefSub := false }
private theorem par_conf_7a1f4c0d8f732417_p4 : BrLaw.Evidencia.escanearParte par_conf_7a1f4c0d8f732417_s3 par_conf_7a1f4c0d8f732417_c4 = some (par_conf_7a1f4c0d8f732417_s4, [(.texto, false), (.cabecalho .paragrafo 200 false, false)]) := by decide +kernel
private def par_conf_7a1f4c0d8f732417_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 111, Char.ofNat 100, Char.ofNat 105, Char.ofNat 104, Char.ofNat 108, Char.ofNat 111, Char.ofNat 99, Char.ofNat 97, Char.ofNat 32, Char.ofNat 114, Char.ofNat 101, Char.ofNat 118, Char.ofNat 105, Char.ofNat 116, Char.ofNat 115, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 99, Char.ofNat 115, Char.ofNat 101, Char.ofNat 108, Char.ofNat 111, Char.ofNat 100, Char.ofNat 97, Char.ofNat 32, Char.ofNat 117, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 231, Char.ofNat 110, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 99, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 117, Char.ofNat 113, Char.ofNat 32, Char.ofNat 109, Char.ofNat 101, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 97, Char.ofNat 100, Char.ofNat 105, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 32, Char.ofNat 97, Char.ofNat 32, Char.ofNat 101, Char.ofNat 115, Char.ofNat 45, Char.ofNat 114, Char.ofNat 97, Char.ofNat 105, Char.ofNat 100, Char.ofNat 101, Char.ofNat 115, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 110, Char.ofNat 111, Char.ofNat 32, Char.ofNat 108, Char.ofNat 97, Char.ofNat 99, Char.ofNat 111, Char.ofNat 108]], charCount := 886, lineCount := 12, prevRefArt := true, prevRefSub := true }
private theorem par_conf_7a1f4c0d8f732417_p5 : BrLaw.Evidencia.escanearParte par_conf_7a1f4c0d8f732417_s4 par_conf_7a1f4c0d8f732417_c5 = some (par_conf_7a1f4c0d8f732417_s5, [(.texto, false)]) := by decide +kernel
private theorem par_conf_7a1f4c0d8f732417_fim : BrLaw.Evidencia.finalizarScan par_conf_7a1f4c0d8f732417_s5 = some (.texto, false) := by decide +kernel
theorem par_conf_7a1f4c0d8f732417 : BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere par_conf_7a1f4c0d8f732417_evidencia [1, 100, 200] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_7a1f4c0d8f732417_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_7a1f4c0d8f732417_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_7a1f4c0d8f732417_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_7a1f4c0d8f732417_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_7a1f4c0d8f732417_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty par_conf_7a1f4c0d8f732417_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty par_conf_7a1f4c0d8f732417_s5)))))))
  exact BrLaw.Evidencia.coexistenciaParagrafoUnicoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 par_conf_7a1f4c0d8f732417_fim (by decide +kernel)

end BrLaw.Achados.Mcr
