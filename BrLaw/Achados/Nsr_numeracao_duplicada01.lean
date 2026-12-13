import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 2267/2025 | nao_verificada | Artigo duplicado: Art. 9
def dup_119f18b9c01a5b8b_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-05-27;2267", sourceId := 188000444, snapshot := "txt/188000444.txt", sha256 := "858c2006abef4db9216bc60656cb6a2cb919cd35a893a095be271bc8a47ceb4c", trechoExato := "Art. 9º O Art. 9º e os Parágrafos 1º e 3º da Lei Municipal Nº 1.323/2010,", inicio := 11977, fim := 12050, linhaInicio := 221, linhaFim := 221, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-05-27;2267", sourceId := 188000444, snapshot := "txt/188000444.txt", sha256 := "858c2006abef4db9216bc60656cb6a2cb919cd35a893a095be271bc8a47ceb4c", trechoExato := "Art. 9º O Parágrafo único do Art. 12 da Lei Municipal Nº 1.323/2010, passa a", inicio := 13527, fim := 13603, linhaInicio := 247, linhaFim := 247, ponteiroJson := "" }]
theorem dup_119f18b9c01a5b8b : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_119f18b9c01a5b8b_evidencias (BrLaw.todosDuplicados [100, 200, 300, 400, 500, 600, 700, 800, 900, 900, 1000, 1100, 1200] [900] = true) := by decide +kernel

-- LO 796/2003 | nao_verificada | Artigo duplicado: Art. 2
def dup_4a1c0ed6ad55092b_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-04-09;796", sourceId := 355709489, snapshot := "txt/355709489.txt", sha256 := "ca366e2ca60da418f3c062573021496c965a416cd948c8ac6d61f172345754ef", trechoExato := "Art. 2º.................", inicio := 539, fim := 563, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-04-09;796", sourceId := 355709489, snapshot := "txt/355709489.txt", sha256 := "ca366e2ca60da418f3c062573021496c965a416cd948c8ac6d61f172345754ef", trechoExato := "Art. 2º - Fica revogado o artigo 7º da Lei nº 788/2002 de 24", inicio := 957, fim := 1017, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }]
theorem dup_4a1c0ed6ad55092b : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_4a1c0ed6ad55092b_evidencias (BrLaw.todosDuplicados [100, 200, 200, 300] [200] = true) := by decide +kernel

end BrLaw.Achados.Nsr
