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

-- LO 832/2003 | nao_verificada | Inciso duplicado em Art. 6: I, II, III
def inc_dup_9fcef296675be6ca_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-12-03;832", sourceId := 1983279328, snapshot := "txt/1983279328.txt", sha256 := "b083c7eea7f9fa8bcd713a4ae66eeb94fdbf7c78baded0eda27a8de503190405", trechoExato := "I - ...", inicio := 9379, fim := 9386, linhaInicio := 147, linhaFim := 147, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-12-03;832", sourceId := 1983279328, snapshot := "txt/1983279328.txt", sha256 := "b083c7eea7f9fa8bcd713a4ae66eeb94fdbf7c78baded0eda27a8de503190405", trechoExato := "I – a  denominação “Nota Fiscal de Prestação de Serviços”;", inicio := 9534, fim := 9592, linhaInicio := 151, linhaFim := 151, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-12-03;832", sourceId := 1983279328, snapshot := "txt/1983279328.txt", sha256 := "b083c7eea7f9fa8bcd713a4ae66eeb94fdbf7c78baded0eda27a8de503190405", trechoExato := "I – omitir indicações;", inicio := 11632, fim := 11654, linhaInicio := 185, linhaFim := 185, ponteiroJson := "" }, { papel := "inciso_duplicado_4", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2003-12-03;832", sourceId := 1983279328, snapshot := "txt/1983279328.txt", sha256 := "b083c7eea7f9fa8bcd713a4ae66eeb94fdbf7c78baded0eda27a8de503190405", trechoExato := "I – o nome, o endereço e o número de inscrição no CMC de seu emitente;", inicio := 12376, fim := 12446, linhaInicio := 200, linhaFim := 200, ponteiroJson := "" }]
theorem inc_dup_9fcef296675be6ca : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_9fcef296675be6ca_evidencias (BrLaw.todosDuplicados [100, 200, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 100, 200, 300, 100, 200, 300] [100, 200, 300] = true) := by decide +kernel

-- LO 1991/2018 | nao_verificada | Inciso duplicado em Art. 5: I
def inc_dup_ff283a2cb0631ed3_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2018-10-10;1991", sourceId := 298571467, snapshot := "txt/298571467.txt", sha256 := "63dc3382663eee8f179abcf3e2e3de618614bdfbd23ffcb547cb1cd0de2c2835", trechoExato := "I - O requerimento da Licença de Funcionamento para realização do evento ", inicio := 5355, fim := 5428, linhaInicio := 116, linhaFim := 116, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2018-10-10;1991", sourceId := 298571467, snapshot := "txt/298571467.txt", sha256 := "63dc3382663eee8f179abcf3e2e3de618614bdfbd23ffcb547cb1cd0de2c2835", trechoExato := "I) Caso o evento se instale às margens da rodovia federal, a comprovação ", inicio := 6747, fim := 6820, linhaInicio := 147, linhaFim := 147, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2018-10-10;1991", sourceId := 298571467, snapshot := "txt/298571467.txt", sha256 := "63dc3382663eee8f179abcf3e2e3de618614bdfbd23ffcb547cb1cd0de2c2835", trechoExato := "I) A empresa promotora do evento deverá ainda comprovar, com um prazo ", inicio := 7426, fim := 7496, linhaInicio := 161, linhaFim := 161, ponteiroJson := "" }]
theorem inc_dup_ff283a2cb0631ed3 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_ff283a2cb0631ed3_evidencias (BrLaw.todosDuplicados [100, 100, 100] [100] = true) := by decide +kernel

end BrLaw.Achados.Nsr
