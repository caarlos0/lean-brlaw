import BrLaw.Evidencia.Base
import BrLaw.Regras.Lrf

namespace BrLaw.Evidencia

/-- Reconhece estritamente fórmula de sanção ou promulgação de lei municipal no texto-fonte
    (rejeitando projetos de lei sem sanção, como `aprovou a seguinte LEI`). -/
def ehFormulaSancao (s : String) : Bool :=
  let toks := (dividirTokens s).map fun t =>
    String.ofList ((BrLaw.Texto.stringToChars t).map charAsciiMinuscula)
  match toks with
  | ["sanciono", "a", "seguinte", "lei"]
  | ["sanciono", "seguinte", "lei"]
  | ["promulgo", "a", "seguinte", "lei"]
  | ["promulgo", "seguinte", "lei"]
  | ["sanciono", "e", "promulgo", "a", "seguinte", "lei"]
  | ["sanciona", "e", "promulga", "a", "seguinte", "lei"] => true
  | _ => false

/-- Decodifica estritamente um valor monetário em reais (`R$ 26.535,60` ou `R$26.535,60`)
    para inteiro em centavos, exigindo 2 casas decimais após vírgula. -/
def decodificarValorBrl (s : String) : Option Nat :=
  match dividirTokens s with
  | ["R$", numTok] => BrLaw.Texto.decodificarValorEscalado numTok .obrigatorio2
  | [tok] =>
    match BrLaw.Texto.stringToChars tok with
    | 'R' :: '$' :: rest =>
      BrLaw.Texto.decodificarValorEscalado (String.ofList rest) .obrigatorio2
    | _ => none
  | _ => none

/-- Decodifica estritamente uma data por extenso em português válida para `Dia` (`aaaammdd`). -/
def decodificarDataExtensoDia (s : String) : Option Dia :=
  match BrLaw.Texto.decodificarDataExtenso s with
  | some (d, m, a) => BrLaw.Texto.dataParaInt d m a
  | none => none

/-- Verificador booleano para `despesa_pessoal_periodo_eleitoral_lrf`:
    verifica fórmula de sanção, data `/data` da norma e da lei-base anterior,
    valores monetários `R$` decodificados em centavos (`valorNovo > valorAnterior`),
    data opcional de eficácia por extenso e violação de `BrLaw.Regras.violaLrfArt21`. -/
def checkDespesaPessoalPeriodoEleitoralLrf
    (evFormulaSancao evDataNorma evValorNovo evValorAnterior evDataAnterior : FonteTrecho)
    (evDataEficacia : Option FonteTrecho)
    (dataSancao dataAnterior dataEficacia : Dia)
    (valorAnterior valorNovo : Nat) : Bool :=
  let okEficacia :=
    match evDataEficacia with
    | none => dataEficacia == 0
    | some evEf =>
      evEf.papel == "data_eficacia" &&
      evEf.tipoFonte == .textoExtraido &&
      evEf.ponteiroJson == "" &&
      mesmaFonteTextoCatalogo evEf evDataNorma &&
      decodificarDataExtensoDia evEf.trechoExato == some dataEficacia
  evFormulaSancao.papel == "formula_sancao" &&
  evFormulaSancao.tipoFonte == .textoExtraido &&
  evFormulaSancao.ponteiroJson == "" &&
  evDataNorma.papel == "data_norma" &&
  evDataNorma.tipoFonte == .catalogoSapl &&
  evDataNorma.ponteiroJson == "/data" &&
  mesmaFonteTextoCatalogo evFormulaSancao evDataNorma &&
  ehFormulaSancao evFormulaSancao.trechoExato &&
  decodificarDataSancao evDataNorma.trechoExato == some dataSancao &&
  evValorNovo.papel == "valor_novo" &&
  evValorNovo.tipoFonte == .textoExtraido &&
  evValorNovo.ponteiroJson == "" &&
  mesmaFonteTextoCatalogo evValorNovo evDataNorma &&
  decodificarValorBrl evValorNovo.trechoExato == some valorNovo &&
  evValorAnterior.papel == "valor_anterior" &&
  evValorAnterior.tipoFonte == .textoExtraido &&
  evValorAnterior.ponteiroJson == "" &&
  evDataAnterior.papel == "data_norma_anterior" &&
  evDataAnterior.tipoFonte == .catalogoSapl &&
  evDataAnterior.ponteiroJson == "/data" &&
  mesmaFonteTextoCatalogo evValorAnterior evDataAnterior &&
  evValorAnterior.urn != evValorNovo.urn &&
  decodificarValorBrl evValorAnterior.trechoExato == some valorAnterior &&
  decodificarDataSancao evDataAnterior.trechoExato == some dataAnterior &&
  dataAnterior < dataSancao &&
  okEficacia &&
  BrLaw.Regras.violaLrfArt21
    { dataSancao := dataSancao
      dataEficacia := dataEficacia
      valorAnteriorCentavos := valorAnterior
      valorNovoCentavos := valorNovo }

