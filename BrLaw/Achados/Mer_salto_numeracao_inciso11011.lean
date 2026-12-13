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

-- LO 1203/2013 | verificada_no_kernel | Salto na numeração de incisos em Art. 2: I seguido de IV
def salto_inc_9b2bb8e80980f074_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2013-03-01;1203", sourceId := 1099198294492, snapshot := "txt/1099198294492.txt", sha256 := "704a63647eaf746d3947280d6ca558fee28e85a440d699cbe74fe0302ee13253", trechoExato := "I - manicure e pedicure;\n\n      11 - corte de cabelo e penteados;\n\n      111 - depilaçM;\n\n\n      IV - massagem relaxante;", inicio := 1315, fim := 1436, linhaInicio := 31, linhaFim := 38, ponteiroJson := "" }
theorem salto_inc_9b2bb8e80980f074 : BrLaw.Evidencia.SaltoExtraidoConfere salto_inc_9b2bb8e80980f074_evidencia .inciso 100 400 := by decide +kernel

-- LO 281/2000 | nao_verificada | Salto na numeração de incisos em Art. 18: VI seguido de IX
def salto_inc_c53019e42d8141f5_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "VI - Reequipar e recuperar 05 equipamentos de pesquisa e enriquecer 0", inicio := 18421, fim := 18490, linhaInicio := 664, linhaFim := 664, ponteiroJson := "" }, { papel := "inciso_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "IX - Construir navas dependèncias para 0 ensino de ]\" Q 4a séries, da", inicio := 18664, fim := 18733, linhaInicio := 673, linhaFim := 673, ponteiroJson := "" }]
theorem salto_inc_c53019e42d8141f5 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_inc_c53019e42d8141f5_evidencias ((BrLaw.saltos [100, 300, 400, 500, 600, 900, 1000]).contains (600, 900) = true) := by decide +kernel

end BrLaw.Achados.Mer
