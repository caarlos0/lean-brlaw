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

-- LO 2769/2003 | verificada_no_kernel | Alínea duplicada em Art. 7, inciso V: e)
def ali_dup_1d3dcf15dba95164_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-06-11;2769", sourceId := 2241, snapshot := "txt/2241.txt", sha256 := "686f7db485aa3c57aff11e9844a9486f5917a6f6af90a239ab1b472b6b344a58", trechoExato := "e) Secretaria Munitipal do Meio Ambiente e Serviços Urbanos;\n\nd) Instituto de Transportes e Trânsito de Foz do Iguaçu — FOZTRANS;\n\ne) Associação de Bairros, eleito pela UMAMEI;", inicio := 8389, fim := 8565, linhaInicio := 288, linhaFim := 292, ponteiroJson := "" }
theorem ali_dup_1d3dcf15dba95164 : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_1d3dcf15dba95164_evidencia .alinea [500] := by decide +kernel

-- LO 3155/2005 | verificada_no_kernel | Alínea duplicada em Art. 2, inciso II: a), b), e)
private def ali_dup_644f1891009f298c_c0 : String := "a) Execução de obras e serviços de preparo de terrenos localizados nos distritos industriais, ou de\n"
private def ali_dup_644f1891009f298c_c1 : String := "qualquer outra área de propriedade do município, onde for possível instalar indústria;\n\nb) Execução de obras e serviços destinados a dotar as áreas de infra-estrutura adequada,\n"
private def ali_dup_644f1891009f298c_c2 : String := "especialmente no que se refere ao sistema viário, rede de distribuição de energia elétrica e\nsistema de escoamento de águas pluviais;\n\n"
private def ali_dup_644f1891009f298c_c3 : String := "e) Assessoramento e acompanhamento às empresas junto aos órgãos públicos e privados em\ntodos os níveis, inclusive internacionais, objetivando a viabilização e facilitação de\n"
private def ali_dup_644f1891009f298c_c4 : String := "negociações e trâmites para a instalação e operação no município.\n\nHI - Terrenos:\n\na) Alienação de terrenos localizados nos distritos industriais considerando-os avaliados em R$\n"
private def ali_dup_644f1891009f298c_c5 : String := "1,00 (um real) por metro quadrado — a título de incentivo à industrialização — para efeito de\nvalor mínimo no processo licitatório;\n\n"
private def ali_dup_644f1891009f298c_c6 : String := "b) Parcelamento das áreas em até 60 (sessenta) meses, obedecido ao valor minimo de 2 UFFP's\n(duas Unidades Fiscais de Foz do Iguaçu) para cada parcela;\n\n"
private def ali_dup_644f1891009f298c_c7 : String := "e) Carência de 12 (doze) meses para o início do pagamento do terreno."
def ali_dup_644f1891009f298c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2005-12-20;3155", sourceId := 2310, snapshot := "txt/2310.txt", sha256 := "51dc8904b33ece5f5bd03e83d83e341060d0151755e06268abac9d9ad6b5f672", trechoExato := "", inicio := 1777, fim := 2896, linhaInicio := 64, linhaFim := 84, ponteiroJson := "", trechoPartes := [ali_dup_644f1891009f298c_c0, ali_dup_644f1891009f298c_c1, ali_dup_644f1891009f298c_c2, ali_dup_644f1891009f298c_c3, ali_dup_644f1891009f298c_c4, ali_dup_644f1891009f298c_c5, ali_dup_644f1891009f298c_c6, ali_dup_644f1891009f298c_c7] }
private def ali_dup_644f1891009f298c_s0 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 100, lineCount := 1, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p0 : BrLaw.Evidencia.escanearParte BrLaw.Evidencia.cursorScanInicial ali_dup_644f1891009f298c_c0 = some (ali_dup_644f1891009f298c_s0, [(.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_644f1891009f298c_s1 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 277, lineCount := 4, prevRefArt := true, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p1 : BrLaw.Evidencia.escanearParte ali_dup_644f1891009f298c_s0 ali_dup_644f1891009f298c_c1 = some (ali_dup_644f1891009f298c_s1, [(.texto, false), (.texto, false), (.cabecalho .alinea 200 false, false)]) := by decide +kernel
private def ali_dup_644f1891009f298c_s2 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 412, lineCount := 7, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p2 : BrLaw.Evidencia.escanearParte ali_dup_644f1891009f298c_s1 ali_dup_644f1891009f298c_c2 = some (ali_dup_644f1891009f298c_s2, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_644f1891009f298c_s3 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 586, lineCount := 9, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p3 : BrLaw.Evidencia.escanearParte ali_dup_644f1891009f298c_s2 ali_dup_644f1891009f298c_c3 = some (ali_dup_644f1891009f298c_s3, [(.cabecalho .alinea 500 false, false), (.texto, false)]) := by decide +kernel
private def ali_dup_644f1891009f298c_s4 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 764, lineCount := 14, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p4 : BrLaw.Evidencia.escanearParte ali_dup_644f1891009f298c_s3 ali_dup_644f1891009f298c_c4 = some (ali_dup_644f1891009f298c_s4, [(.texto, false), (.texto, false), (.texto, false), (.texto, false), (.cabecalho .alinea 100 false, false)]) := by decide +kernel
private def ali_dup_644f1891009f298c_s5 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 897, lineCount := 17, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p5 : BrLaw.Evidencia.escanearParte ali_dup_644f1891009f298c_s4 ali_dup_644f1891009f298c_c5 = some (ali_dup_644f1891009f298c_s5, [(.texto, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_644f1891009f298c_s6 : BrLaw.Evidencia.CursorScan := { curFragsRev := [], charCount := 1050, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p6 : BrLaw.Evidencia.escanearParte ali_dup_644f1891009f298c_s5 ali_dup_644f1891009f298c_c6 = some (ali_dup_644f1891009f298c_s6, [(.cabecalho .alinea 200 false, false), (.texto, false), (.texto, false)]) := by decide +kernel
private def ali_dup_644f1891009f298c_f7 : List Char := [Char.ofNat 46, Char.ofNat 111, Char.ofNat 110, Char.ofNat 101, Char.ofNat 114, Char.ofNat 114, Char.ofNat 101, Char.ofNat 116, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 116, Char.ofNat 110, Char.ofNat 101, Char.ofNat 109, Char.ofNat 97, Char.ofNat 103, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 111, Char.ofNat 100, Char.ofNat 32, Char.ofNat 111, Char.ofNat 105, Char.ofNat 99, Char.ofNat 237, Char.ofNat 110, Char.ofNat 105, Char.ofNat 32, Char.ofNat 111, Char.ofNat 32, Char.ofNat 97, Char.ofNat 114, Char.ofNat 97, Char.ofNat 112, Char.ofNat 32, Char.ofNat 115, Char.ofNat 101, Char.ofNat 115, Char.ofNat 101, Char.ofNat 109, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101, Char.ofNat 122, Char.ofNat 111, Char.ofNat 100, Char.ofNat 40, Char.ofNat 32, Char.ofNat 50, Char.ofNat 49, Char.ofNat 32, Char.ofNat 101, Char.ofNat 100, Char.ofNat 32, Char.ofNat 97, Char.ofNat 105, Char.ofNat 99, Char.ofNat 110, Char.ofNat 234, Char.ofNat 114, Char.ofNat 97, Char.ofNat 67, Char.ofNat 32, Char.ofNat 41, Char.ofNat 101]
private def ali_dup_644f1891009f298c_s7 : BrLaw.Evidencia.CursorScan := { curFragsRev := ali_dup_644f1891009f298c_f7 :: ali_dup_644f1891009f298c_s6.curFragsRev, charCount := 1119, lineCount := 20, prevRefArt := false, prevRefSub := false }
private theorem ali_dup_644f1891009f298c_p7 : BrLaw.Evidencia.escanearParte ali_dup_644f1891009f298c_s6 ali_dup_644f1891009f298c_c7 = some (ali_dup_644f1891009f298c_s7, []) :=
  BrLaw.Evidencia.escanearParte_sem_quebra (st := ali_dup_644f1891009f298c_s6) (p := ali_dup_644f1891009f298c_c7) (frag := ali_dup_644f1891009f298c_f7) (n := 69) (by decide +kernel) rfl (by decide)
private theorem ali_dup_644f1891009f298c_fim : BrLaw.Evidencia.finalizarScan ali_dup_644f1891009f298c_s7 = some (.cabecalho .alinea 500 false, false) := by decide +kernel
theorem ali_dup_644f1891009f298c : BrLaw.Evidencia.DuplicadoExtraidoConfere ali_dup_644f1891009f298c_evidencia .alinea [100, 200, 500] := by
  have hScan := (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p0 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p1 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p2 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p3 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p4 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p5 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p6 (by decide) (BrLaw.Evidencia.escanearPartes_cons_nonempty ali_dup_644f1891009f298c_p7 (by decide) (BrLaw.Evidencia.escanearPartes_nil_nonempty ali_dup_644f1891009f298c_s7)))))))))
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes
    (BrLaw.Evidencia.FonteTrecho.partesTexto_of_nonempty rfl rfl hScan.2)
    hScan.1 ali_dup_644f1891009f298c_fim (by decide +kernel)

end BrLaw.Achados.Foz
