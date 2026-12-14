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

-- LO 2344/2021 | verificada_no_kernel | Salto na numeração de incisos em Art. 4: VIII seguido de X
private def salto_inc_20f0fe4ad7607ec5_c0 : String := "VIII — na Secretaria do Desenvolvimento Ambiental e Saneamento:\n\na) Secretário do Desenvolvimento Ambiental e Saneamento — Símbolo CC-\ni\n\n"
private def salto_inc_20f0fe4ad7607ec5_c1 : String := "b) Diretor do Departamento Administrativo — Símbolo CC-2;\n\nc) Diretor do Departamento de Licenciamento Ambiental Municipal —\nSímbolo CC-2;\n\n"
private def salto_inc_20f0fe4ad7607ec5_c2 : String := "d) Coordenador de Licenciamento Ambiental — Símbolo CC-3;\n\ne) Coordenador do Programa de Proteção e Defesa dos Animais — Símbolo\nCC-3;\n\n"
private def salto_inc_20f0fe4ad7607ec5_c3 : String := "f) Coordenador da Central Municipal de Tratamento de Resíduos — Símbolo\nCC-3;\n\ng) Coordenador do Programa “Tooreciclando” — Símbolo CC-3;\n\n"
private def salto_inc_20f0fe4ad7607ec5_c4 : String := "h) Coordenador das Centrais de Valorização e Educação Ambiental —\nSímbolo CC-3.\n\nIX -— na Secretaria do Agronegócio, de Inovação, Turismo e\nDesenvolvimento Econômico:\n\n"
private def salto_inc_20f0fe4ad7607ec5_c5 : String := "a) Secretário do Agronegócio, de Inovação, Turismo e Desenvolvimento\nEconômico — Símbolo CC-1;\n\nb) Diretor do Departamento de Desenvolvimento Agropecuário e\n"
private def salto_inc_20f0fe4ad7607ec5_c6 : String := "Abastecimento — Símbolo CC-2;\n\nAni MUNICÍPIO DE TOLEDO\nNS Z\nFund Estado do Paraná\n\nc) Diretor do Departamento de Indústria e Comércio — Símbolo CC-2;\n\n"
private def salto_inc_20f0fe4ad7607ec5_c7 : String := "d) Diretor de Políticas de Emprego e Relações do Trabalho — Símbolo CC-2;\n\ne) Diretor do Aeroporto Municipal — Símbolo CC-2:;\n\n"
private def salto_inc_20f0fe4ad7607ec5_c8 : String := "f) Diretor de Ciência, Tecnologia e Inovação — Símbolo CC-2;\n\ng) Coordenador dos Centros de Eventos — Símbolo CC-3;\n\nh) Coordenador de Turismo e Eventos — Símbolo CC-3;\n\n"
private def salto_inc_20f0fe4ad7607ec5_c9 : String := "i) Coordenador de Parques — Símbolo CC-3;\n\n)) Coordenador do Programa “Compra Direta” — Símbolo CC-3.\n\nX — na Secretaria da Educação:"
def salto_inc_20f0fe4ad7607ec5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-07-15;2344", sourceId := 1748, snapshot := "txt/1748.txt", sha256 := "a40058af727834f42cabe77578b5cbdc01bb0a3ed12f6ac7fae0f297ca4f29b2", trechoExato := "", inicio := 8720, fim := 10179, linhaInicio := 354, linhaFim := 406, ponteiroJson := "", trechoPartes := [salto_inc_20f0fe4ad7607ec5_c0, salto_inc_20f0fe4ad7607ec5_c1, salto_inc_20f0fe4ad7607ec5_c2, salto_inc_20f0fe4ad7607ec5_c3, salto_inc_20f0fe4ad7607ec5_c4, salto_inc_20f0fe4ad7607ec5_c5, salto_inc_20f0fe4ad7607ec5_c6, salto_inc_20f0fe4ad7607ec5_c7, salto_inc_20f0fe4ad7607ec5_c8, salto_inc_20f0fe4ad7607ec5_c9] }
private def salto_inc_20f0fe4ad7607ec5_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 138, lineCount := 5, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial salto_inc_20f0fe4ad7607ec5_c0 = some (salto_inc_20f0fe4ad7607ec5_s0, [(.cabecalho .inciso 800 false, false), (.texto, false), (.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 278, lineCount := 10, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p1 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s0 salto_inc_20f0fe4ad7607ec5_c1 = some (salto_inc_20f0fe4ad7607ec5_s1, [(.cabecalho .alinea 200 false, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 414, lineCount := 15, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p2 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s1 salto_inc_20f0fe4ad7607ec5_c2 = some (salto_inc_20f0fe4ad7607ec5_s2, [(.cabecalho .alinea 400 false, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 553, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p3 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s2 salto_inc_20f0fe4ad7607ec5_c3 = some (salto_inc_20f0fe4ad7607ec5_s3, [(.cabecalho .alinea 600 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 700 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 721, lineCount := 26, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p4 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s3 salto_inc_20f0fe4ad7607ec5_c4 = some (salto_inc_20f0fe4ad7607ec5_s4, [(.cabecalho .alinea 800 false, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 878, lineCount := 30, prevRefArt := true, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p5 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s4 salto_inc_20f0fe4ad7607ec5_c5 = some (salto_inc_20f0fe4ad7607ec5_s5, [(.cabecalho .alinea 100 false, false), (.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1029, lineCount := 38, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p6 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s5 salto_inc_20f0fe4ad7607ec5_c6 = some (salto_inc_20f0fe4ad7607ec5_s6, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 300 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1156, lineCount := 42, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p7 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s6 salto_inc_20f0fe4ad7607ec5_c7 = some (salto_inc_20f0fe4ad7607ec5_s7, [(.cabecalho .alinea 400 false, false), (.texto, false), (.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s8 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1326, lineCount := 48, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p8 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s7 salto_inc_20f0fe4ad7607ec5_c8 = some (salto_inc_20f0fe4ad7607ec5_s8, [(.cabecalho .alinea 600 false, false), (.texto, false), (.cabecalho .alinea 700 false, false), (.texto, false), (.cabecalho .alinea 800 false, false), (.texto, false)]) := by decide +kernel
private def salto_inc_20f0fe4ad7607ec5_s9 : BrLaw.Evidencia.CursorScan := { curFragsRev := [[Char.ofNat 58, Char.ofNat 111, Char.ofNat 227, Char.ofNat 231, Char.ofNat 97, Char.ofNat 99, Char.ofNat 117, Char.ofNat 100, Char.ofNat 69, Char.ofNat 32, Char.ofNat 97, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 114, Char.ofNat 97, Char.ofNat 116, Char.ofNat 101, Char.ofNat 114, Char.ofNat 99, Char.ofNat 101, Char.ofNat 83, Char.ofNat 32, Char.ofNat 97, Char.ofNat 110, Char.ofNat 32, Char.ofNat 8212, Char.ofNat 32, Char.ofNat 88]], charCount := 1459, lineCount := 52, prevRefArt := false, prevRefSub := false }
private theorem salto_inc_20f0fe4ad7607ec5_p9 : BrLaw.Evidencia.escanearParte salto_inc_20f0fe4ad7607ec5_s8 salto_inc_20f0fe4ad7607ec5_c9 = some (salto_inc_20f0fe4ad7607ec5_s9, [(.cabecalho .alinea 900 false, false), (.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private theorem salto_inc_20f0fe4ad7607ec5_fim : BrLaw.Evidencia.finalizarScan salto_inc_20f0fe4ad7607ec5_s9 = some (.cabecalho .inciso 1000 false, false) := by decide +kernel
theorem salto_inc_20f0fe4ad7607ec5 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_20f0fe4ad7607ec5_evidencia .inciso 800 1000 := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p7 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p8 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty salto_inc_20f0fe4ad7607ec5_p9 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty salto_inc_20f0fe4ad7607ec5_s9)))))))))))
  exact BrLaw.Evidencia.saltoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 salto_inc_20f0fe4ad7607ec5_fim (by decide +kernel)

-- LO 2243/2017 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: II seguido de IV
def salto_inc_cf2546340acd873e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2017-10-11;2243", sourceId := 1099, snapshot := "txt/1099.txt", sha256 := "6b36864aa2d32d350bc194ee11de2638d9b3ba15feea52e1be635d35afb9a7ca", trechoExato := "II - os cenários futuros dos usos dos recursos hídricos;\nIV - os programas, projetos, metas e ações referentes aos recursos", inicio := 1173, fim := 1296, linhaInicio := 29, linhaFim := 30, ponteiroJson := "" }
theorem salto_inc_cf2546340acd873e : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_cf2546340acd873e_evidencia .inciso 200 400 := by decide +kernel

end BrLaw.Achados.Tol