/-- Evidência verificada pelo kernel para `despesa_pessoal_periodo_eleitoral_lrf`. -/
def DespesaPessoalPeriodoEleitoralLrfConfere
    (evFormulaSancao evDataNorma evValorNovo evValorAnterior evDataAnterior : FonteTrecho)
    (evDataEficacia : Option FonteTrecho)
    (dataSancao dataAnterior dataEficacia : Dia)
    (valorAnterior valorNovo : Nat) : Prop :=
  checkDespesaPessoalPeriodoEleitoralLrf
    evFormulaSancao evDataNorma evValorNovo evValorAnterior evDataAnterior
    evDataEficacia dataSancao dataAnterior dataEficacia valorAnterior valorNovo = true

instance
    (evFormulaSancao evDataNorma evValorNovo evValorAnterior evDataAnterior : FonteTrecho)
    (evDataEficacia : Option FonteTrecho)
    (dataSancao dataAnterior dataEficacia : Dia)
    (valorAnterior valorNovo : Nat) :
    Decidable (DespesaPessoalPeriodoEleitoralLrfConfere
      evFormulaSancao evDataNorma evValorNovo evValorAnterior evDataAnterior
      evDataEficacia dataSancao dataAnterior dataEficacia valorAnterior valorNovo) :=
  inferInstanceAs (Decidable (_ = true))

inductive VinculoAlienacaoLrf where
  | direto
  | valor (centavos : Nat)
  | fonte (codigo : String)
deriving DecidableEq

private def tokensArt44 (s : String) : List String :=
  (dividirTokens s).map normalizarAscii

private def retirarPrefixoArt44 (prefixo tokens : List String) : Option (List String) :=
  if tokens.take prefixo.length == prefixo then some (tokens.drop prefixo.length) else none

private def artigoArt44 (token : String) : Option Nat := do
  let chars := BrLaw.Texto.stringToChars token
  let digitos := chars.takeWhile ehDigitoAscii
  if !([[], ['.'], ['º'], ['º', '.']].contains (chars.drop digitos.length)) then none else
    let n ← decodificarNatDigitos (String.ofList digitos) 1 4
    if n > 0 then some (100 * n) else none

private def valorArt44 (tokens : List String) : Option Nat :=
  decodificarValorBrl (String.intercalate " " (tokens.map fun t =>
    match BrLaw.Texto.stringToChars t with
    | 'r' :: '$' :: rest => String.ofList ('R' :: '$' :: rest)
    | _ => t))

private def destinoCorrenteArt44 (tokens : List String) : Bool :=
  match tokens with
  | ["ao", "pagamento", "de", "despesas", "correntes."]
  | ["ao", "pagamento", "de", "pessoal."]
  | ["ao", "pagamento", "da", "folha", "de", "pagamento."]
  | ["ao", "pagamento", "de", "material", "de", "consumo."]
  | ["ao", "pagamento", "de", "material", "de", "consumo", "(3.3.90.30)."] => true
  | _ => false

