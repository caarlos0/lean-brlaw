import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2344/2021 | verificada_no_kernel | Alínea duplicada em Art. 4, inciso II: a), b), c), d)
private def ali_dup_a06858d35ac7ca51_c0 : String := "a) Secretário da Administração — Símbolo CC-1;\n\nb) Diretor do Departamento de Compras, Licitações e Contratos — Símbolo\nCC-2-T;\n\n"
private def ali_dup_a06858d35ac7ca51_c1 : String := "c) Diretor do Departamento de Patrimônio e Serviços Gerais — Símbolo CC-\n2;\n\nd) Diretor do Departamento de Tecnologia da Informação — Símbolo CC-2;\n\n"
private def ali_dup_a06858d35ac7ca51_c2 : String := "e) Diretor da Unidade Central de Produção de Alimentos — Símbolo CC-2;\n\nf) Diretor do Almoxarifado Central — Símbolo CC-2;\n\n"
private def ali_dup_a06858d35ac7ca51_c3 : String := "g) Coordenador de Terminais de Transportes — Símbolo CC-3;\n\nh) Coordenador de Serviços Funerários — Símbolo CC-3.\n\nHI — na Secretaria da Fazenda e Captação de Recursos:\n\n"
private def ali_dup_a06858d35ac7ca51_c4 : String := "a) Secretário da Fazenda e Captação de Recursos — Símbolo CC-1;\n\nb) Diretor do Departamento de Controle Contábil e Financeiro — Símbolo\nCC-2-T;\n\n"
private def ali_dup_a06858d35ac7ca51_c5 : String := "c) Diretor do Departamento de Receita — Símbolo CC-2-T;\n\nd) Diretor de Tesouraria — Símbolo CC-2-T."
def ali_dup_a06858d35ac7ca51_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-15;2344", sourceId := 1748, snapshot := "txt/1748.txt", sha256 := "a40058af727834f42cabe77578b5cbdc01bb0a3ed12f6ac7fae0f297ca4f29b2", trechoExato := "", inicio := 5930, fim := 6746, linhaInicio := 254, linhaFim := 281, ponteiroJson := "", trechoPartes := [ali_dup_a06858d35ac7ca51_c0, ali_dup_a06858d35ac7ca51_c1, ali_dup_a06858d35ac7ca51_c2, ali_dup_a06858d35ac7ca51_c3, ali_dup_a06858d35ac7ca51_c4, ali_dup_a06858d35ac7ca51_c5] }
private def ali_dup_a06858d35ac7ca51_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 129, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_a06858d35ac7ca51_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_a06858d35ac7ca51_c0 = some (ali_dup_a06858d35ac7ca51_s0, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_a06858d35ac7ca51_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 278, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_a06858d35ac7ca51_p1 : BrLaw.Evidencia.escanearParte ali_dup_a06858d35ac7ca51_s0 ali_dup_a06858d35ac7ca51_c1 = some (ali_dup_a06858d35ac7ca51_s1, [(.cabecalho .alinea 300 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 400 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_a06858d35ac7ca51_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 402, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_a06858d35ac7ca51_p2 : BrLaw.Evidencia.escanearParte ali_dup_a06858d35ac7ca51_s1 ali_dup_a06858d35ac7ca51_c2 = some (ali_dup_a06858d35ac7ca51_s2, [(.cabecalho .alinea 500 false, false), (.texto, false), (.cabecalho .alinea 600 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_a06858d35ac7ca51_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 572, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_a06858d35ac7ca51_p3 : BrLaw.Evidencia.escanearParte ali_dup_a06858d35ac7ca51_s2 ali_dup_a06858d35ac7ca51_c3 = some (ali_dup_a06858d35ac7ca51_s3, [(.cabecalho .alinea 700 false, false), (.texto, false), (.cabecalho .alinea 800 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_a06858d35ac7ca51_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 717, lineCount := 25, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_a06858d35ac7ca51_p4 : BrLaw.Evidencia.escanearParte ali_dup_a06858d35ac7ca51_s3 ali_dup_a06858d35ac7ca51_c4 = some (ali_dup_a06858d35ac7ca51_s4, [(.cabecalho .alinea 100 false, false), (.texto, false), (.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_a06858d35ac7ca51_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 46, Char.ofNat 84, Char.ofNat 45, Char.ofNat 50, Char.ofNat 45, Char.ofNat 67, Char.ofNat 67, Char.ofNat 32, Char.ofNat 111, Char.ofNat 108, Char.ofNat 111, Char.ofNat 98, Char.ofNat 109, Char.ofNat 237, Char.ofNat 83, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 114, Char.ofNat 117, Char.ofNat 111, Char.ofNat 115, Char.ofNat 101, Char.ofNat 84, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 114, Char.ofNat 111, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 105, Char.ofNat 68, Char.ofNat 32, Char.ofNat 41, Char.ofNat 100]], charCount := 816, lineCount := 27, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_a06858d35ac7ca51_p5 : BrLaw.Evidencia.escanearParte ali_dup_a06858d35ac7ca51_s4 ali_dup_a06858d35ac7ca51_c5 = some (ali_dup_a06858d35ac7ca51_s5, [(.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private theorem ali_dup_a06858d35ac7ca51_fim : BrLaw.Evidencia.finalizarScan ali_dup_a06858d35ac7ca51_s5 = some (.cabecalho .alinea 400 false, false) := by decide +kernel
theorem ali_dup_a06858d35ac7ca51 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_a06858d35ac7ca51_evidencia .alinea [100, 200, 300, 400] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a06858d35ac7ca51_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a06858d35ac7ca51_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a06858d35ac7ca51_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a06858d35ac7ca51_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a06858d35ac7ca51_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_a06858d35ac7ca51_p5 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_a06858d35ac7ca51_s5)))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_a06858d35ac7ca51_fim (by decide +kernel)

end BrLaw.Achados.Tol