/-- Reconhece um caput completo; na forma em duas orações, exige referência à mesma receita. -/
private def decodificarAlienacaoArt44 (receita destino : String) :
    Option (Nat × VinculoAlienacaoLrf) := do
  let "art." :: num :: corpo := tokensArt44 receita | none
  let artigo ← artigoArt44 num
  let origem ← retirarPrefixoArt44 ["o", "produto", "da", "alienacao", "do"] corpo
  let bem :: "municipal" :: resto := origem | none
  if bem != "imovel" && bem != "bem" then none else
    let dst := tokensArt44 destino
    let vinculo ← match resto, dst with
    | [], "sera" :: "destinado" :: despesa =>
      if destinoCorrenteArt44 despesa then some .direto else none
    | "gerara" :: "receita" :: "de" :: valorOrigem, "dessa" :: "receita," :: aplicacao => do
      let ultimo :: prefixo := valorOrigem.reverse | none
      let ';' :: numeral := (BrLaw.Texto.stringToChars ultimo).reverse | none
      let orig ← valorArt44 (prefixo.reverse ++ [String.ofList numeral.reverse])
      if orig == 0 then none else
        let valorDestino := aplicacao.takeWhile (· != "serao")
        let valor ← valorArt44 valorDestino
        let "serao" :: "destinados" :: despesa := aplicacao.drop valorDestino.length | none
        if orig == valor && destinoCorrenteArt44 despesa then some (.valor valor) else none
    | ["constituira", "receita", "da", "fonte", codigo],
        "os" :: "recursos" :: "da" :: "fonte" :: cod :: "serao" :: "destinados" :: despesa =>
      if codigo == cod ++ ";" && (decodificarNatDigitos cod 1 8).isSome &&
          destinoCorrenteArt44 despesa then some (.fonte cod) else none
    | _, _ => none
    some (artigo, vinculo)

private def recorteArt44 (ev : FonteTrecho) : Bool :=
  ev.fim > ev.inicio && ev.fim - ev.inicio == ev.trechoExato.length &&
  ev.linhaInicio > 0 && ev.linhaInicio ≤ ev.linhaFim &&
  ev.ponteiroJson == "" && ev.trechoPartes.isEmpty

def checkReceitaAlienacaoDespesaCorrenteLrf
    (evSancao evData evReceita evDestino : FonteTrecho)
    (dataSancao : Dia) (artigo : Nat) (vinculo : VinculoAlienacaoLrf) : Bool :=
  evSancao.papel == "formula_sancao" && evData.papel == "data_norma" &&
  evReceita.papel == "receita_alienacao" && evDestino.papel == "destino_despesa_corrente" &&
  evData.tipoFonte == .catalogoSapl && evData.ponteiroJson == "/data" &&
  evData.trechoPartes.isEmpty &&
  mesmoTexto evSancao evReceita && mesmoTexto evReceita evDestino &&
  mesmaFonteTextoCatalogo evSancao evData &&
  recorteArt44 evSancao && recorteArt44 evReceita && recorteArt44 evDestino &&
  evSancao.fim ≤ evReceita.inicio && evReceita.fim == evDestino.inicio &&
  evReceita.linhaFim == evDestino.linhaInicio &&
  (BrLaw.Texto.stringToChars evDestino.trechoExato).head?.any ehEspaco &&
  evDestino.fim - evReceita.inicio ≤ 512 &&
  ehFormulaSancao evSancao.trechoExato &&
  decodificarDataSancao evData.trechoExato == some dataSancao &&
  decodificarAlienacaoArt44 evReceita.trechoExato evDestino.trechoExato ==
    some (artigo, vinculo) &&
  BrLaw.Regras.violaLrfArt44 ⟨dataSancao, true, .despesaCorrente⟩

def ReceitaAlienacaoDespesaCorrenteLrfConfere
    (evSancao evData evReceita evDestino : FonteTrecho)
    (dataSancao : Dia) (artigo : Nat) (vinculo : VinculoAlienacaoLrf) : Prop :=
  checkReceitaAlienacaoDespesaCorrenteLrf evSancao evData evReceita evDestino
    dataSancao artigo vinculo = true

instance (evSancao evData evReceita evDestino : FonteTrecho)
    (dataSancao : Dia) (artigo : Nat) (vinculo : VinculoAlienacaoLrf) :
    Decidable (ReceitaAlienacaoDespesaCorrenteLrfConfere evSancao evData evReceita evDestino
      dataSancao artigo vinculo) :=
  inferInstanceAs (Decidable (_ = true))

end BrLaw.Evidencia
