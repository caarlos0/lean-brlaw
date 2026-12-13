import BrLaw.Evidencia.Base
import BrLaw.Regras.Lrf

namespace BrLaw.Evidencia

private def limparTokenFormulaLrf (t : String) : String :=
  let cs := (BrLaw.Texto.stringToChars (normalizarAscii t))
  let ehPont (c : Char) : Bool := c == ',' || c == ';' || c == ':' || c == '.' || c == '(' || c == ')'
  let cs1 := cs.dropWhile ehPont
  String.ofList (cs1.reverse.dropWhile ehPont).reverse

private def terminaComTokens (toks sufixo : List String) : Bool :=
  toks.length ≥ sufixo.length && toks.drop (toks.length - sufixo.length) == sufixo

private def contemSubseqTokens (toks padrao : List String) : Bool :=
  let rec go : List String → Bool
    | [] => padrao.isEmpty
    | rest@(_ :: tail) =>
      if rest.take padrao.length == padrao then true
      else go tail
  go toks

/-- Decodifica estritamente fórmula de sanção/promulgação com agente aprovador tipado
    para o art. 21 da LRF. Rejeita projetos de lei (`aprovou a seguinte LEI`) e fórmulas
    genéricas `promulgo` sem identificação expressa do agente promulgador. -/
def decodificarFormulaAgenteLrf (s : String) :
    Option (BrLaw.Regras.AgenteAprovadorLRF × BrLaw.Regras.PapelDataAtoLRF) :=
  let toks := ((dividirTokens s).map limparTokenFormulaLrf).filter (fun t => !t.isEmpty)
  if toks.isEmpty || toks.length > 24 then none
  else
    let ehSancaoCurta :=
      toks == ["sanciono", "a", "seguinte", "lei"] ||
      toks == ["sanciono", "seguinte", "lei"] ||
      toks == ["sanciono", "e", "promulgo", "a", "seguinte", "lei"] ||
      toks == ["sanciona", "e", "promulga", "a", "seguinte", "lei"]
    if ehSancaoCurta then
      some (.chefeExecutivo, .sancao)
    else if terminaComTokens toks ["sanciono", "a", "seguinte", "lei"] ||
            terminaComTokens toks ["sanciono", "seguinte", "lei"] ||
            terminaComTokens toks ["sanciono", "e", "promulgo", "a", "seguinte", "lei"] ||
            terminaComTokens toks ["sanciona", "e", "promulga", "a", "seguinte", "lei"] then
      if toks.any (fun t => t == "prefeito" || t == "prefeita" || t == "governador" || t == "governadora") then
        some (.chefeExecutivo, .sancao)
      else
        none
    else if terminaComTokens toks ["promulgo", "a", "seguinte", "lei"] ||
            terminaComTokens toks ["promulgo", "seguinte", "lei"] ||
            terminaComTokens toks ["promulga", "a", "seguinte", "lei"] then
      let temExec := toks.any (fun t => t == "prefeito" || t == "prefeita" || t == "governador" || t == "governadora")
      let temMesa :=
        (toks.contains "presidente" && toks.contains "camara") ||
        (toks.contains "mesa" && (toks.contains "camara" || toks.contains "diretora" || toks.contains "legislativa"))
      if temExec && !temMesa then
        some (.chefeExecutivo, .promulgacao)
      else if temMesa && !temExec then
        some (.mesaLegislativo, .promulgacao)
      else
        none
    else
      none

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

/-- Verificador booleano para `despesa_pessoal_periodo_eleitoral_lrf` (via legada de subsídios
    de agentes políticos): delega às regras separadas do art. 21 (II e III, nunca IV), com
    `anterioridadeConstitucionalEletiva := false` (não alegada nesta testemunha). -/
def checkDespesaPessoalPeriodoEleitoralLrf
    (evFormulaSancao evDataNorma evValorNovo evValorAnterior evDataAnterior : FonteTrecho)
    (evDataEficacia : Option FonteTrecho)
    (dataSancao dataAnterior dataEficacia : Dia)
    (valorAnterior valorNovo : Nat) : Bool :=
  let agenteEPapel? : Option (BrLaw.Regras.AgenteAprovadorLRF × BrLaw.Regras.PapelDataAtoLRF) :=
    match decodificarFormulaAgenteLrf evFormulaSancao.trechoExato with
    | some ap => some ap
    | none =>
      if ehFormulaSancao evFormulaSancao.trechoExato then
        some (.outroOrgaoArt20, .promulgacao)
      else
        none
  let okEficacia :=
    match evDataEficacia with
    | none => dataEficacia == 0
    | some evEf =>
      evEf.papel == "data_eficacia" &&
      evEf.tipoFonte == .textoExtraido &&
      evEf.ponteiroJson == "" &&
      mesmaFonteTextoCatalogo evEf evDataNorma &&
      decodificarDataExtensoDia evEf.trechoExato == some dataEficacia
  match agenteEPapel? with
  | none => false
  | some (agente, papelData) =>
    let mExec := BrLaw.Regras.mandatoExecutivoMunicipal (dataSancao / 10000)
    let parcelas := match evDataEficacia with | none => [] | some _ => [dataEficacia]
    evFormulaSancao.papel == "formula_sancao" &&
    evFormulaSancao.tipoFonte == .textoExtraido &&
    evFormulaSancao.ponteiroJson == "" &&
    evDataNorma.papel == "data_norma" &&
    evDataNorma.tipoFonte == .catalogoSapl &&
    evDataNorma.ponteiroJson == "/data" &&
    mesmaFonteTextoCatalogo evFormulaSancao evDataNorma &&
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
      { dataAto := dataSancao
        papelData := papelData
        agente := agente
        escopo := .subsidioAgentePolitico
        mandatoTitular := some mExec
        mandatoExecutivo := some mExec
        datasParcelas := parcelas
        baseAumento := .comparacaoSubsidioPolitico "agente_politico" "agente_politico" true valorAnterior valorNovo
        anterioridadeConstitucionalEletiva := false }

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

private def artigoCabecalhoLrf (token : String) : Option Nat := do
  let chars := BrLaw.Texto.stringToChars token
  let digitos := chars.takeWhile ehDigitoAscii
  if !([[], ['.'], ['º'], ['º', '.'], ['°'], ['°', '.']].contains (chars.drop digitos.length)) then none else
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
  let artigo ← artigoCabecalhoLrf num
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

private def contarQuebrasAntesUltimoChars : List Char → Nat → Nat
  | [], acc | [_], acc => acc
  | c :: rest, acc =>
    contarQuebrasAntesUltimoChars rest (if c == '\n' then acc + 1 else acc)

private def recorteTextoLrfComChars (ev : FonteTrecho) (cs : List Char) : Bool :=
  ev.fim > ev.inicio && ev.fim - ev.inicio == cs.length &&
  ev.linhaInicio > 0 &&
  ev.linhaFim == ev.linhaInicio + contarQuebrasAntesUltimoChars cs 0 &&
  ev.ponteiroJson == "" && ev.trechoPartes.isEmpty

private def recorteTextoLrf (ev : FonteTrecho) : Bool :=
  recorteTextoLrfComChars ev (BrLaw.Texto.stringToChars ev.trechoExato)

private def recorteCatalogoLrf (ev : FonteTrecho) : Bool :=
  let cs := BrLaw.Texto.stringToChars ev.trechoExato
  ev.fim > ev.inicio && ev.fim - ev.inicio == cs.length &&
  ev.linhaInicio == 1 && ev.linhaFim == 1 &&
  ev.trechoPartes.isEmpty

def checkReceitaAlienacaoDespesaCorrenteLrf
    (evSancao evData evReceita evDestino : FonteTrecho)
    (dataSancao : Dia) (artigo : Nat) (vinculo : VinculoAlienacaoLrf) : Bool :=
  evSancao.papel == "formula_sancao" && evData.papel == "data_norma" &&
  evReceita.papel == "receita_alienacao" && evDestino.papel == "destino_despesa_corrente" &&
  evData.tipoFonte == .catalogoSapl && evData.ponteiroJson == "/data" &&
  evData.trechoPartes.isEmpty &&
  mesmoTexto evSancao evReceita && mesmoTexto evReceita evDestino &&
  mesmaFonteTextoCatalogo evSancao evData &&
  recorteTextoLrf evSancao && recorteTextoLrf evReceita && recorteTextoLrf evDestino &&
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

/-! ### LRF arts. 14 e 14-A (renúncia de receita e benefícios de longo prazo a PJ) -/

private def ehPontuacaoBordaLrf (c : Char) : Bool :=
  c == '.' || c == ',' || c == ';' || c == ':' || c == '(' || c == ')' || c == '"'

private def decodificarNatDigitosChars (cs : List Char) (minLen maxLen : Nat) : Option Nat :=
  let rec go : List Char → Nat → Nat → Option Nat
    | [], count, acc =>
      if minLen ≤ count && count ≤ maxLen then some acc else none
    | c :: rest, count, acc =>
      if ehDigitoAscii c && count < maxLen then
        go rest (count + 1) (acc * 10 + (c.toNat - '0'.toNat))
      else
        none
  go cs 0 0

private def fraseCompletaChars (cs : List Char) : Bool :=
  let n := cs.length
  if n == 0 || n > 384 then false
  else
    match cs.reverse.dropWhile ehEspaco with
    | '.' :: _ | ';' :: _ => true
    | _ => false

private def tokenizarNormChars (cs : List Char) : List (List Char) :=
  let rec go (rest : List Char) (cur : List Char) (acc : List (List Char)) : List (List Char) :=
    match rest with
    | [] =>
      let acc := if cur.isEmpty then acc else cur.reverse :: acc
      acc.reverse
    | c :: tail =>
      if ehEspaco c then
        if cur.isEmpty then go tail [] acc
        else go tail [] (cur.reverse :: acc)
      else
        go tail (charAsciiMinuscula c :: cur) acc
  go cs [] []

private def limparTokenChars (cs : List Char) : List Char :=
  let cs1 := cs.dropWhile ehPontuacaoBordaLrf
  (cs1.reverse.dropWhile ehPontuacaoBordaLrf).reverse

private def tokensLimposChars (raw : List (List Char)) : List (List Char) :=
  (raw.map limparTokenChars).filter (fun t => !t.isEmpty)

private def artigoCabecalhoChars (cs : List Char) : Option Nat := do
  let digitos := cs.takeWhile ehDigitoAscii
  let resto := cs.drop digitos.length
  let okSufixo := match resto with
    | [] | ['.'] | ['º'] | ['º', '.'] | ['°'] | ['°', '.'] => true
    | _ => false
  if !okSufixo then none else
    let n ← decodificarNatDigitosChars digitos 1 4
    if n > 0 then some (100 * n) else none

private def mesPtChars : List Char → Option Nat
  | ['j', 'a', 'n', 'e', 'i', 'r', 'o'] => some 1
  | ['f', 'e', 'v', 'e', 'r', 'e', 'i', 'r', 'o'] => some 2
  | ['m', 'a', 'r', 'c', 'o'] | ['m', 'a', 'r', 'ç', 'o'] => some 3
  | ['a', 'b', 'r', 'i', 'l'] => some 4
  | ['m', 'a', 'i', 'o'] => some 5
  | ['j', 'u', 'n', 'h', 'o'] => some 6
  | ['j', 'u', 'l', 'h', 'o'] => some 7
  | ['a', 'g', 'o', 's', 't', 'o'] => some 8
  | ['s', 'e', 't', 'e', 'm', 'b', 'r', 'o'] => some 9
  | ['o', 'u', 't', 'u', 'b', 'r', 'o'] => some 10
  | ['n', 'o', 'v', 'e', 'm', 'b', 'r', 'o'] => some 11
  | ['d', 'e', 'z', 'e', 'm', 'b', 'r', 'o'] => some 12
  | _ => none

private def decodificarDataBarraChars (cs : List Char) : Option Dia :=
  match limparTokenChars cs with
  | [d1, d2, '/', m1, m2, '/', y1, y2, y3, y4] =>
    match decodificarNatDigitosChars [d1, d2] 2 2,
          decodificarNatDigitosChars [m1, m2] 2 2,
          decodificarNatDigitosChars [y1, y2, y3, y4] 4 4 with
    | some dia, some mes, some ano => BrLaw.Texto.dataParaInt dia mes ano
    | _, _, _ => none
  | _ => none

/-- Decodifica estritamente uma data `DD/MM/YYYY` válida (com pontuação final opcional). -/
def decodificarDataBarraDia (s : String) : Option Dia :=
  decodificarDataBarraChars (BrLaw.Texto.stringToChars s)

private def removerOrdinalDiaChars (cs : List Char) : List Char :=
  match cs.reverse with
  | 'º' :: revRest | '°' :: revRest => revRest.reverse
  | _ => cs

private def decodificarDataExtenso5Chars
    (dTok de1 mTok de2 aTok : List Char) : Option Dia :=
  if de1 != ['d', 'e'] || de2 != ['d', 'e'] then none
  else
    match decodificarNatDigitosChars (removerOrdinalDiaChars dTok) 1 2,
          mesPtChars mTok,
          decodificarNatDigitosChars (limparTokenChars aTok) 4 4 with
    | some dia, some mes, some ano => BrLaw.Texto.dataParaInt dia mes ano
    | _, _, _ => none

private def decodificarDataExtenso6Chars
    (dTok ordTok de1 mTok de2 aTok : List Char) : Option Dia :=
  if (ordTok != ['º'] && ordTok != ['°']) || de1 != ['d', 'e'] || de2 != ['d', 'e'] then none
  else
    match decodificarNatDigitosChars dTok 1 2,
          mesPtChars mTok,
          decodificarNatDigitosChars (limparTokenChars aTok) 4 4 with
    | some dia, some mes, some ano => BrLaw.Texto.dataParaInt dia mes ano
    | _, _, _ => none

private def ehAteOuLimiteChars : List Char → Bool
  | ['a', 't', 'e'] | ['l', 'i', 'm', 'i', 't', 'e'] => true
  | _ => false

private def ehPreenchedorAteChars : List Char → Bool
  | ['o'] | ['a'] | ['d', 'i', 'a'] | ['d', 'a', 't', 'a'] | ['d', 'e'] | ['e', 'm'] => true
  | _ => false

private def avancarJanelaPrazoChars (tok : List Char) (ateWin antesWin : Nat) : Nat × Nat :=
  let ate' :=
    if ehAteOuLimiteChars tok then 4
    else if ateWin > 0 && ehPreenchedorAteChars tok then ateWin - 1
    else 0
  let antes' :=
    if tok == ['a', 'n', 't', 'e', 's'] then 2
    else if antesWin > 0 && tok == ['d', 'e'] then antesWin - 1
    else 0
  (ate', antes')

/-- Extrai uma única data válida (por extenso ou `DD/MM/YYYY`) dos tokens já normalizados.
    Quando `rejeitarAte = true`, rejeita datas precedidas por `até [o/a] [dia/data] [de]`,
    `limite` ou `antes de` (prazos-limite). -/
private def extrairDataUnicaChars (rawToks : List (List Char)) (rejeitarAte : Bool) : Option Dia :=
  let rec go : Nat → List (List Char) → Nat → Nat → List Dia → Bool → Option Dia
    | _, [], _, _, found, rejected =>
      if rejected then none
      else
        match found with
        | [d] => some d
        | _ => none
    | 0, _, _, _, _, _ => none
    | fuel + 1, rest, ateWin, antesWin, found, rejected =>
      if rejected then none
      else
        match rest with
        | [] => none
        | t :: tail =>
          let curClean := limparTokenChars t
          let emPrazoLimite := rejeitarAte && (ateWin > 0 || antesWin > 0)
          match decodificarDataBarraChars t with
          | some d =>
            let (a', b') := avancarJanelaPrazoChars curClean ateWin antesWin
            go fuel tail a' b' (d :: found) emPrazoLimite
          | none =>
            let ext5? :=
              match rest with
              | dTok :: de1 :: mTok :: de2 :: aTok :: after5 =>
                match decodificarDataExtenso5Chars dTok de1 mTok de2 aTok with
                | some dt => some (dt, aTok, after5)
                | none => none
              | _ => none
            match ext5? with
            | some (dt, lastTok, after5) =>
              let (a', b') := avancarJanelaPrazoChars (limparTokenChars lastTok) 0 0
              go fuel after5 a' b' (dt :: found) emPrazoLimite
            | none =>
              let ext6? :=
                match rest with
                | dTok :: ordTok :: de1 :: mTok :: de2 :: aTok :: after6 =>
                  match decodificarDataExtenso6Chars dTok ordTok de1 mTok de2 aTok with
                  | some dt => some (dt, aTok, after6)
                  | none => none
                | _ => none
              match ext6? with
              | some (dt, lastTok, after6) =>
                let (a', b') := avancarJanelaPrazoChars (limparTokenChars lastTok) 0 0
                go fuel after6 a' b' (dt :: found) emPrazoLimite
              | none =>
                let (a', b') := avancarJanelaPrazoChars curClean ateWin antesWin
                go fuel tail a' b' found false
  go rawToks.length rawToks 0 0 [] false

private def ehMarcadorNumLrf : List Char → Bool
  | ['n'] | ['n', 'º'] | ['n', '°'] => true
  | _ => false

/-- Verifica referência explícita ao art. 14 da LRF (LC 101/2000), distinguindo `14` de `14-a`. -/
private def contemRefLrfArt14Chars (clean : List (List Char)) : Bool :=
  let rec go : List (List Char) → Bool → Bool → Bool
    | [], temArt14, temLrf => temArt14 && temLrf
    | toks, temArt14, temLrf =>
      if temArt14 && temLrf then true
      else
        let art14' := temArt14 || match toks with
          | ['a', 'r', 't'] :: ['1', '4'] :: _
          | ['a', 'r', 't', 'i', 'g', 'o'] :: ['1', '4'] :: _ => true
          | _ => false
        let lrf' := temLrf || match toks with
          | ['l', 'r', 'f'] :: _ => true
          | ['r', 'e', 's', 'p', 'o', 'n', 's', 'a', 'b', 'i', 'l', 'i', 'd', 'a', 'd', 'e'] ::
            ['f', 'i', 's', 'c', 'a', 'l'] :: _ => true
          | ['l', 'c'] :: ['1', '0', '1', '/', '2', '0', '0', '0'] :: _ => true
          | ['l', 'c'] :: ['1', '0', '1'] :: ['d', 'e'] :: ['2', '0', '0', '0'] :: _ => true
          | ['l', 'c'] :: m :: ['1', '0', '1', '/', '2', '0', '0', '0'] :: _ => ehMarcadorNumLrf m
          | ['l', 'e', 'i'] :: ['c', 'o', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r'] ::
            ['1', '0', '1', '/', '2', '0', '0', '0'] :: _ => true
          | ['l', 'e', 'i'] :: ['c', 'o', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r'] ::
            m :: ['1', '0', '1', '/', '2', '0', '0', '0'] :: _ =>
            ehMarcadorNumLrf m || m == ['n', 'o']
          | ['l', 'e', 'i'] :: ['c', 'o', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r'] ::
            ['1', '0', '1'] :: ['d', 'e'] :: ['2', '0', '0', '0'] :: _ => true
          | ['l', 'e', 'i'] :: ['c', 'o', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r'] ::
            m :: ['1', '0', '1'] :: ['d', 'e'] :: ['2', '0', '0', '0'] :: _ => ehMarcadorNumLrf m
          | _ => false
        match toks with
        | _ :: rest => go rest art14' lrf'
        | [] => art14' && lrf'
  go clean false false

private def contemViaIChars : List (List Char) → Bool
  | [] => false
  | toks =>
    let hit := match toks with
      | ['i', 'n', 'c', 'i', 's', 'o'] :: ['i'] :: _ => true
      | ['a', 'r', 't'] :: ['1', '4'] :: ['i'] :: _
      | ['a', 'r', 't', 'i', 'g', 'o'] :: ['1', '4'] :: ['i'] :: _ => true
      | ['e', 's', 't', 'i', 'm', 'a', 't', 'i', 'v', 'a'] :: ['d', 'e'] ::
        ['r', 'e', 'c', 'e', 'i', 't', 'a'] :: ['d', 'a'] ::
        ['l', 'e', 'i'] :: ['o', 'r', 'c', 'a', 'm', 'e', 'n', 't', 'a', 'r', 'i', 'a'] :: _ => true
      | ['e', 's', 't', 'i', 'm', 'a', 't', 'i', 'v', 'a'] :: ['d', 'e'] ::
        ['r', 'e', 'c', 'e', 'i', 't', 'a'] :: ['d', 'a'] :: ['l', 'o', 'a'] :: _ => true
      | ['n', 'a', 'o'] :: ['a', 'f', 'e', 't', 'a', 'r', 'a'] :: ['a', 's'] ::
        ['m', 'e', 't', 'a', 's'] :: ['d', 'e'] ::
        ['r', 'e', 's', 'u', 'l', 't', 'a', 'd', 'o', 's'] :: ['f', 'i', 's', 'c', 'a', 'i', 's'] :: _ => true
      | _ => false
    if hit then true
    else match toks with
      | _ :: rest => contemViaIChars rest
      | [] => false

private def ehPalavraExclBeneficio1 : List Char → Bool
  | ['t', 'a', 'r', 'i', 'f', 'a'] | ['t', 'a', 'r', 'i', 'f', 'a', 's']
  | ['c', 'a', 'l', 'a', 'm', 'i', 'd', 'a', 'd', 'e']
  | ['e', 'm', 'e', 'r', 'g', 'e', 'n', 'c', 'i', 'a']
  | ['v', 'e', 'd', 'a', 'd', 'a'] | ['v', 'e', 'd', 'a', 'd', 'o']
  | ['p', 'r', 'o', 'i', 'b', 'i', 'd', 'a'] | ['p', 'r', 'o', 'i', 'b', 'i', 'd', 'o']
  | ['r', 'e', 'v', 'o', 'g', 'a'] | ['r', 'e', 'v', 'o', 'g', 'a', 'd', 'o']
  | ['r', 'e', 'v', 'o', 'g', 'a', 'd', 'a'] => true
  | _ => false

private def ehVerboFicaSg : List Char → Bool
  | ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'o'] | ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'a']
  | ['i', 'n', 's', 't', 'i', 't', 'u', 'i', 'd', 'o'] | ['i', 'n', 's', 't', 'i', 't', 'u', 'i', 'd', 'a']
  | ['o', 'u', 't', 'o', 'r', 'g', 'a', 'd', 'o'] | ['o', 'u', 't', 'o', 'r', 'g', 'a', 'd', 'a']
  | ['a', 'u', 't', 'o', 'r', 'i', 'z', 'a', 'd', 'o'] | ['a', 'u', 't', 'o', 'r', 'i', 'z', 'a', 'd', 'a']
  | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'o'] | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'a']
  | ['i', 's', 'e', 'n', 't', 'o'] | ['i', 's', 'e', 'n', 't', 'a']
  | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'o'] | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'a']
  | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'o'] | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'a']
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'o'] | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'a'] => true
  | _ => false

private def ehVerboFicaPl : List Char → Bool
  | ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'o', 's'] | ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'a', 's']
  | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'o', 's'] | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'a', 's']
  | ['i', 's', 'e', 'n', 't', 'o', 's'] | ['i', 's', 'e', 'n', 't', 'a', 's']
  | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'o', 's'] | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'a', 's']
  | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'o', 's'] | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'a', 's'] => true
  | _ => false

private def ehVerboDiretoBeneficio : List Char → Bool
  | ['c', 'o', 'n', 'c', 'e', 'd', 'e'] | ['c', 'o', 'n', 'c', 'e', 'd', 'e', 'm']
  | ['i', 'n', 's', 't', 'i', 't', 'u', 'i'] | ['o', 'u', 't', 'o', 'r', 'g', 'a']
  | ['r', 'e', 'd', 'u', 'z'] | ['i', 's', 'e', 'n', 't', 'a']
  | ['r', 'e', 'm', 'i', 't', 'e'] | ['a', 'n', 'i', 's', 't', 'i', 'a'] => true
  | _ => false

private def ehPalavraNaturezaTributaria1 : List Char → Bool
  | ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o'] | ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'a']
  | ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o', 's'] | ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'a', 's']
  | ['t', 'r', 'i', 'b', 'u', 't', 'o'] | ['t', 'r', 'i', 'b', 'u', 't', 'o', 's']
  | ['f', 'i', 's', 'c', 'a', 'l'] | ['f', 'i', 's', 'c', 'a', 'i', 's']
  | ['i', 'm', 'p', 'o', 's', 't', 'o'] | ['i', 'm', 'p', 'o', 's', 't', 'o', 's']
  | ['i', 'p', 't', 'u'] | ['i', 's', 's'] | ['i', 's', 's', 'q', 'n'] | ['i', 't', 'b', 'i']
  | ['t', 'a', 'x', 'a'] | ['t', 'a', 'x', 'a', 's']
  | ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a'] | ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a', 's'] => true
  | _ => false

private def ehPalavraRenunciaDireta1 : List Char → Bool
  | ['i', 's', 'e', 'n', 'c', 'a', 'o']
  | ['i', 's', 'e', 'n', 't', 'o'] | ['i', 's', 'e', 'n', 't', 'a']
  | ['i', 's', 'e', 'n', 't', 'o', 's'] | ['i', 's', 'e', 'n', 't', 'a', 's']
  | ['r', 'e', 'm', 'i', 's', 's', 'a', 'o']
  | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'o'] | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'a']
  | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'o', 's'] | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'a', 's']
  | ['a', 'n', 'i', 's', 't', 'i', 'a']
  | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'o'] | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'a']
  | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'o', 's'] | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'a', 's']
  | ['d', 'i', 'f', 'e', 'r', 'i', 'm', 'e', 'n', 't', 'o'] => true
  | _ => false

private def ehPalavraReducaoVerb1 : List Char → Bool
  | ['r', 'e', 'd', 'u', 'c', 'a', 'o'] | ['r', 'e', 'd', 'u', 'c', 'o', 'e', 's']
  | ['d', 'e', 's', 'c', 'o', 'n', 't', 'o'] | ['d', 'e', 's', 'c', 'o', 'n', 't', 'o', 's']
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a'] | ['r', 'e', 'd', 'u', 'z']
  | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'o'] | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'a']
  | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'o', 's'] | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'a', 's'] => true
  | _ => false

private def ehPalavraReducaoObj1 : List Char → Bool
  | ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a'] | ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a', 's']
  | ['t', 'r', 'i', 'b', 'u', 't', 'o'] | ['t', 'r', 'i', 'b', 'u', 't', 'o', 's']
  | ['i', 'm', 'p', 'o', 's', 't', 'o'] | ['i', 'm', 'p', 'o', 's', 't', 'o', 's']
  | ['i', 'p', 't', 'u'] | ['i', 's', 's'] | ['i', 's', 's', 'q', 'n'] | ['i', 't', 'b', 'i']
  | ['t', 'a', 'x', 'a'] | ['t', 'a', 'x', 'a', 's']
  | ['j', 'u', 'r', 'o', 's'] | ['m', 'u', 'l', 't', 'a'] | ['m', 'u', 'l', 't', 'a', 's'] => true
  | _ => false

private def ehVerboDiretoRenuncia1 : List Char → Bool
  | ['r', 'e', 'd', 'u', 'z'] | ['i', 's', 'e', 'n', 't', 'a']
  | ['r', 'e', 'm', 'i', 't', 'e'] | ['a', 'n', 'i', 's', 't', 'i', 'a'] => true
  | _ => false

private def ehVerboFicaDiretoRenuncia1 : List Char → Bool
  | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'o'] | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'a']
  | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'o', 's'] | ['r', 'e', 'd', 'u', 'z', 'i', 'd', 'a', 's']
  | ['i', 's', 'e', 'n', 't', 'o'] | ['i', 's', 'e', 'n', 't', 'a']
  | ['i', 's', 'e', 'n', 't', 'o', 's'] | ['i', 's', 'e', 'n', 't', 'a', 's']
  | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'o'] | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'a']
  | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'o', 's'] | ['r', 'e', 'm', 'i', 't', 'i', 'd', 'a', 's']
  | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'o'] | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'a']
  | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'o', 's'] | ['a', 'n', 'i', 's', 't', 'i', 'a', 'd', 'a', 's']
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'o'] | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'a'] => true
  | _ => false

private def ehConectorNegBeneficio : List Char → Bool
  | ['o', 'u'] | ['n', 'e', 'm'] | ['e'] | ['o'] | ['a'] | ['o', 's'] | ['a', 's'] | ['d', 'e'] => true
  | _ => false

private def decodificarBeneficioTributarioArt14Chars
    (cs : List Char) (rawToks clean : List (List Char)) : Option Nat := do
  if !fraseCompletaChars cs then none else
    let ['a', 'r', 't', '.'] :: num :: _ := rawToks | none
    let artigo ← artigoCabecalhoChars num
    let rec scan
        (toks : List (List Char))
        (excl carGeral carNaoGeral tax renDir redVerb redObj : Bool)
        (negWin grantWin : Nat) : Bool :=
      if excl then false
      else match toks with
      | [] =>
        let isencaoGeral := carGeral && !carNaoGeral
        !isencaoGeral && tax && (renDir || (redVerb && redObj))
      | t :: rest =>
        let ehNegTok := t == ['s', 'e', 'm'] || t == ['n', 'a', 'o']
        let ehRenDirTok := ehPalavraRenunciaDireta1 t || match toks with
          | ['c', 'r', 'e', 'd', 'i', 't', 'o'] :: ['p', 'r', 'e', 's', 'u', 'm', 'i', 'd', 'o'] :: _
          | ['s', 'u', 'b', 's', 'i', 'd', 'i', 'o'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o'] :: _
          | ['s', 'u', 'b', 's', 'i', 'd', 'i', 'o'] :: ['f', 'i', 's', 'c', 'a', 'l'] :: _
          | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'o'] :: ['f', 'i', 's', 'c', 'a', 'l'] :: _
          | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'o', 's'] :: ['f', 'i', 's', 'c', 'a', 'i', 's'] :: _
          | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'o'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o'] :: _
          | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'o', 's'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o', 's'] :: _
          | ['i', 'n', 'c', 'e', 'n', 't', 'i', 'v', 'o'] :: ['f', 'i', 's', 'c', 'a', 'l'] :: _
          | ['i', 'n', 'c', 'e', 'n', 't', 'i', 'v', 'o', 's'] :: ['f', 'i', 's', 'c', 'a', 'i', 's'] :: _
          | ['i', 'n', 'c', 'e', 'n', 't', 'i', 'v', 'o'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o'] :: _
          | ['i', 'n', 'c', 'e', 'n', 't', 'i', 'v', 'o', 's'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o', 's'] :: _
          | ['r', 'e', 'n', 'u', 'n', 'c', 'i', 'a'] :: ['d', 'e'] :: ['r', 'e', 'c', 'e', 'i', 't', 'a'] :: _
          | ['r', 'e', 'n', 'u', 'n', 'c', 'i', 'a'] :: ['f', 'i', 's', 'c', 'a', 'l'] :: _ => true
          | _ => false
        let ehRedVerbTok := ehPalavraReducaoVerb1 t
        let ehVerboGrant := ehVerboDiretoBeneficio t || match toks with
          | ['f', 'i', 'c', 'a'] :: w :: _ => ehVerboFicaSg w
          | ['f', 'i', 'c', 'a', 'm'] :: w :: _ => ehVerboFicaPl w
          | _ => false
        let ehVerboDiretoRen := ehVerboDiretoRenuncia1 t || match toks with
          | ['f', 'i', 'c', 'a'] :: w :: _ => ehVerboFicaDiretoRenuncia1 w
          | ['f', 'i', 'c', 'a', 'm'] :: w :: _ => ehVerboFicaDiretoRenuncia1 w
          | _ => false
        let negadoAqui := negWin > 0 && (ehRenDirTok || ehRedVerbTok || ehVerboDiretoRen)
        let excl' := negadoAqui || ehPalavraExclBeneficio1 t || match toks with
          | ['n', 'a', 'o'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o'] :: _
          | ['n', 'a', 'o'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'o', 's'] :: _
          | ['n', 'a', 'o'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'a'] :: _
          | ['n', 'a', 'o'] :: ['t', 'r', 'i', 'b', 'u', 't', 'a', 'r', 'i', 'a', 's'] :: _
          | ['p', 'r', 'e', 'c', 'o'] :: ['p', 'u', 'b', 'l', 'i', 'c', 'o'] :: _
          | ['p', 'r', 'e', 'c', 'o', 's'] :: ['p', 'u', 'b', 'l', 'i', 'c', 'o', 's'] :: _
          | ['m', 'u', 'l', 't', 'a'] :: ['a', 'd', 'm', 'i', 'n', 'i', 's', 't', 'r', 'a', 't', 'i', 'v', 'a'] :: _
          | ['m', 'u', 'l', 't', 'a', 's'] :: ['a', 'd', 'm', 'i', 'n', 'i', 's', 't', 'r', 'a', 't', 'i', 'v', 'a', 's'] :: _
          | ['c', 'r', 'e', 'd', 'i', 't', 'o'] :: ['p', 'r', 'i', 'v', 'a', 'd', 'o'] :: _
          | ['c', 'r', 'e', 'd', 'i', 't', 'o', 's'] :: ['p', 'r', 'i', 'v', 'a', 'd', 'o', 's'] :: _
          | ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: ['d', 'e'] :: ['c', 'r', 'e', 'd', 'i', 't', 'o'] :: _
          | ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: ['d', 'e'] :: ['c', 'r', 'e', 'd', 'i', 't', 'o', 's'] :: _
          | ['d', 'e', 'b', 'i', 't', 'o', 's'] :: ['c', 'i', 'v', 'i', 's'] :: _
          | ['c', 'u', 's', 't', 'o'] :: ['d', 'e'] :: ['c', 'o', 'b', 'r', 'a', 'n', 'c', 'a'] :: _
          | ['c', 'u', 's', 't', 'o', 's'] :: ['d', 'e'] :: ['c', 'o', 'b', 'r', 'a', 'n', 'c', 'a'] :: _
          | ['i', 'n', 'f', 'e', 'r', 'i', 'o', 'r'] :: ['a', 'o'] :: ['c', 'u', 's', 't', 'o'] :: _
          | ['i', 'n', 'f', 'e', 'r', 'i', 'o', 'r', 'e', 's'] :: ['a', 'o', 's'] :: ['c', 'u', 's', 't', 'o', 's'] :: _
          | ['n', 'a', 'o'] :: ['c', 'o', 'n', 'c', 'e', 'd', 'e'] :: _
          | ['n', 'a', 'o'] :: ['i', 'm', 'p', 'l', 'i', 'c', 'a'] :: _
          | ['n', 'a', 'o'] :: ['c', 'o', 'n', 's', 't', 'i', 't', 'u', 'i'] :: _
          | ['s', 'e', 'm'] :: ['r', 'e', 'n', 'u', 'n', 'c', 'i', 'a'] :: _
          | ['f', 'o', 'i'] :: ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'a'] :: _
          | ['f', 'o', 'i'] :: ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'o'] :: _
          | ['f', 'o', 'r', 'a', 'm'] :: ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'a', 's'] :: _
          | ['f', 'o', 'r', 'a', 'm'] :: ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'o', 's'] :: _ => true
          | _ => false
        let carGeral' := carGeral || match toks with
          | ['c', 'a', 'r', 'a', 't', 'e', 'r'] :: ['g', 'e', 'r', 'a', 'l'] :: _ => true
          | _ => false
        let carNaoGeral' := carNaoGeral || match toks with
          | ['c', 'a', 'r', 'a', 't', 'e', 'r'] :: ['n', 'a', 'o'] :: ['g', 'e', 'r', 'a', 'l'] :: _ => true
          | _ => false
        let ehBaseCalc := match toks with
          | ['b', 'a', 's', 'e'] :: ['d', 'e'] :: ['c', 'a', 'l', 'c', 'u', 'l', 'o'] :: _ => true
          | _ => false
        let tax' := tax || ehPalavraNaturezaTributaria1 t || ehBaseCalc || match toks with
          | ['c', 'o', 'n', 't', 'r', 'i', 'b', 'u', 'i', 'c', 'a', 'o'] :: ['d', 'e'] ::
            ['m', 'e', 'l', 'h', 'o', 'r', 'i', 'a'] :: _ => true
          | _ => false
        let emPosicaoAfirmativa := negWin == 0 && (grantWin > 0 || ehVerboDiretoRen)
        let renDir' := renDir || (emPosicaoAfirmativa && ehRenDirTok)
        let redVerb' := redVerb || (emPosicaoAfirmativa && ehRedVerbTok)
        let redObj' := redObj || ehPalavraReducaoObj1 t || ehBaseCalc
        let negWin' :=
          if ehNegTok then 4
          else if negWin > 0 && ehConectorNegBeneficio t then 3
          else if negWin > 0 then negWin - 1
          else 0
        let grantWin' :=
          if ehNegTok then 0
          else if ehVerboGrant then 6
          else if t == ['c', 'o', 'm'] then max grantWin 3
          else if grantWin > 0 then grantWin - 1
          else 0
        scan rest excl' carGeral' carNaoGeral' tax' renDir' redVerb' redObj' negWin' grantWin'
    if scan clean false false false false false false false 0 0 then
      some artigo
    else
      none

/-- Decodifica cláusula operativa completa de concessão de benefício tributário com renúncia de receita,
    retornando a designação do artigo (`100 * n`). Exclui débitos não tributários, parcelamento puro,
    compensação de crédito privado, cancelamento abaixo do custo de cobrança e calamidade/emergência. -/
def decodificarBeneficioTributarioArt14 (s : String) : Option Nat :=
  let cs := BrLaw.Texto.stringToChars s
  let raw := tokenizarNormChars cs
  decodificarBeneficioTributarioArt14Chars cs raw (tokensLimposChars raw)

private def ehPalavraExercicioLrf : List Char → Bool
  | ['e', 'x', 'e', 'r', 'c', 'i', 'c', 'i', 'o', 's']
  | ['e', 'x', 'e', 'r', 'c', 'i', 'c', 'i', 'o']
  | ['a', 'n', 'o', 's']
  | ['t', 'r', 'i', 'e', 'n', 'i', 'o'] => true
  | _ => false

private def ehPalavraAbertoCrono1 : List Char → Bool
  | ['i', 'n', 'c', 'l', 'u', 's', 'i', 'v', 'e']
  | ['s', 'e', 'g', 'u', 'i', 'n', 't', 'e', 's']
  | ['p', 'a', 'r', 'c', 'i', 'a', 'l']
  | ['p', 'r', 'e', 'l', 'i', 'm', 'i', 'n', 'a', 'r']
  | ['e', 'x', 'e', 'm', 'p', 'l', 'i', 'f', 'i', 'c', 'a', 't', 'i', 'v', 'o']
  | ['c', 'a', 'l', 'a', 'm', 'i', 'd', 'a', 'd', 'e']
  | ['e', 'm', 'e', 'r', 'g', 'e', 'n', 'c', 'i', 'a']
  | ['b', 'a', 's', 'e', 'a', 'd', 'a'] | ['b', 'a', 's', 'e', 'a', 'd', 'o']
  | ['a', 'r', 'r', 'e', 'c', 'a', 'd', 'a', 'c', 'a', 'o']
  | ['a', 'r', 'r', 'e', 'c', 'a', 'd', 'a', 'd', 'a'] | ['a', 'r', 'r', 'e', 'c', 'a', 'd', 'a', 'd', 'o']
  | ['h', 'i', 's', 't', 'o', 'r', 'i', 'c', 'o'] | ['h', 'i', 's', 't', 'o', 'r', 'i', 'c', 'a']
  | ['a', 'n', 't', 'e', 'r', 'i', 'o', 'r', 'e', 's'] => true
  | _ => false

private def decodificarCronogramaArt14Chars (cs : List Char) : Option (Nat × Nat × Nat) :=
  if !fraseCompletaChars cs then none
  else
    let clean := tokensLimposChars (tokenizarNormChars cs)
    let rec scan
        (toks : List (List Char))
        (temImpacto temExercicio temAberto : Bool)
        (anosRev : List Nat)
        (temFechado : Option (Nat × Nat × Nat)) : Option (Nat × Nat × Nat) :=
      if temAberto then none
      else match toks with
      | [] =>
        if !temImpacto || !temExercicio then none
        else match anosRev.reverse, temFechado with
          | [a1, a2, a3], some (f1, f2, f3) =>
            if a1 == f1 && a2 == f2 && a3 == f3 && a1 != a2 && a1 != a3 && a2 != a3 then
              some (a1, a2, a3)
            else none
          | _, _ => none
      | t :: rest =>
        let imp' := temImpacto || match toks with
          | ['i', 'm', 'p', 'a', 'c', 't', 'o'] :: ['o', 'r', 'c', 'a', 'm', 'e', 'n', 't', 'a', 'r', 'i', 'o'] :: _
          | ['i', 'm', 'p', 'a', 'c', 't', 'o'] ::
            ['o', 'r', 'c', 'a', 'm', 'e', 'n', 't', 'a', 'r', 'i', 'o', '-', 'f', 'i', 'n', 'a', 'n', 'c', 'e', 'i', 'r', 'o'] :: _
          | ['i', 'm', 'p', 'a', 'c', 't', 'o'] :: ['f', 'i', 'n', 'a', 'n', 'c', 'e', 'i', 'r', 'o'] :: _
          | ['e', 's', 't', 'i', 'm', 'a', 't', 'i', 'v', 'a'] :: ['d', 'e'] :: ['i', 'm', 'p', 'a', 'c', 't', 'o'] :: _
          | ['e', 's', 't', 'i', 'm', 'a', 't', 'i', 'v', 'a'] :: ['d', 'o'] :: ['i', 'm', 'p', 'a', 'c', 't', 'o'] :: _ => true
          | _ => false
        let ex' := temExercicio || ehPalavraExercicioLrf t
        let aberto' := ehPalavraAbertoCrono1 t || match toks with
          | ['e', 'n', 't', 'r', 'e'] :: ['o', 'u', 't', 'r', 'o', 's'] :: _
          | ['d', 'e', 'n', 't', 'r', 'e'] :: ['o', 'u', 't', 'r', 'o', 's'] :: _
          | ['n', 'a', 'o'] :: ['e', 'x', 'a', 'u', 's', 't', 'i', 'v', 'o'] :: _
          | ['a'] :: ['p', 'a', 'r', 't', 'i', 'r'] :: _
          | ['e'] :: ['p', 'o', 's', 't', 'e', 'r', 'i', 'o', 'r', 'e', 's'] :: _
          | ['e'] :: ['s', 'u', 'b', 's', 'e', 'q', 'u', 'e', 'n', 't', 'e', 's'] :: _
          | ['c', 'o', 'm'] :: ['b', 'a', 's', 'e'] :: _
          | ['m', 'e', 'd', 'i', 'a'] :: ['d', 'o', 's'] :: _
          | ['m', 'e', 'd', 'i', 'a'] :: ['d', 'e'] :: _
          | ['a', 'p', 'u', 'r', 'a', 'd', 'a'] :: ['n', 'o', 's'] :: _
          | ['a', 'p', 'u', 'r', 'a', 'd', 'o'] :: ['n', 'o', 's'] :: _
          | ['r', 'e', 'a', 'l', 'i', 'z', 'a', 'd', 'a'] :: ['n', 'o', 's'] :: _
          | ['r', 'e', 'a', 'l', 'i', 'z', 'a', 'd', 'o'] :: ['n', 'o', 's'] :: _
          | ['c', 'u', 's', 't', 'o'] :: ['d', 'e'] :: ['c', 'o', 'b', 'r', 'a', 'n', 'c', 'a'] :: _
          | ['c', 'u', 's', 't', 'o', 's'] :: ['d', 'e'] :: ['c', 'o', 'b', 'r', 'a', 'n', 'c', 'a'] :: _ => true
          | _ => false
        let anosRev' := match decodificarNatDigitosChars t 4 4 with
          | some y => if 1900 ≤ y && y ≤ 2100 then y :: anosRev else anosRev
          | none => anosRev
        let fechado' := match temFechado with
          | some _ => temFechado
          | none => match toks with
            | t1 :: t2 :: ['e'] :: t3 :: _ =>
              match decodificarNatDigitosChars t1 4 4,
                    decodificarNatDigitosChars t2 4 4,
                    decodificarNatDigitosChars t3 4 4 with
              | some y1, some y2, some y3 =>
                if 1900 ≤ y1 && y1 ≤ 2100 && 1900 ≤ y2 && y2 ≤ 2100 && 1900 ≤ y3 && y3 ≤ 2100 then
                  some (y1, y2, y3)
                else none
              | _, _, _ => none
            | _ => none
        scan rest imp' ex' aberto' anosRev' fechado'
    scan clean false false false [] none

/-- Decodifica um cronograma completo e fechado de exatamente 3 exercícios distintos na cláusula
    de estimativa de impacto orçamentário-financeiro. Rejeita listas incompletas ou abertas. -/
def decodificarCronogramaArt14 (s : String) : Option (Nat × Nat × Nat) :=
  decodificarCronogramaArt14Chars (BrLaw.Texto.stringToChars s)

private def ehAuxiliarDispensa1 : List Char → Bool
  | ['f', 'i', 'c', 'a'] | ['f', 'i', 'c', 'a', 'm']
  | ['e'] | ['s', 'a', 'o'] | ['s', 'e', 'r', 'a'] | ['s', 'e', 'r', 'a', 'o']
  | ['c', 'o', 'n', 's', 'i', 'd', 'e', 'r', 'a', '-', 's', 'e']
  | ['d', 'e', 'c', 'l', 'a', 'r', 'a', '-', 's', 'e'] => true
  | _ => false

private def ehParticipioDispensa1 : List Char → Bool
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'a']
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'o']
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'a', 's']
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'o', 's']
  | ['i', 'n', 'a', 'p', 'l', 'i', 'c', 'a', 'v', 'e', 'l']
  | ['a', 'f', 'a', 's', 't', 'a', 'd', 'a'] | ['a', 'f', 'a', 's', 't', 'a', 'd', 'o']
  | ['e', 'x', 'o', 'n', 'e', 'r', 'a', 'd', 'o'] | ['e', 'x', 'o', 'n', 'e', 'r', 'a', 'd', 'a'] => true
  | _ => false

private def ehPalavraDispensaAutonoma1 : List Char → Bool
  | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', '-', 's', 'e']
  | ['p', 'r', 'e', 's', 'c', 'i', 'n', 'd', 'e']
  | ['p', 'r', 'e', 's', 'c', 'i', 'n', 'd', 'e', 'm']
  | ['i', 'n', 'd', 'e', 'p', 'e', 'n', 'd', 'e', 'n', 't', 'e', 'm', 'e', 'n', 't', 'e'] => true
  | _ => false

private def ehPalavraDispensa1 (t : List Char) : Bool :=
  ehParticipioDispensa1 t || ehPalavraDispensaAutonoma1 t ||
    t == ['d', 'i', 's', 'p', 'e', 'n', 's', 'a']

private def ehPalavraObjetoArt14 : List Char → Bool
  | ['o', 'b', 's', 'e', 'r', 'v', 'a', 'n', 'c', 'i', 'a']
  | ['c', 'u', 'm', 'p', 'r', 'i', 'm', 'e', 'n', 't', 'o']
  | ['e', 'x', 'i', 'g', 'e', 'n', 'c', 'i', 'a'] | ['e', 'x', 'i', 'g', 'e', 'n', 'c', 'i', 'a', 's']
  | ['e', 's', 't', 'i', 'm', 'a', 't', 'i', 'v', 'a'] | ['i', 'm', 'p', 'a', 'c', 't', 'o']
  | ['r', 'e', 'q', 'u', 'i', 's', 'i', 't', 'o', 's'] | ['r', 'e', 'q', 'u', 'i', 's', 'i', 't', 'o']
  | ['d', 'i', 's', 'p', 'o', 's', 't', 'o'] | ['a', 'p', 'l', 'i', 'c', 'a', 'c', 'a', 'o'] => true
  | _ => false

private def decodificarDispensaArt14Chars (cs : List Char) : Bool :=
  if !fraseCompletaChars cs then false
  else
    let clean := tokensLimposChars (tokenizarNormChars cs)
    if !contemRefLrfArt14Chars clean || contemViaIChars clean then false
    else
      let rec scan (toks : List (List Char)) (excl disp obj : Bool) (naoWin : Nat) : Bool :=
        if excl then false
        else match toks with
        | [] => disp && obj
        | t :: rest =>
          let ehNaoSeAplica := match toks with
            | ['n', 'a', 'o'] :: ['s', 'e'] :: ['a', 'p', 'l', 'i', 'c', 'a'] :: _
            | ['n', 'a', 'o'] :: ['s', 'e'] :: ['a', 'p', 'l', 'i', 'c', 'a', 'm'] :: _ => true
            | _ => false
          let negDispAqui := naoWin > 0 && ehPalavraDispensa1 t
          let excl' :=
            negDispAqui ||
            t == ['c', 'a', 'l', 'a', 'm', 'i', 'd', 'a', 'd', 'e'] ||
            t == ['e', 'm', 'e', 'r', 'g', 'e', 'n', 'c', 'i', 'a'] ||
            match toks with
            | ['v', 'e', 'd', 'a', 'd', 'a'] :: ['a'] :: ['d', 'i', 's', 'p', 'e', 'n', 's', 'a'] :: _
            | ['i', 'n', 'c', 'i', 's', 'o'] :: ['i', 'i'] :: _
            | ['a', 'r', 't'] :: ['1', '4'] :: ['i', 'i'] :: _
            | ['a', 'r', 't', 'i', 'g', 'o'] :: ['1', '4'] :: ['i', 'i'] :: _
            | ['m', 'e', 'd', 'i', 'd', 'a'] :: ['d', 'e'] :: ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: _
            | ['m', 'e', 'd', 'i', 'd', 'a', 's'] :: ['d', 'e'] :: ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: _
            | ['o', 'b', 's', 'e', 'r', 'v', 'a', 'd', 'o'] :: ['o'] :: ['d', 'i', 's', 'p', 'o', 's', 't', 'o'] :: _
            | ['o', 'b', 's', 'e', 'r', 'v', 'a', 'd', 'o'] :: ['o'] :: ['a', 'r', 't'] :: _
            | ['a', 't', 'e', 'n', 'd', 'i', 'd', 'o'] :: ['o'] :: ['d', 'i', 's', 'p', 'o', 's', 't', 'o'] :: _
            | ['a', 't', 'e', 'n', 'd', 'i', 'd', 'o'] :: ['o'] :: ['a', 'r', 't'] :: _
            | ['c', 'u', 'm', 'p', 'r', 'i', 'd', 'o'] :: ['o'] :: ['a', 'r', 't'] :: _
            | ['c', 'u', 'm', 'p', 'r', 'i', 'd', 'o', 's'] :: ['o', 's'] :: ['r', 'e', 'q', 'u', 'i', 's', 'i', 't', 'o', 's'] :: _
            | ['c', 'u', 's', 't', 'o'] :: ['d', 'e'] :: ['c', 'o', 'b', 'r', 'a', 'n', 'c', 'a'] :: _
            | ['c', 'u', 's', 't', 'o', 's'] :: ['d', 'e'] :: ['c', 'o', 'b', 'r', 'a', 'n', 'c', 'a'] :: _
            | ['§'] :: ['3', 'º'] :: _ | ['§'] :: ['3', '°'] :: _
            | ['p', 'a', 'r', 'a', 'g', 'r', 'a', 'f', 'o'] :: ['3'] :: _ => true
            | _ => false
          let ehAffDisp :=
            naoWin == 0 && (
              ehNaoSeAplica ||
              ehPalavraDispensaAutonoma1 t ||
              (match toks with
              | a :: p :: _ => ehAuxiliarDispensa1 a && ehParticipioDispensa1 p
              | _ => false) ||
              (match toks with
              | ['s', 'e', 'm'] :: ['o', 'b', 's', 'e', 'r', 'v', 'a', 'n', 'c', 'i', 'a'] :: _
              | ['s', 'e', 'm'] :: ['a'] :: ['o', 'b', 's', 'e', 'r', 'v', 'a', 'n', 'c', 'i', 'a'] :: _
              | ['s', 'e', 'm'] :: ['c', 'u', 'm', 'p', 'r', 'i', 'm', 'e', 'n', 't', 'o'] :: _
              | ['s', 'e', 'm'] :: ['o'] :: ['c', 'u', 'm', 'p', 'r', 'i', 'm', 'e', 'n', 't', 'o'] :: _ => true
              | _ => false)
            )
          let disp' := disp || ehAffDisp
          let obj' := obj || ehPalavraObjetoArt14 t
          let naoWin' :=
            if t == ['n', 'a', 'o'] && !ehNaoSeAplica then 3
            else if naoWin > 0 then naoWin - 1
            else 0
          scan rest excl' disp' obj' naoWin'
      scan clean false false false 0

/-- Decodifica dispensa expressa do cumprimento do art. 14 da LRF (LC 101/2000).
    Rejeita negações, cumprimento regular, exceções legais e dispensa apenas do inciso II via inciso I. -/
def decodificarDispensaArt14 (s : String) : Bool :=
  decodificarDispensaArt14Chars (BrLaw.Texto.stringToChars s)

private def decodificarViaArt14Chars (cs : List Char) : BrLaw.Regras.ViaLRFArt14 :=
  if !fraseCompletaChars cs then .naoEspecificada
  else
    let clean := tokensLimposChars (tokenizarNormChars cs)
    if !contemRefLrfArt14Chars clean then .naoEspecificada
    else
      let rec scan (toks : List (List Char)) (neg temII : Bool) : Bool × Bool :=
        if neg then (true, temII)
        else match toks with
        | [] => (false, temII)
        | t :: rest =>
          let neg' :=
            t == ['a', 'l', 't', 'e', 'r', 'n', 'a', 't', 'i', 'v', 'a', 'm', 'e', 'n', 't', 'e'] ||
            t == ['c', 'a', 'l', 'a', 'm', 'i', 'd', 'a', 'd', 'e'] ||
            t == ['e', 'm', 'e', 'r', 'g', 'e', 'n', 'c', 'i', 'a'] ||
            match toks with
            | ['n', 'a', 'o'] :: ['s', 'e'] :: ['e', 'n', 'q', 'u', 'a', 'd', 'r', 'a'] :: _
            | ['n', 'a', 'o'] :: ['s', 'e'] :: ['a', 'p', 'l', 'i', 'c', 'a'] :: _
            | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'a'] :: ['a'] ::
              ['m', 'e', 'd', 'i', 'd', 'a'] :: ['d', 'e'] :: ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: _
            | ['d', 'i', 's', 'p', 'e', 'n', 's', 'a', 'd', 'a', 's'] :: ['a', 's'] ::
              ['m', 'e', 'd', 'i', 'd', 'a', 's'] :: ['d', 'e'] :: ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: _
            | ['o', 'u'] :: ['i', 'n', 'c', 'i', 's', 'o'] :: ['i'] :: _
            | ['o', 'u'] :: ['d', 'o'] :: ['i', 'n', 'c', 'i', 's', 'o'] :: ['i'] :: _ => true
            | _ => false
          let temII' := temII || match toks with
            | ['i', 'n', 'c', 'i', 's', 'o'] :: ['i', 'i'] :: _
            | ['a', 'r', 't'] :: ['1', '4'] :: ['i', 'i'] :: _
            | ['a', 'r', 't', 'i', 'g', 'o'] :: ['1', '4'] :: ['i', 'i'] :: _
            | ['m', 'e', 'd', 'i', 'd', 'a'] :: ['d', 'e'] :: ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: _
            | ['m', 'e', 'd', 'i', 'd', 'a', 's'] :: ['d', 'e'] :: ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o'] :: _ => true
            | _ => false
          scan rest neg' temII'
      let (neg, temII) := scan clean false false
      if neg then .naoEspecificada
      else
        let temI := contemViaIChars clean
        if temI && temII then .incisosIeII
        else if temI then .incisoI
        else if temII then .incisoII
        else .naoEspecificada

/-- Decodifica a via do art. 14 da LRF (inciso I, inciso II, ambos ou não especificada)
    em cláusula afirmativa referente ao art. 14 da LC 101/2000. -/
def decodificarViaArt14 (s : String) : BrLaw.Regras.ViaLRFArt14 :=
  decodificarViaArt14Chars (BrLaw.Texto.stringToChars s)

private def ehPalavraCompensacao1 : List Char → Bool
  | ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 'c', 'a', 'o']
  | ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 't', 'o', 'r', 'i', 'a']
  | ['c', 'o', 'm', 'p', 'e', 'n', 's', 'a', 't', 'o', 'r', 'i', 'a', 's']
  | ['m', 'a', 'j', 'o', 'r', 'a', 'c', 'a', 'o'] => true
  | _ => false

private def decodificarDataInicioBeneficioChars (cs : List Char) : Option Dia :=
  if !fraseCompletaChars cs then none
  else
    let rawToks := tokenizarNormChars cs
    let clean := tokensLimposChars rawToks
    let rec scan (toks : List (List Char)) (gatilho comp : Bool) : Bool :=
      if comp then false
      else match toks with
      | [] => gatilho
      | t :: rest =>
        let gat' := gatilho ||
          t == ['v', 'i', 'g', 'e', 'n', 'c', 'i', 'a'] ||
          t == ['v', 'i', 'g', 'o', 'r', 'a'] ||
          t == ['v', 'i', 'g', 'o', 'r', 'a', 'r', 'a'] ||
          t == ['e', 'f', 'i', 'c', 'a', 'c', 'i', 'a'] ||
          match toks with
          | ['e', 'n', 't', 'r', 'a'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] :: _
          | ['e', 'n', 't', 'r', 'a', 'r', 'a'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] :: _
          | ['p', 'r', 'o', 'd', 'u', 'z'] :: ['e', 'f', 'e', 'i', 't', 'o', 's'] :: _
          | ['p', 'r', 'o', 'd', 'u', 'z', 'i', 'r', 'a'] :: ['e', 'f', 'e', 'i', 't', 'o', 's'] :: _
          | ['p', 'r', 'o', 'd', 'u', 'z', 'i', 'n', 'd', 'o'] :: ['e', 'f', 'e', 'i', 't', 'o', 's'] :: _
          | ['e', 'f', 'e', 'i', 't', 'o', 's'] :: ['a'] :: ['p', 'a', 'r', 't', 'i', 'r'] :: _
          | ['e', 'f', 'e', 'i', 't', 'o', 's'] :: ['f', 'i', 'n', 'a', 'n', 'c', 'e', 'i', 'r', 'o', 's'] :: _
          | ['i', 'n', 'i', 'c', 'i', 'o'] :: ['d', 'a'] :: ['v', 'i', 'g', 'e', 'n', 'c', 'i', 'a'] :: _ => true
          | _ => false
        let comp' := ehPalavraCompensacao1 t || match toks with
          | ['e', 'l', 'e', 'v', 'a', 'c', 'a', 'o'] :: ['d', 'e'] :: ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a'] :: _
          | ['e', 'l', 'e', 'v', 'a', 'c', 'a', 'o'] :: ['d', 'a'] :: ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a'] :: _
          | ['a', 'm', 'p', 'l', 'i', 'a', 'c', 'a', 'o'] :: ['d', 'a'] :: ['b', 'a', 's', 'e'] :: _
          | ['c', 'r', 'i', 'a', 'c', 'a', 'o'] :: ['d', 'e'] :: ['t', 'r', 'i', 'b', 'u', 't', 'o'] :: _ => true
          | _ => false
        scan rest gat' comp'
    if !scan clean false false then none
    else extrairDataUnicaChars rawToks true

/-- Decodifica a data fixa explícita de início de vigência/eficácia do benefício,
    rejeitando cláusulas de compensação e prazos precedidos por `até`. -/
def decodificarDataInicioBeneficio (s : String) : Option Dia :=
  decodificarDataInicioBeneficioChars (BrLaw.Texto.stringToChars s)

private def ehClausulaVigenciaPublicacaoChars (cs : List Char) : Bool :=
  if !fraseCompletaChars cs then false
  else
    let rawToks := tokenizarNormChars cs
    let clean := tokensLimposChars rawToks
    let rec temPub : List (List Char) → Bool
      | [] => false
      | toks =>
        let hit := match toks with
          | ['e', 'n', 't', 'r', 'a'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] ::
            ['n', 'a'] :: ['d', 'a', 't', 'a'] :: ['d', 'e'] :: ['s', 'u', 'a'] ::
            ['p', 'u', 'b', 'l', 'i', 'c', 'a', 'c', 'a', 'o'] :: _
          | ['e', 'n', 't', 'r', 'a', 'r', 'a'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] ::
            ['n', 'a'] :: ['d', 'a', 't', 'a'] :: ['d', 'e'] :: ['s', 'u', 'a'] ::
            ['p', 'u', 'b', 'l', 'i', 'c', 'a', 'c', 'a', 'o'] :: _
          | ['e', 'n', 't', 'r', 'a'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] ::
            ['a'] :: ['p', 'a', 'r', 't', 'i', 'r'] :: ['d', 'a'] :: ['d', 'a', 't', 'a'] ::
            ['d', 'e'] :: ['s', 'u', 'a'] ::
            ['p', 'u', 'b', 'l', 'i', 'c', 'a', 'c', 'a', 'o'] :: _ => true
          | _ => false
        if hit then true
        else match toks with
          | _ :: rest => temPub rest
          | [] => false
    temPub clean && (extrairDataUnicaChars rawToks false).isNone

/-- Reconhece cláusula de vigência imediata na data de publicação, sem data fixa postergada. -/
def ehClausulaVigenciaPublicacao (s : String) : Bool :=
  ehClausulaVigenciaPublicacaoChars (BrLaw.Texto.stringToChars s)

private def ehPalavraImplComp1 : List Char → Bool
  | ['i', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'd', 'a']
  | ['i', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'd', 'a', 's']
  | ['i', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'c', 'a', 'o']
  | ['v', 'i', 'g', 'e', 'n', 'c', 'i', 'a']
  | ['v', 'i', 'g', 'o', 'r', 'a', 'r', 'a'] | ['v', 'i', 'g', 'o', 'r', 'a', 'r', 'a', 'o']
  | ['e', 'f', 'i', 'c', 'a', 'c', 'i', 'a'] => true
  | _ => false

private def decodificarDataCompensacaoChars (cs : List Char) : Option Dia :=
  if !fraseCompletaChars cs then none
  else
    let rawToks := tokenizarNormChars cs
    let clean := tokensLimposChars rawToks
    let rec scan (toks : List (List Char)) (temComp temImpl : Bool) : Bool :=
      if temComp && temImpl then true
      else match toks with
      | [] => false
      | t :: rest =>
        let comp' := temComp || ehPalavraCompensacao1 t || match toks with
          | ['e', 'l', 'e', 'v', 'a', 'c', 'a', 'o'] :: ['d', 'e'] :: ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a'] :: _
          | ['e', 'l', 'e', 'v', 'a', 'c', 'a', 'o'] :: ['d', 'a'] :: ['a', 'l', 'i', 'q', 'u', 'o', 't', 'a'] :: _
          | ['a', 'm', 'p', 'l', 'i', 'a', 'c', 'a', 'o'] :: ['d', 'a'] :: ['b', 'a', 's', 'e'] :: _
          | ['c', 'r', 'i', 'a', 'c', 'a', 'o'] :: ['d', 'e'] :: ['t', 'r', 'i', 'b', 'u', 't', 'o'] :: _
          | ['a', 'u', 'm', 'e', 'n', 't', 'o'] :: ['d', 'e'] :: ['r', 'e', 'c', 'e', 'i', 't', 'a'] :: _ => true
          | _ => false
        let impl' := temImpl || ehPalavraImplComp1 t || match toks with
          | ['e', 'n', 't', 'r', 'a'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] :: _
          | ['e', 'n', 't', 'r', 'a', 'r', 'a'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] :: _
          | ['e', 'n', 't', 'r', 'a', 'r', 'a', 'o'] :: ['e', 'm'] :: ['v', 'i', 'g', 'o', 'r'] :: _
          | ['p', 'r', 'o', 'd', 'u', 'z', 'i', 'r', 'a'] :: ['e', 'f', 'e', 'i', 't', 'o', 's'] :: _
          | ['p', 'r', 'o', 'd', 'u', 'z', 'i', 'r', 'a', 'o'] :: ['e', 'f', 'e', 'i', 't', 'o', 's'] :: _
          | ['a'] :: ['p', 'a', 'r', 't', 'i', 'r'] :: ['d', 'e'] :: _
          | ['a'] :: ['c', 'o', 'n', 't', 'a', 'r'] :: ['d', 'e'] :: _ => true
          | _ => false
        scan rest comp' impl'
    if !scan clean false false then none
    else extrairDataUnicaChars rawToks true

/-- Decodifica a data fixa explícita de implementação/eficácia da medida de compensação,
    rejeitando prazos-limite (`até <data>`). -/
def decodificarDataCompensacao (s : String) : Option Dia :=
  decodificarDataCompensacaoChars (BrLaw.Texto.stringToChars s)

/-- Verificador booleano para `beneficio_fiscal_lrf_art14`. -/
def checkBeneficioFiscalLrfArt14
    (evSancao evData evBeneficio evContradicao : FonteTrecho)
    (evDataInicio evDataPub evCompensacao : Option FonteTrecho)
    (dataSancao : Dia) (artigo : Nat)
    (via : BrLaw.Regras.ViaLRFArt14)
    (contradicao : BrLaw.Regras.ContradicaoLRFArt14) : Bool :=
  let metaOk :=
    evSancao.papel == "formula_sancao" &&
    evData.papel == "data_norma" &&
    evBeneficio.papel == "beneficio_tributario" &&
    evContradicao.papel == "contradicao_art14" &&
    evData.tipoFonte == .catalogoSapl &&
    evData.ponteiroJson == "/data" &&
    recorteCatalogoLrf evData &&
    mesmoTexto evSancao evBeneficio &&
    mesmoTexto evSancao evContradicao &&
    mesmaFonteTextoCatalogo evSancao evData &&
    recorteTextoLrf evSancao &&
    evSancao.fim ≤ evBeneficio.inicio &&
    evSancao.fim ≤ evContradicao.inicio &&
    ehFormulaSancao evSancao.trechoExato &&
    decodificarDataSancao evData.trechoExato == some dataSancao &&
    BrLaw.Regras.violaLrfArt14
      ⟨dataSancao, .beneficioTributarioComRenuncia, .nenhuma, via, contradicao⟩
  if !metaOk then false
  else
    let csBen := BrLaw.Texto.stringToChars evBeneficio.trechoExato
    if !recorteTextoLrfComChars evBeneficio csBen then false
    else
      let rawBen := tokenizarNormChars csBen
      if decodificarBeneficioTributarioArt14Chars csBen rawBen (tokensLimposChars rawBen) != some artigo then false
      else
        let csContra := BrLaw.Texto.stringToChars evContradicao.trechoExato
        if !recorteTextoLrfComChars evContradicao csContra then false
        else
          match contradicao with
          | .cronogramaExerciciosIncorreto dataInicio ano1 ano2 ano3 =>
            via == .naoEspecificada &&
            evCompensacao.isNone &&
            decodificarCronogramaArt14Chars csContra == some (ano1, ano2, ano3) &&
            match evDataInicio, evDataPub with
            | some evIni, none =>
              evIni.papel == "data_inicio_beneficio" &&
              mesmoTexto evSancao evIni &&
              evSancao.fim ≤ evIni.inicio &&
              let csIni := BrLaw.Texto.stringToChars evIni.trechoExato
              recorteTextoLrfComChars evIni csIni &&
              decodificarDataInicioBeneficioChars csIni == some dataInicio
            | some evIni, some evPub =>
              evIni.papel == "data_inicio_beneficio" &&
              mesmoTexto evSancao evIni &&
              evSancao.fim ≤ evIni.inicio &&
              let csIni := BrLaw.Texto.stringToChars evIni.trechoExato
              recorteTextoLrfComChars evIni csIni &&
              ehClausulaVigenciaPublicacaoChars csIni &&
              evPub.papel == "data_publicacao" &&
              mesmoCatalogo evData evPub &&
              evPub.ponteiroJson == "/data_publicacao" &&
              recorteCatalogoLrf evPub &&
              BrLaw.Texto.decodificarCampoDataCatalogo "data_publicacao" evPub.trechoExato == some dataInicio
            | _, _ => false
          | .dispensaExpressaArt14 =>
            via == .naoEspecificada &&
            evDataInicio.isNone &&
            evDataPub.isNone &&
            evCompensacao.isNone &&
            decodificarDispensaArt14Chars csContra
          | .vigenciaAnteriorCompensacaoIncisoII dataInicio dataCompensacao =>
            evDataPub.isNone &&
            decodificarViaArt14Chars csContra == via &&
            match evDataInicio, evCompensacao with
            | some evIni, some evComp =>
              evIni.papel == "data_inicio_beneficio" &&
              evComp.papel == "data_compensacao" &&
              mesmoTexto evSancao evIni &&
              mesmoTexto evSancao evComp &&
              evSancao.fim ≤ evIni.inicio &&
              evSancao.fim ≤ evComp.inicio &&
              let csIni := BrLaw.Texto.stringToChars evIni.trechoExato
              let csComp := BrLaw.Texto.stringToChars evComp.trechoExato
              recorteTextoLrfComChars evIni csIni &&
              recorteTextoLrfComChars evComp csComp &&
              decodificarDataInicioBeneficioChars csIni == some dataInicio &&
              decodificarDataCompensacaoChars csComp == some dataCompensacao
            | _, _ => false

def BeneficioFiscalLrfArt14Confere
    (evSancao evData evBeneficio evContradicao : FonteTrecho)
    (evDataInicio evDataPub evCompensacao : Option FonteTrecho)
    (dataSancao : Dia) (artigo : Nat)
    (via : BrLaw.Regras.ViaLRFArt14)
    (contradicao : BrLaw.Regras.ContradicaoLRFArt14) : Prop :=
  checkBeneficioFiscalLrfArt14 evSancao evData evBeneficio evContradicao
    evDataInicio evDataPub evCompensacao dataSancao artigo via contradicao = true

instance
    (evSancao evData evBeneficio evContradicao : FonteTrecho)
    (evDataInicio evDataPub evCompensacao : Option FonteTrecho)
    (dataSancao : Dia) (artigo : Nat)
    (via : BrLaw.Regras.ViaLRFArt14)
    (contradicao : BrLaw.Regras.ContradicaoLRFArt14) :
    Decidable (BeneficioFiscalLrfArt14Confere evSancao evData evBeneficio evContradicao
      evDataInicio evDataPub evCompensacao dataSancao artigo via contradicao) :=
  inferInstanceAs (Decidable (_ = true))

private def ehPalavraPj1 : List Char → Bool
  | ['e', 'm', 'p', 'r', 'e', 's', 'a'] | ['e', 'm', 'p', 'r', 'e', 's', 'a', 's']
  | ['m', 'i', 'c', 'r', 'o', 'e', 'm', 'p', 'r', 'e', 's', 'a']
  | ['m', 'i', 'c', 'r', 'o', 'e', 'm', 'p', 'r', 'e', 's', 'a', 's']
  | ['c', 'n', 'p', 'j'] => true
  | _ => false

private def ehPalavraPf1 : List Char → Bool
  | ['a', 'p', 'o', 's', 'e', 'n', 't', 'a', 'd', 'o'] | ['a', 'p', 'o', 's', 'e', 'n', 't', 'a', 'd', 'o', 's']
  | ['i', 'd', 'o', 's', 'o'] | ['i', 'd', 'o', 's', 'o', 's']
  | ['c', 'i', 'd', 'a', 'd', 'a', 'o'] | ['c', 'i', 'd', 'a', 'd', 'a', 'o', 's'] => true
  | _ => false

private def ehIntrodutorBeneficiarioPj1 : List Char → Bool
  | ['a'] | ['a', 's'] | ['a', 'o'] | ['a', 'o', 's'] | ['p', 'a', 'r', 'a']
  | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'a', 'r', 'i', 'o']
  | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'a', 'r', 'i', 'o', 's']
  | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'a', 'r', 'i', 'a']
  | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'a', 'r', 'i', 'a', 's']
  | ['f', 'a', 'v', 'o', 'r']
  | ['d', 'e', 's', 't', 'i', 'n', 'a', 'd', 'o'] | ['d', 'e', 's', 't', 'i', 'n', 'a', 'd', 'a']
  | ['d', 'e', 's', 't', 'i', 'n', 'a', 'd', 'o', 's'] | ['d', 'e', 's', 't', 'i', 'n', 'a', 'd', 'a', 's']
  | ['a', 'p', 'l', 'i', 'c', 'a', 'v', 'e', 'l'] | ['a', 'p', 'l', 'i', 'c', 'a', 'v', 'e', 'i', 's']
  | ['a', 'p', 'l', 'i', 'c', 'a', '-', 's', 'e'] | ['a', 'p', 'l', 'i', 'c', 'a', 'm', '-', 's', 'e']
  | ['s', 'u', 'j', 'e', 'i', 't', 'o'] | ['s', 'u', 'j', 'e', 'i', 't', 'o', 's'] => true
  | _ => false

private def ehArtigoBeneficiarioPj1 : List Char → Bool
  | ['o'] | ['a'] | ['o', 's'] | ['a', 's']
  | ['d', 'e'] | ['d', 'a'] | ['d', 'o'] | ['d', 'a', 's'] | ['d', 'o', 's']
  | ['c', 'o', 'n', 't', 'r', 'i', 'b', 'u', 'i', 'n', 't', 'e']
  | ['c', 'o', 'n', 't', 'r', 'i', 'b', 'u', 'i', 'n', 't', 'e', 's'] => true
  | _ => false

private def decodificarBeneficiarioArt14AChars
    (cs : List Char) (clean : List (List Char)) : BrLaw.Regras.BeneficiarioLRFArt14A :=
  if !fraseCompletaChars cs then .naoEspecificado
  else
    let rec scan (toks : List (List Char)) (excl temPj temPf temConjunto : Bool) (recWin : Nat) :
        BrLaw.Regras.BeneficiarioLRFArt14A :=
      if excl then .pessoaFisica
      else match toks with
      | [] =>
        if temConjunto then .pessoaJuridica
        else if temPf then .pessoaFisica
        else if temPj then .pessoaJuridica
        else .naoEspecificado
      | t :: rest =>
        let excl' := match toks with
          | ['e', 'x', 'c', 'e', 't', 'o'] :: ['p', 'e', 's', 's', 'o', 'a'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a'] :: _
          | ['e', 'x', 'c', 'e', 't', 'o'] :: ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a', 's'] :: _
          | ['v', 'e', 'd', 'a', 'd', 'o'] :: ['a'] :: ['p', 'e', 's', 's', 'o', 'a'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a'] :: _
          | ['v', 'e', 'd', 'a', 'd', 'a'] :: ['a'] :: ['p', 'e', 's', 's', 'o', 'a'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a'] :: _
          | ['v', 'e', 'd', 'a', 'd', 'o'] :: ['a', 's'] :: ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a', 's'] :: _
          | ['v', 'e', 'd', 'a', 'd', 'a'] :: ['a', 's'] :: ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a', 's'] :: _
          | ['e', 'x', 'c', 'l', 'u', 's', 'i', 'v', 'a', 'm', 'e', 'n', 't', 'e'] :: ['p', 'e', 's', 's', 'o', 'a'] :: ['f', 'i', 's', 'i', 'c', 'a'] :: _
          | ['e', 'x', 'c', 'l', 'u', 's', 'i', 'v', 'a', 'm', 'e', 'n', 't', 'e'] :: ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['f', 'i', 's', 'i', 'c', 'a', 's'] :: _
          | ['s', 'o', 'm', 'e', 'n', 't', 'e'] :: ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['f', 'i', 's', 'i', 'c', 'a', 's'] :: _
          | ['a', 'p', 'e', 'n', 'a', 's'] :: ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['f', 'i', 's', 'i', 'c', 'a', 's'] :: _
          | ['e', 'm', 'p', 'r', 'e', 's', 'a'] :: ['p', 'u', 'b', 'l', 'i', 'c', 'a'] :: _
          | ['e', 'm', 'p', 'r', 'e', 's', 'a', 's'] :: ['p', 'u', 'b', 'l', 'i', 'c', 'a', 's'] :: _ => true
          | _ => false
        let ehPjAqui := ehPalavraPj1 t || match toks with
          | ['p', 'e', 's', 's', 'o', 'a'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a'] :: _
          | ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a', 's'] :: _
          | ['s', 'o', 'c', 'i', 'e', 'd', 'a', 'd', 'e'] :: ['e', 'm', 'p', 'r', 'e', 's', 'a', 'r', 'i', 'a'] :: _
          | ['s', 'o', 'c', 'i', 'e', 'd', 'a', 'd', 'e', 's'] :: ['e', 'm', 'p', 'r', 'e', 's', 'a', 'r', 'i', 'a', 's'] :: _
          | ['s', 'o', 'c', 'i', 'e', 'd', 'a', 'd', 'e'] :: ['e', 'm', 'p', 'r', 'e', 's', 'a', 'r', 'i', 'a', 'l'] :: _
          | ['s', 'o', 'c', 'i', 'e', 'd', 'a', 'd', 'e', 's'] :: ['e', 'm', 'p', 'r', 'e', 's', 'a', 'r', 'i', 'a', 'i', 's'] :: _
          | ['e', 's', 't', 'a', 'b', 'e', 'l', 'e', 'c', 'i', 'm', 'e', 'n', 't', 'o'] :: ['e', 'm', 'p', 'r', 'e', 's', 'a', 'r', 'i', 'a', 'l'] :: _
          | ['e', 's', 't', 'a', 'b', 'e', 'l', 'e', 'c', 'i', 'm', 'e', 'n', 't', 'o', 's'] :: ['e', 'm', 'p', 'r', 'e', 's', 'a', 'r', 'i', 'a', 'i', 's'] :: _ => true
          | _ => false
        let ehConjAqui := recWin > 0 && match toks with
          | ['p', 'e', 's', 's', 'o', 'a'] :: ['f', 'i', 's', 'i', 'c', 'a'] :: ['e'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a'] :: _
          | ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['f', 'i', 's', 'i', 'c', 'a', 's'] :: ['e'] :: ['j', 'u', 'r', 'i', 'd', 'i', 'c', 'a', 's'] :: _ => true
          | _ => false
        let pj' := temPj || (recWin > 0 && ehPjAqui)
        let conj' := temConjunto || ehConjAqui
        let pf' := temPf || ehPalavraPf1 t || match toks with
          | ['p', 'e', 's', 's', 'o', 'a'] :: ['f', 'i', 's', 'i', 'c', 'a'] :: _
          | ['p', 'e', 's', 's', 'o', 'a', 's'] :: ['f', 'i', 's', 'i', 'c', 'a', 's'] :: _ => true
          | _ => false
        let recWin' :=
          if ehIntrodutorBeneficiarioPj1 t then 3
          else if recWin > 0 && ehArtigoBeneficiarioPj1 t then recWin - 1
          else 0
        scan rest excl' pj' pf' conj' recWin'
    scan clean false false false false 0

/-- Decodifica escopo subjetivo de beneficiário para fins do art. 14-A da LRF. -/
def decodificarBeneficiarioArt14A (s : String) : BrLaw.Regras.BeneficiarioLRFArt14A :=
  let cs := BrLaw.Texto.stringToChars s
  decodificarBeneficiarioArt14AChars cs (tokensLimposChars (tokenizarNormChars cs))

private def cardinalUnidadeChars : List Char → Option Nat
  | ['u', 'm'] | ['u', 'm', 'a'] => some 1
  | ['d', 'o', 'i', 's'] | ['d', 'u', 'a', 's'] => some 2
  | ['t', 'r', 'e', 's'] => some 3
  | ['q', 'u', 'a', 't', 'r', 'o'] => some 4
  | ['c', 'i', 'n', 'c', 'o'] => some 5
  | ['s', 'e', 'i', 's'] => some 6
  | ['s', 'e', 't', 'e'] => some 7
  | ['o', 'i', 't', 'o'] => some 8
  | ['n', 'o', 'v', 'e'] => some 9
  | ['d', 'e', 'z'] => some 10
  | ['o', 'n', 'z', 'e'] => some 11
  | ['d', 'o', 'z', 'e'] => some 12
  | ['t', 'r', 'e', 'z', 'e'] => some 13
  | ['q', 'u', 'a', 't', 'o', 'r', 'z', 'e'] | ['c', 'a', 't', 'o', 'r', 'z', 'e'] => some 14
  | ['q', 'u', 'i', 'n', 'z', 'e'] => some 15
  | ['d', 'e', 'z', 'e', 's', 's', 'e', 'i', 's'] => some 16
  | ['d', 'e', 'z', 'e', 's', 's', 'e', 't', 'e'] => some 17
  | ['d', 'e', 'z', 'o', 'i', 't', 'o'] => some 18
  | ['d', 'e', 'z', 'e', 'n', 'o', 'v', 'e'] => some 19
  | _ => none

private def cardinalDezenaChars : List Char → Option Nat
  | ['v', 'i', 'n', 't', 'e'] => some 20
  | ['t', 'r', 'i', 'n', 't', 'a'] => some 30
  | ['q', 'u', 'a', 'r', 'e', 'n', 't', 'a'] => some 40
  | ['c', 'i', 'n', 'q', 'u', 'e', 'n', 't', 'a'] => some 50
  | ['s', 'e', 's', 's', 'e', 'n', 't', 'a'] => some 60
  | ['s', 'e', 't', 'e', 'n', 't', 'a'] => some 70
  | ['o', 'i', 't', 'e', 'n', 't', 'a'] => some 80
  | ['n', 'o', 'v', 'e', 'n', 't', 'a'] => some 90
  | _ => none

private def cardinalCentenaChars : List Char → Option Nat
  | ['c', 'e', 'm'] | ['c', 'e', 'n', 't', 'o'] => some 100
  | ['d', 'u', 'z', 'e', 'n', 't', 'o', 's'] => some 200
  | _ => none

private def decodificarCardinalPequenoChars (toks : List (List Char)) : Option Nat :=
  match toks with
  | [w] =>
    match cardinalUnidadeChars w with
    | some v => some v
    | none =>
      match cardinalDezenaChars w with
      | some v => some v
      | none => cardinalCentenaChars w
  | [d, ['e'], u] =>
    match cardinalDezenaChars d, cardinalUnidadeChars u with
    | some dv, some uv => if uv ≤ 9 then some (dv + uv) else none
    | _, _ =>
      match cardinalCentenaChars d, cardinalUnidadeChars u with
      | some cv, some uv => if d == ['c', 'e', 'n', 't', 'o'] then some (cv + uv) else none
      | _, _ =>
        match cardinalCentenaChars d, cardinalDezenaChars u with
        | some cv, some dv => if d == ['c', 'e', 'n', 't', 'o'] then some (cv + dv) else none
        | _, _ => none
  | [c, ['e'], d, ['e'], u] =>
    match cardinalCentenaChars c, cardinalDezenaChars d, cardinalUnidadeChars u with
    | some cv, some dv, some uv =>
      if c == ['c', 'e', 'n', 't', 'o'] && uv ≤ 9 then some (cv + dv + uv) else none
    | _, _, _ => none
  | _ => none

/-- Consome um parentético opcional `(seis)` / `(setenta e dois)` após um numeral e valida
    concordância numérica quando reconhecido como cardinal. -/
private def consumirParenteticoNumeralChars
    (esperado : Nat) (rest : List (List Char)) : Option (List (List Char)) :=
  match rest with
  | tok :: tail =>
    if tok.head? == some '(' then
      let rec coletar (xs : List (List Char)) (acc : List (List Char)) :
          Option (List (List Char) × List (List Char)) :=
        match xs with
        | [] => none
        | w :: ws =>
          let cleanW := limparTokenChars w
          let acc' := if cleanW.isEmpty then acc else cleanW :: acc
          if w.reverse.head? == some ')' then
            some (acc'.reverse, ws)
          else
            coletar ws acc'
      match coletar (tok :: tail) [] with
      | none => none
      | some (palavras, after) =>
        match decodificarCardinalPequenoChars palavras with
        | some v => if v == esperado then some after else none
        | none => none
    else
      some rest
  | [] => some []

private def ehIntrodutorPrazoChars : List Char → Bool
  | ['d', 'e'] | ['p', 'o', 'r'] | ['d', 'u', 'r', 'a', 'n', 't', 'e']
  | ['e', 'm'] | ['a', 't', 'e'] | ['p', 'e', 'l', 'o']
  | ['p', 'r', 'a', 'z', 'o'] | ['v', 'i', 'g', 'e', 'n', 'c', 'i', 'a']
  | ['d', 'u', 'r', 'a', 'c', 'a', 'o'] => true
  | _ => false

private def ehPalavraParcelamento1 : List Char → Bool
  | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'm', 'e', 'n', 't', 'o']
  | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'd', 'o'] | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'd', 'a']
  | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'd', 'o', 's'] | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'd', 'a', 's']
  | ['p', 'a', 'r', 'c', 'e', 'l', 'a'] | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 's']
  | ['p', 'r', 'e', 's', 't', 'a', 'c', 'a', 'o'] | ['p', 'r', 'e', 's', 't', 'a', 'c', 'o', 'e', 's'] => true
  | _ => false

private def ehPalavraDiferimento1 : List Char → Bool
  | ['d', 'i', 'f', 'e', 'r', 'i', 'm', 'e', 'n', 't', 'o']
  | ['d', 'i', 'f', 'e', 'r', 'i', 'd', 'o'] | ['d', 'i', 'f', 'e', 'r', 'i', 'd', 'a']
  | ['d', 'i', 'f', 'e', 'r', 'i', 'd', 'o', 's'] | ['d', 'i', 'f', 'e', 'r', 'i', 'd', 'a', 's'] => true
  | _ => false

private def ehPalavraGatilhoVigencia1 : List Char → Bool
  | ['p', 'r', 'a', 'z', 'o'] | ['v', 'i', 'g', 'e', 'n', 'c', 'i', 'a']
  | ['v', 'i', 'g', 'o', 'r', 'a', 'r', 'a'] | ['v', 'i', 'g', 'o', 'r', 'a', 'r']
  | ['v', 'a', 'l', 'i', 'd', 'a', 'd', 'e'] | ['d', 'u', 'r', 'a', 'c', 'a', 'o']
  | ['i', 's', 'e', 'n', 'c', 'a', 'o']
  | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'o'] | ['b', 'e', 'n', 'e', 'f', 'i', 'c', 'i', 'o', 's']
  | ['i', 'n', 'c', 'e', 'n', 't', 'i', 'v', 'o'] | ['i', 'n', 'c', 'e', 'n', 't', 'i', 'v', 'o', 's']
  | ['r', 'e', 'd', 'u', 'c', 'a', 'o'] | ['r', 'e', 'm', 'i', 's', 's', 'a', 'o']
  | ['a', 'n', 'i', 's', 't', 'i', 'a']
  | ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'a'] | ['c', 'o', 'n', 'c', 'e', 'd', 'i', 'd', 'o'] => true
  | _ => false

private def ehUnidadeAnoChars : List Char → Bool
  | ['a', 'n', 'o'] | ['a', 'n', 'o', 's'] => true
  | _ => false

private def ehUnidadeMesChars : List Char → Bool
  | ['m', 'e', 's'] | ['m', 'e', 's', 'e', 's'] => true
  | _ => false

private def ehUnidadeParcelaChars : List Char → Bool
  | ['p', 'a', 'r', 'c', 'e', 'l', 'a'] | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 's']
  | ['p', 'r', 'e', 's', 't', 'a', 'c', 'a', 'o'] | ['p', 'r', 'e', 's', 't', 'a', 'c', 'o', 'e', 's'] => true
  | _ => false

private def ehNucleoDuracaoArt14A1 : List Char → Bool
  | ['p', 'r', 'a', 'z', 'o'] | ['p', 'e', 'r', 'i', 'o', 'd', 'o']
  | ['d', 'u', 'r', 'a', 'c', 'a', 'o'] | ['v', 'i', 'g', 'e', 'n', 'c', 'i', 'a']
  | ['v', 'a', 'l', 'i', 'd', 'a', 'd', 'e']
  | ['v', 'i', 'g', 'o', 'r', 'a', 'r', 'a'] | ['v', 'i', 'g', 'o', 'r', 'a', 'r', 'a', 'o']
  | ['v', 'i', 'g', 'o', 'r', 'a', 'r'] | ['v', 'i', 'g', 'o', 'r', 'a']
  | ['d', 'i', 'f', 'e', 'r', 'i', 'm', 'e', 'n', 't', 'o']
  | ['d', 'i', 'f', 'e', 'r', 'i', 'd', 'o'] | ['d', 'i', 'f', 'e', 'r', 'i', 'd', 'a']
  | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'm', 'e', 'n', 't', 'o']
  | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'd', 'o'] | ['p', 'a', 'r', 'c', 'e', 'l', 'a', 'd', 'a'] => true
  | _ => false

private def ehConectorDuracaoArt14A1 : List Char → Bool
  | ['d', 'e'] | ['p', 'o', 'r'] | ['e', 'm'] | ['a', 't', 'e']
  | ['m', 'a', 'x', 'i', 'm', 'o'] | ['m', 'i', 'n', 'i', 'm', 'o']
  | ['p', 'e', 'l', 'o'] | ['p', 'e', 'l', 'a']
  | ['d', 'o'] | ['d', 'a'] | ['o'] | ['a'] => true
  | _ => false

private def ehExclusaoHistoricoDuracao1 : List Char → Bool
  | ['c', 'a', 'l', 'a', 'm', 'i', 'd', 'a', 'd', 'e']
  | ['e', 'm', 'e', 'r', 'g', 'e', 'n', 'c', 'i', 'a']
  | ['t', 'r', 'a', 'b', 'a', 'l', 'h', 'a', 'd', 'o']
  | ['t', 'r', 'a', 'b', 'a', 'l', 'h', 'o', 'u']
  | ['t', 'r', 'a', 'b', 'a', 'l', 'h', 'e']
  | ['e', 'm', 'p', 'r', 'e', 'g', 'a', 'd', 'o']
  | ['r', 'e', 's', 'i', 'd', 'i', 'd', 'o']
  | ['r', 'e', 's', 'i', 'd', 'e'] => true
  | _ => false

private def ehMarcadorRelativaDuracao1 : List Char → Bool
  | ['q', 'u', 'e'] | ['q', 'u', 'e', 'm']
  | ['c', 'u', 'j', 'o'] | ['c', 'u', 'j', 'a'] | ['c', 'u', 'j', 'o', 's'] | ['c', 'u', 'j', 'a', 's']
  | ['d', 'e', 's', 'd', 'e'] | ['h', 'a']
  | ['c', 'o', 'm', 'p', 'r', 'o', 'v', 'e', 'm'] | ['c', 'o', 'm', 'p', 'r', 'o', 'v', 'a', 'r']
  | ['p', 'o', 's', 's', 'u', 'a', 'm'] | ['p', 'o', 's', 's', 'u', 'i', 'r']
  | ['t', 'e', 'n', 'h', 'a', 'm'] | ['t', 'e', 'n', 'h', 'a']
  | ['e', 's', 't', 'a', 'b', 'e', 'l', 'e', 'c', 'i', 'd', 'a']
  | ['e', 's', 't', 'a', 'b', 'e', 'l', 'e', 'c', 'i', 'd', 'a', 's']
  | ['c', 'o', 'n', 's', 't', 'i', 't', 'u', 'i', 'd', 'a']
  | ['c', 'o', 'n', 's', 't', 'i', 't', 'u', 'i', 'd', 'a', 's']
  | ['i', 'n', 's', 'c', 'r', 'i', 't', 'a']
  | ['i', 'n', 's', 'c', 'r', 'i', 't', 'a', 's'] => true
  | _ => false

private def decodificarPrazoBeneficioArt14AChars
    (cs : List Char) (rawToks clean : List (List Char)) :
    Option (BrLaw.Regras.TipoPrazoLRFArt14A × Nat) :=
  if !fraseCompletaChars cs then none
  else
    let rec scanFlags
        (toks : List (List Char))
        (ressalva temInv temLp temParc temDif temVig : Bool) :
        Option (Bool × Bool × Bool) :=
      if ressalva then none
      else match toks with
      | [] =>
        if temInv && temLp then none
        else some (temParc, temDif, temVig)
      | t :: rest =>
        let res' :=
          ehExclusaoHistoricoDuracao1 t ||
          match toks with
          | ['i', 'n', 'v', 'e', 's', 't', 'i', 'm', 'e', 'n', 't', 'o'] :: ['d', 'e'] ::
            ['l', 'o', 'n', 'g', 'o'] :: ['p', 'r', 'a', 'z', 'o'] :: _
          | ['i', 'n', 'v', 'e', 's', 't', 'i', 'm', 'e', 'n', 't', 'o', 's'] :: ['d', 'e'] ::
            ['l', 'o', 'n', 'g', 'o'] :: ['p', 'r', 'a', 'z', 'o'] :: _
          | ['n', 'a', 'o'] :: ['p', 'o', 'd', 'e', 'r', 'a'] :: ['s', 'e', 'r'] ::
            ['s', 'u', 'p', 'e', 'r', 'i', 'o', 'r'] :: _
          | ['n', 'a', 'o'] :: ['e', 'x', 'c', 'e', 'd', 'e', 'r', 'a'] :: _
          | ['l', 'i', 'm', 'i', 't', 'e'] :: ['m', 'a', 'x', 'i', 'm', 'o'] :: ['d', 'e'] :: ['5'] :: _
          | ['a', 't', 'e'] :: ['o'] :: ['l', 'i', 'm', 'i', 't', 'e'] :: ['d', 'e'] :: ['5'] :: _
          | ['a', 'n', 'o', 's'] :: ['d', 'e'] :: ['a', 't', 'i', 'v', 'i', 'd', 'a', 'd', 'e'] :: _
          | ['a', 'n', 'o', 's'] :: ['d', 'e'] :: ['e', 'x', 'i', 's', 't', 'e', 'n', 'c', 'i', 'a'] :: _
          | ['a', 'n', 'o', 's'] :: ['d', 'e'] :: ['f', 'u', 'n', 'c', 'i', 'o', 'n', 'a', 'm', 'e', 'n', 't', 'o'] :: _
          | ['a', 'n', 'o', 's'] :: ['d', 'e'] :: ['c', 'o', 'n', 's', 't', 'i', 't', 'u', 'i', 'c', 'a', 'o'] :: _
          | ['a', 'n', 'o', 's'] :: ['d', 'e'] :: ['r', 'e', 's', 'i', 'd', 'e', 'n', 'c', 'i', 'a'] :: _
          | ['a', 'n', 'o', 's'] :: ['d', 'e'] :: ['i', 'd', 'a', 'd', 'e'] :: _
          | ['m', 'e', 's', 'e', 's'] :: ['d', 'e'] :: ['a', 't', 'i', 'v', 'i', 'd', 'a', 'd', 'e'] :: _
          | ['m', 'e', 's', 'e', 's'] :: ['d', 'e'] :: ['f', 'u', 'n', 'c', 'i', 'o', 'n', 'a', 'm', 'e', 'n', 't', 'o'] :: _ => true
          | _ => false
        let inv' := temInv ||
          t == ['i', 'n', 'v', 'e', 's', 't', 'i', 'm', 'e', 'n', 't', 'o'] ||
          t == ['i', 'n', 'v', 'e', 's', 't', 'i', 'm', 'e', 'n', 't', 'o', 's']
        let lp' := temLp || match toks with
          | ['l', 'o', 'n', 'g', 'o'] :: ['p', 'r', 'a', 'z', 'o'] :: _ => true
          | _ => false
        let parc' := temParc || ehPalavraParcelamento1 t
        let dif' := temDif || ehPalavraDiferimento1 t
        let vig' := temVig || ehPalavraGatilhoVigencia1 t
        scanFlags rest res' inv' lp' parc' dif' vig'
    match scanFlags clean false false false false false false with
    | none => none
    | some (temParcBase, temDif, temVig) =>
      let rec extrairDuracoes : Nat → List (List Char) → List Char → Nat → Bool →
          List (Bool × Nat) → List (Bool × Nat)
        | _, [], _, _, _, acc => acc.reverse
        | 0, _, _, _, _, acc => acc.reverse
        | fuel + 1, t :: tail, prevClean, durWin, emRel, acc =>
          let curClean := limparTokenChars t
          let nextDurWin :=
            if ehNucleoDuracaoArt14A1 curClean then 4
            else if durWin > 0 && ehConectorDuracaoArt14A1 curClean then durWin - 1
            else 0
          let nextEmRel :=
            if ehNucleoDuracaoArt14A1 curClean then false
            else emRel || ehMarcadorRelativaDuracao1 curClean
          match decodificarNatDigitosChars curClean 1 3 with
          | some n =>
            if n == 0 || !ehIntrodutorPrazoChars prevClean then
              extrairDuracoes fuel tail curClean nextDurWin nextEmRel acc
            else
              match consumirParenteticoNumeralChars n tail with
              | none => extrairDuracoes fuel tail curClean nextDurWin nextEmRel acc
              | some (uTok :: afterU) =>
                let u := limparTokenChars uTok
                if ehUnidadeParcelaChars u then
                  extrairDuracoes fuel afterU u 0 nextEmRel ((true, n) :: acc)
                else if emRel && durWin == 0 then
                  extrairDuracoes fuel tail curClean nextDurWin nextEmRel acc
                else if ehUnidadeAnoChars u then
                  let (mesesExtra, afterAll) :=
                    match afterU with
                    | eTok :: mNumTok :: afterMNum =>
                      if limparTokenChars eTok == ['e'] then
                        match decodificarNatDigitosChars (limparTokenChars mNumTok) 1 2 with
                        | some m =>
                          match consumirParenteticoNumeralChars m afterMNum with
                          | some (mUnitTok :: afterMUnit) =>
                            let mu := limparTokenChars mUnitTok
                            if m > 0 && m < 12 && ehUnidadeMesChars mu then
                              (m, afterMUnit)
                            else (0, afterU)
                          | _ => (0, afterU)
                        | none => (0, afterU)
                      else (0, afterU)
                    | _ => (0, afterU)
                  extrairDuracoes fuel afterAll u 0 nextEmRel ((false, n * 12 + mesesExtra) :: acc)
                else if ehUnidadeMesChars u then
                  extrairDuracoes fuel afterU u 0 nextEmRel ((false, n) :: acc)
                else
                  extrairDuracoes fuel tail curClean nextDurWin nextEmRel acc
              | some [] => extrairDuracoes fuel tail curClean nextDurWin nextEmRel acc
          | none => extrairDuracoes fuel tail curClean nextDurWin nextEmRel acc
      match extrairDuracoes rawToks.length rawToks [] 0 false [] with
      | [(ehParcelaUnit, meses)] =>
        if ehParcelaUnit || temParcBase then
          some (.parcelamentoPagamento, meses)
        else if temDif then
          some (.diferimentoTributario, meses)
        else if temVig then
          some (.vigenciaBeneficio, meses)
        else
          none
      | _ => none

/-- Decodifica expressão de duração em meses para fins do art. 14-A da LRF, distinguindo
    vigência do benefício, diferimento tributário e prazo de parcelamento. -/
def decodificarPrazoBeneficioArt14A (s : String) :
    Option (BrLaw.Regras.TipoPrazoLRFArt14A × Nat) :=
  let cs := BrLaw.Texto.stringToChars s
  let raw := tokenizarNormChars cs
  decodificarPrazoBeneficioArt14AChars cs raw (tokensLimposChars raw)

private def mesmoRecorteLrf (a b : FonteTrecho) : Bool :=
  a.inicio == b.inicio &&
  a.fim == b.fim &&
  a.linhaInicio == b.linhaInicio &&
  a.linhaFim == b.linhaFim &&
  a.trechoExato == b.trechoExato

/-- Verifica vínculo explícito de uma cláusula posterior ao mesmo artigo de concessão:
    ou é o mesmo recorte do caput, ou parágrafo imediatamente adjacente ao caput
    (sem bytes intermediários onde outro artigo pudesse começar), ou cita explicitamente
    o número do mesmo artigo (`art. N` / `artigo N`). -/
private def vinculaAoArtigoChars
    (artigo : Nat) (evBeneficio ev : FonteTrecho)
    (csEv : List Char) (rawEv cleanEv : List (List Char)) : Bool :=
  let rec refArtNum : List (List Char) → Bool
    | ['a', 'r', 't', '.'] :: num :: rest =>
      if artigoCabecalhoChars (limparTokenChars num) == some artigo then true
      else refArtNum (num :: rest)
    | ['a', 'r', 't', 'i', 'g', 'o'] :: num :: rest =>
      if artigoCabecalhoChars (limparTokenChars num) == some artigo then true
      else refArtNum (num :: rest)
    | _ :: rest => refArtNum rest
    | [] => false
  let rec temRefCaput : List (List Char) → Bool
    | [] => false
    | toks =>
      let hit := match toks with
        | ['e', 's', 't', 'e'] :: ['a', 'r', 't', 'i', 'g', 'o'] :: _
        | ['d', 'e', 's', 't', 'e'] :: ['a', 'r', 't', 'i', 'g', 'o'] :: _
        | ['n', 'e', 's', 't', 'e'] :: ['a', 'r', 't', 'i', 'g', 'o'] :: _
        | ['n', 'o'] :: ['c', 'a', 'p', 'u', 't'] :: _
        | ['d', 'o'] :: ['c', 'a', 'p', 'u', 't'] :: _ => true
        | _ => false
      if hit then true
      else match toks with
        | _ :: rest => temRefCaput rest
        | [] => false
  let ehParagrafoInicio := match cleanEv with
    | ['p', 'a', 'r', 'a', 'g', 'r', 'a', 'f', 'o'] :: ['u', 'n', 'i', 'c', 'o'] :: _ => true
    | ('§' :: _) :: _ => true
    | _ => false
  let adjacenteParagrafo :=
    evBeneficio.fim == ev.inicio &&
    csEv.head?.any ehEspaco &&
    ehParagrafoInicio &&
    temRefCaput cleanEv
  (evBeneficio.fim ≤ ev.inicio && refArtNum rawEv) || adjacenteParagrafo

/-- Verificador booleano para `beneficio_pj_longo_prazo_lrf_art14a`. -/
def checkBeneficioPjLongoPrazoLrfArt14A
    (evSancao evData evBeneficio evBeneficiario evPrazo : FonteTrecho)
    (dataSancao : Dia) (artigo : Nat)
    (tipoPrazo : BrLaw.Regras.TipoPrazoLRFArt14A)
    (prazoMeses : Nat) : Bool :=
  let metaOk :=
    evSancao.papel == "formula_sancao" &&
    evData.papel == "data_norma" &&
    evBeneficio.papel == "beneficio_tributario" &&
    evBeneficiario.papel == "beneficiario_pj" &&
    evPrazo.papel == "prazo_beneficio" &&
    evData.tipoFonte == .catalogoSapl &&
    evData.ponteiroJson == "/data" &&
    recorteCatalogoLrf evData &&
    mesmoTexto evSancao evBeneficio &&
    mesmoTexto evSancao evBeneficiario &&
    mesmoTexto evSancao evPrazo &&
    mesmaFonteTextoCatalogo evSancao evData &&
    recorteTextoLrf evSancao &&
    evSancao.fim ≤ evBeneficio.inicio &&
    evSancao.fim ≤ evBeneficiario.inicio &&
    evSancao.fim ≤ evPrazo.inicio &&
    ehFormulaSancao evSancao.trechoExato &&
    decodificarDataSancao evData.trechoExato == some dataSancao &&
    BrLaw.Regras.violaLrfArt14A
      ⟨dataSancao, .beneficioTributarioComRenuncia, .nenhuma,
        .pessoaJuridica, tipoPrazo, prazoMeses, .nenhuma⟩
  if !metaOk then false
  else
    let csBen := BrLaw.Texto.stringToChars evBeneficio.trechoExato
    if !recorteTextoLrfComChars evBeneficio csBen then false
    else
      let rawBen := tokenizarNormChars csBen
      let cleanBen := tokensLimposChars rawBen
      if decodificarBeneficioTributarioArt14Chars csBen rawBen cleanBen != some artigo then false
      else
        let benefOk :=
          if mesmoRecorteLrf evBeneficio evBeneficiario then
            evBeneficiario.ponteiroJson == "" && evBeneficiario.trechoPartes.isEmpty &&
            decodificarBeneficiarioArt14AChars csBen cleanBen == .pessoaJuridica
          else
            let csB := BrLaw.Texto.stringToChars evBeneficiario.trechoExato
            let rawB := tokenizarNormChars csB
            let cleanB := tokensLimposChars rawB
            recorteTextoLrfComChars evBeneficiario csB &&
            vinculaAoArtigoChars artigo evBeneficio evBeneficiario csB rawB cleanB &&
            decodificarBeneficiarioArt14AChars csB cleanB == .pessoaJuridica
        if !benefOk then false
        else
          if mesmoRecorteLrf evBeneficio evPrazo then
            evPrazo.ponteiroJson == "" && evPrazo.trechoPartes.isEmpty &&
            decodificarPrazoBeneficioArt14AChars csBen rawBen cleanBen == some (tipoPrazo, prazoMeses)
          else
            let csP := BrLaw.Texto.stringToChars evPrazo.trechoExato
            let rawP := tokenizarNormChars csP
            let cleanP := tokensLimposChars rawP
            recorteTextoLrfComChars evPrazo csP &&
            vinculaAoArtigoChars artigo evBeneficio evPrazo csP rawP cleanP &&
            decodificarPrazoBeneficioArt14AChars csP rawP cleanP == some (tipoPrazo, prazoMeses)

def BeneficioPjLongoPrazoLrfArt14AConfere
    (evSancao evData evBeneficio evBeneficiario evPrazo : FonteTrecho)
    (dataSancao : Dia) (artigo : Nat)
    (tipoPrazo : BrLaw.Regras.TipoPrazoLRFArt14A)
    (prazoMeses : Nat) : Prop :=
  checkBeneficioPjLongoPrazoLrfArt14A evSancao evData evBeneficio evBeneficiario evPrazo
    dataSancao artigo tipoPrazo prazoMeses = true

instance
    (evSancao evData evBeneficio evBeneficiario evPrazo : FonteTrecho)
    (dataSancao : Dia) (artigo : Nat)
    (tipoPrazo : BrLaw.Regras.TipoPrazoLRFArt14A)
    (prazoMeses : Nat) :
    Decidable (BeneficioPjLongoPrazoLrfArt14AConfere evSancao evData evBeneficio
      evBeneficiario evPrazo dataSancao artigo tipoPrazo prazoMeses) :=
  inferInstanceAs (Decidable (_ = true))

/-! ### LRF art. 21 (planos de carreira, reajustes e cronogramas de parcelas) -/

/-- Testemunha textual verificada pelo kernel do aumento de despesa em plano de carreira. -/
inductive EvidenciaAumentoCarreiraLrf where
  /-- Preferencial: cláusula com impacto financeiro ou aumento de despesa expressamente declarado. -/
  | custoDeclarado (evCusto : FonteTrecho) (valorAumentoCentavos : Nat)
  /-- Comparação de vencimento do mesmo cargo/carreira, nível/referência e carga horária
      contra norma anterior eficaz (com fórmula de sanção/promulgação da norma anterior). -/
  | comparacaoPredecessor
      (evRemunNova evRemunAnterior evFormulaAnterior evDataAnterior : FonteTrecho)
      (dataAnterior : Dia)
      (identidade : BrLaw.Regras.IdentidadeRemuneratoriaLRF)
      (valorAnteriorCentavos valorNovoCentavos : Nat)
deriving Repr, DecidableEq

private def limparTokenCarreiraLrf (t : String) : String :=
  let cs := BrLaw.Texto.stringToChars (normalizarAscii t)
  let ehSep (c : Char) : Bool :=
    c == ',' || c == ';' || c == ':' || c == '.' || c == '(' || c == ')' ||
    c == '"' || c == '|' || c == '-' || c == '–' || c == '—'
  let cs1 := cs.dropWhile ehSep
  String.ofList (cs1.reverse.dropWhile ehSep).reverse

private def tokensCarreiraLrf (s : String) : List String :=
  ((dividirTokens s).map limparTokenCarreiraLrf).filter (fun t => !t.isEmpty)

private def removerPontFinalValorLrf (s : String) : String :=
  let cs := BrLaw.Texto.stringToChars s
  match cs.reverse with
  | '.' :: rest | ';' :: rest | ',' :: rest => String.ofList rest.reverse
  | _ => s

private def contemNegacaoCustoCarreiraLrf (toks : List String) : Bool :=
  toks.any (fun t =>
    t == "reducao" || t == "reduz" || t == "reduzida" || t == "reduzido" ||
    t == "reduzidas" || t == "reduzidos" || t == "diminuicao" || t == "diminui" ||
    t == "economia" || t == "economiza" || t == "contencao") ||
  contemSubseqTokens toks ["sem", "aumento", "de", "despesa"] ||
  contemSubseqTokens toks ["sem", "aumento", "da", "despesa"] ||
  contemSubseqTokens toks ["sem", "acrescimo", "de", "despesa"] ||
  contemSubseqTokens toks ["sem", "acrescimo", "da", "despesa"] ||
  contemSubseqTokens toks ["sem", "impacto", "financeiro"] ||
  contemSubseqTokens toks ["sem", "impacto", "orcamentario"] ||
  contemSubseqTokens toks ["sem", "onus"]

/-- Decodifica estritamente cláusula de plano de carreira/reajuste de vencimentos no art. 21.
    Rejeita subsídios de agentes políticos, leis de criação de vagas sem aumento remuneratório
    e cláusulas com declaração de ausência de impacto financeiro. -/
def decodificarClausulaPlanoCarreiraLrf (s : String) : Bool :=
  let cs := BrLaw.Texto.stringToChars s
  if cs.isEmpty || cs.length > 384 then false
  else
    let toks := tokensCarreiraLrf s
    let temPolitico := toks.any fun t =>
      t == "subsidio" || t == "subsidios" || t == "prefeito" || t == "vice-prefeito" ||
      t == "vereador" || t == "vereadores" || t == "legislatura"
    let temVaga := toks.contains "vaga" || toks.contains "vagas"
    let temCriacaoVaga :=
      temVaga && toks.any fun t =>
        t == "cria" || t == "criam" || t == "criacao" || t == "amplia" || t == "ampliacao" ||
        t == "acresce" || t == "acrescenta" || t == "aumenta"
    let temSinalAlteracaoRemun :=
      toks.any (fun t =>
        t == "reajuste" || t == "reajusta" || t == "reajustados" || t == "reajustadas" ||
        t == "majora" || t == "majoracao" || t == "eleva") ||
      contemSubseqTokens toks ["alteracao", "de", "vencimentos"] ||
      contemSubseqTokens toks ["alteracao", "dos", "vencimentos"] ||
      contemSubseqTokens toks ["aumento", "de", "vencimentos"] ||
      contemSubseqTokens toks ["aumento", "dos", "vencimentos"] ||
      contemSubseqTokens toks ["altera", "a", "tabela"] ||
      contemSubseqTokens toks ["alteracao", "da", "tabela"] ||
      contemSubseqTokens toks ["nova", "tabela"]
    let temCarreira :=
      contemSubseqTokens toks ["plano", "de", "carreira"] ||
      contemSubseqTokens toks ["plano", "de", "carreiras"] ||
      (contemSubseqTokens toks ["plano", "de", "cargos"] &&
        toks.any fun t =>
          t == "carreira" || t == "carreiras" || t == "vencimentos" ||
          t == "remuneracao" || t == "salarios") ||
      contemSubseqTokens toks ["reestruturacao", "de", "carreira"] ||
      contemSubseqTokens toks ["reestruturacao", "de", "carreiras"] ||
      contemSubseqTokens toks ["reestruturacao", "da", "carreira"] ||
      contemSubseqTokens toks ["reestruturacao", "do", "plano"] ||
      contemSubseqTokens toks ["tabela", "de", "vencimentos"] ||
      contemSubseqTokens toks ["tabelas", "de", "vencimentos"] ||
      contemSubseqTokens toks ["escala", "de", "vencimentos"] ||
      contemSubseqTokens toks ["reajuste", "de", "vencimentos"] ||
      contemSubseqTokens toks ["reajuste", "dos", "vencimentos"] ||
      contemSubseqTokens toks ["alteracao", "de", "vencimentos"] ||
      contemSubseqTokens toks ["alteracao", "dos", "vencimentos"]
    !temPolitico &&
    !contemNegacaoCustoCarreiraLrf toks &&
    (!temCriacaoVaga || temSinalAlteracaoRemun) &&
    temCarreira

private def extrairValorUnicoBrlRaw (rawToks : List String) : Option Nat :=
  let rec go (rest : List String) (found : List Nat) : Option Nat :=
    match rest with
    | [] =>
      match found with
      | [v] => some v
      | _ => none
    | "R$" :: numTok :: tail =>
      match BrLaw.Texto.decodificarValorEscalado (removerPontFinalValorLrf numTok) .obrigatorio2 with
      | some v => go tail (v :: found)
      | none => none
    | tok :: tail =>
      match BrLaw.Texto.stringToChars tok with
      | 'R' :: '$' :: restChars =>
        match BrLaw.Texto.decodificarValorEscalado
                (removerPontFinalValorLrf (String.ofList restChars)) .obrigatorio2 with
        | some v => go tail (v :: found)
        | none => none
      | _ => go tail found
  go rawToks []

/-- Decodifica cláusula com impacto financeiro ou aumento de despesa com pessoal
    expressamente declarado (preferencial), exigindo único valor `R$` positivo. -/
def decodificarCustoDeclaradoLrf (s : String) : Option Nat :=
  let cs := BrLaw.Texto.stringToChars s
  if cs.isEmpty || cs.length > 384 then none
  else
    let toks := tokensCarreiraLrf s
    if contemNegacaoCustoCarreiraLrf toks then none
    else
      let temCueCusto :=
        contemSubseqTokens toks ["aumento", "de", "despesa"] ||
        contemSubseqTokens toks ["aumento", "da", "despesa"] ||
        contemSubseqTokens toks ["aumento", "mensal"] ||
        contemSubseqTokens toks ["aumento", "anual"] ||
        contemSubseqTokens toks ["acrescimo", "de", "despesa"] ||
        contemSubseqTokens toks ["acrescimo", "da", "despesa"] ||
        contemSubseqTokens toks ["acrescimo", "mensal"] ||
        contemSubseqTokens toks ["acrescimo", "anual"] ||
        contemSubseqTokens toks ["elevacao", "de", "despesa"] ||
        contemSubseqTokens toks ["elevacao", "da", "despesa"] ||
        contemSubseqTokens toks ["impacto", "financeiro"] ||
        contemSubseqTokens toks ["impacto", "orcamentario"] ||
        contemSubseqTokens toks ["impacto", "orcamentario-financeiro"] ||
        contemSubseqTokens toks ["impacto", "na", "folha"] ||
        contemSubseqTokens toks ["impacto", "de", "pessoal"]
      if !temCueCusto then none
      else
        match extrairValorUnicoBrlRaw (dividirTokens s) with
        | some v => if v > 0 then some v else none
        | none => none

private def ehMarcadorNivelLrf (t : String) : Bool :=
  t == "nivel" || t == "classe" || t == "referencia" ||
  t == "padrao" || t == "grau" || t == "faixa" || t == "simbolo"

private def ehCodigoNivelValidoLrf (t : String) : Bool :=
  let cs := BrLaw.Texto.stringToChars t
  !cs.isEmpty && cs.length ≤ 12 &&
  t != "de" && t != "da" && t != "do" && t != "e" && t != "com" && t != "para" &&
  t != "carga" && t != "horaria" && t != "horas" && t != "hora" && t != "semanais" &&
  cs.all (fun c => ehDigitoAscii c || ('a' ≤ c && c ≤ 'z') || c == '-')

private def ehUnidadeCargaHorariaLrf (t : String) : Bool :=
  t == "h" || t == "hs" || t == "h/s" || t == "h/sem" || t == "hora" || t == "horas"

private def decodificarCargaTokenSimplesLrf (t : String) : Option Nat :=
  let cs := BrLaw.Texto.stringToChars t
  let dig := cs.takeWhile ehDigitoAscii
  let suf := String.ofList (cs.drop dig.length)
  if dig.isEmpty || dig.length > 2 || !ehUnidadeCargaHorariaLrf suf then none
  else
    match decodificarNatDigitos (String.ofList dig) 1 2 with
    | some n => if 1 ≤ n && n ≤ 60 then some n else none
    | none => none

private def consumirCargaHorariaLrf : List String → Option (Nat × List String)
  | [] => none
  | t :: rest =>
    match decodificarCargaTokenSimplesLrf t with
    | some n =>
      let rest' := match rest with
        | "semanais" :: tail | "semanal" :: tail => tail
        | _ => rest
      some (n, rest')
    | none =>
      match rest with
      | u :: tail =>
        if ehUnidadeCargaHorariaLrf u then
          match decodificarNatDigitos t 1 2 with
          | some n =>
            if 1 ≤ n && n ≤ 60 then
              let tail' := match tail with
                | "semanais" :: t2 | "semanal" :: t2 => t2
                | _ => tail
              some (n, tail')
            else none
          | none => none
        else none
      | [] => none

private def ehConectorMetaRemunLrf (t : String) : Bool :=
  t == "carga" || t == "horaria" || t == "jornada" || t == "de" || t == "da" ||
  t == "do" || t == "com" || t == "semanais" || t == "semanal" || t == "por" ||
  t == "semana" || t == "passa" || t == "a" || t == "ser" || t == "no" ||
  t == "valor" || t == "vencimento" || t == "basico" || t == "base" ||
  t == "mensal" || t == "fixado" || t == "reajustado" || t == "em" || t == "para"

private def ehPrefixoCargoDescartavelLrf (t : String) : Bool :=
  t == "o" || t == "a" || t == "os" || t == "as" || t == "vencimento" ||
  t == "salario" || t == "remuneracao" || t == "basico" || t == "base" ||
  t == "mensal" || t == "do" || t == "da" || t == "dos" || t == "das" ||
  t == "de" || t == "cargo" || t == "carreira" || t == "funcao" ||
  t == "emprego" || t == "publico" || t == "publica" || t == "efetivo" ||
  t == "efetiva" || t == "para" || t == "ao" || t == "fica" || t == "fixado" ||
  t == "alterado" || t == "reajustado"

private def artigoCabecalhoCarreiraLrf (token : String) : Option Nat := do
  let chars := BrLaw.Texto.stringToChars token
  let digitos := chars.takeWhile ehDigitoAscii
  if !([[], ['.'], ['º'], ['º', '.'], ['°'], ['°', '.'], ['o'], ['o', '.']].contains
      (chars.drop digitos.length)) then none
  else
    let n ← decodificarNatDigitos (String.ofList digitos) 1 4
    if n > 0 then some (100 * n) else none

private def removerCabecalhoArtigoCargoLrf : List String → List String
  | "art" :: num :: rest =>
    if (artigoCabecalhoCarreiraLrf num).isSome then rest else "art" :: num :: rest
  | "artigo" :: num :: rest =>
    if (artigoCabecalhoCarreiraLrf num).isSome then rest else "artigo" :: num :: rest
  | toks => toks

private def dividirPrefixoEValorFinalBrl (rawToks : List String) : Option (List String × Nat) :=
  let rec go (rest : List String) (acc : List String) : Option (List String × Nat) :=
    match rest with
    | [] => none
    | ["R$", numTok] =>
      match BrLaw.Texto.decodificarValorEscalado (removerPontFinalValorLrf numTok) .obrigatorio2 with
      | some v => some (acc.reverse, v)
      | none => none
    | [tok] =>
      match BrLaw.Texto.stringToChars tok with
      | 'R' :: '$' :: restChars =>
        match BrLaw.Texto.decodificarValorEscalado
                (removerPontFinalValorLrf (String.ofList restChars)) .obrigatorio2 with
        | some v => some (acc.reverse, v)
        | none => none
      | _ => none
    | tok :: tail =>
      match BrLaw.Texto.stringToChars tok with
      | 'R' :: '$' :: _ => none
      | _ =>
        if tok == "R$" then none
        else go tail (tok :: acc)
  go rawToks []

/-- Decodifica estritamente uma linha/cláusula remuneratória completa e limitada, vinculando
    cargo/carreira, nível/referência, carga horária semanal com unidade e valor `R$` final
    no mesmo recorte. Rejeita campos ausentes, duplicados ou texto residual não reconhecido. -/
def decodificarItemRemuneratorioLrf (s : String) :
    Option (BrLaw.Regras.IdentidadeRemuneratoriaLRF × Nat) :=
  let cs := BrLaw.Texto.stringToChars s
  if cs.isEmpty || cs.length > 256 || cs.contains '\n' then none
  else
    match dividirPrefixoEValorFinalBrl (dividirTokens s) with
    | none => none
    | some (prefixRaw, valor) =>
      if valor == 0 then none
      else
        let toks := (prefixRaw.map limparTokenCarreiraLrf).filter (fun t => !t.isEmpty)
        let temProibido := toks.any fun t =>
          t == "subsidio" || t == "subsidios" || t == "prefeito" || t == "vice-prefeito" ||
          t == "vereador" || t == "vereadores" || t == "vaga" || t == "vagas" || t == "sem"
        if temProibido then none
        else
          let rec scan : Nat → List String → Bool → List String → Option String → Option Nat →
              Option (List String × String × Nat)
            | _, [], _, cargoRev, some nivel, some ch =>
              some (cargoRev.reverse, nivel, ch)
            | _, [], _, _, _, _ => none
            | 0, _, _, _, _, _ => none
            | fuel + 1, rest, emMeta, cargoRev, nivel?, ch? =>
              match rest with
              | [] => none
              | t :: tail =>
                if ehMarcadorNivelLrf t then
                  match nivel?, tail with
                  | none, code :: tail2 =>
                    if ehCodigoNivelValidoLrf code then
                      scan fuel tail2 true cargoRev (some s!"{t}:{code}") ch?
                    else none
                  | _, _ => none
                else
                  match consumirCargaHorariaLrf rest with
                  | some (n, rest') =>
                    match ch? with
                    | none => scan fuel rest' true cargoRev nivel? (some n)
                    | some _ => none
                  | none =>
                    let iniciaCarga :=
                      match rest with
                      | "carga" :: "horaria" :: _ | "jornada" :: "de" :: _ => true
                      | _ => false
                    if iniciaCarga then
                      scan fuel tail true cargoRev nivel? ch?
                    else if emMeta then
                      if ehConectorMetaRemunLrf t then
                        scan fuel tail true cargoRev nivel? ch?
                      else
                        none
                    else
                      scan fuel tail false (t :: cargoRev) nivel? ch?
          match scan (toks.length + 1) toks false [] none none with
          | none => none
          | some (cargoRaw, nivel, ch) =>
            let cargoClean :=
              (removerCabecalhoArtigoCargoLrf cargoRaw).dropWhile ehPrefixoCargoDescartavelLrf
            let ehCargoPolitico :=
              cargoClean == ["secretario", "municipal"] ||
              cargoClean == ["secretarios", "municipais"] ||
              cargoClean == ["procurador", "geral"] ||
              cargoClean == ["vice", "prefeito"]
            if cargoClean.isEmpty || ehCargoPolitico then none
            else
              some ({ cargoOuCarreira := String.intercalate " " cargoClean
                      nivelOuReferencia := nivel
                      cargaHorariaSemanal := ch }, valor)

/-- Decodifica cláusula datada de implementação de parcela/efeitos financeiros do aumento.
    Exige gatilho explícito de parcela/efeito financeiro, rejeita mera cláusula de publicação
    e extrai uma única data válida (`DD/MM/YYYY` ou por extenso). -/
def decodificarDataParcelaLrf (s : String) : Option Dia :=
  let cs := BrLaw.Texto.stringToChars s
  if cs.isEmpty || cs.length > 256 then none
  else
    let toks := tokensCarreiraLrf s
    let temPublicacao := toks.contains "publicacao" || toks.contains "publicada" || toks.contains "publicado"
    let temGatilho :=
      toks.contains "parcela" || toks.contains "parcelas" ||
      toks.contains "etapa" || toks.contains "etapas" ||
      toks.contains "efeito" || toks.contains "efeitos" ||
      toks.contains "vigor" || toks.contains "reajuste" ||
      toks.contains "vencimento" || toks.contains "vencimentos" ||
      toks.contains "remuneracao" ||
      toks.contains "implementada" || toks.contains "implementado" ||
      toks.contains "implementadas" || toks.contains "implementados" ||
      toks.contains "implementacao" || toks.contains "implantacao"
    if temPublicacao || !temGatilho then none
    else
      extrairDataUnicaChars (tokenizarNormChars cs) true

private def verificarParcelasLrf
    (evSancao : FonteTrecho)
    (evParcelas : List FonteTrecho)
    (datasParcelas : List Dia) : Bool :=
  evParcelas.length == datasParcelas.length &&
  (evParcelas.zip datasParcelas).all fun (ev, d) =>
    ev.papel == "data_parcela" &&
    mesmoTexto evSancao ev &&
    recorteTextoLrf ev &&
    evSancao.fim ≤ ev.inicio &&
    decodificarDataParcelaLrf ev.trechoExato == some d

private def decodificarBaseAumentoCarreiraLrf
    (evSancao : FonteTrecho)
    (dataAto : Dia)
    (evAumento : EvidenciaAumentoCarreiraLrf) : Option BrLaw.Regras.BaseAumentoPessoalLRF :=
  match evAumento with
  | .custoDeclarado evCusto valor =>
    if evCusto.papel == "custo_declarado" &&
       mesmoTexto evSancao evCusto &&
       recorteTextoLrf evCusto &&
       evSancao.fim ≤ evCusto.inicio &&
       decodificarCustoDeclaradoLrf evCusto.trechoExato == some valor then
      some (.custoDeclarado valor)
    else
      none
  | .comparacaoPredecessor evNova evAnt evFormulaAnt evDataAnt dataAnt identidade vAnt vNovo =>
    if evNova.papel == "remuneracao_nova" &&
       evAnt.papel == "remuneracao_anterior" &&
       evFormulaAnt.papel == "formula_sancao_anterior" &&
       evDataAnt.papel == "data_norma_anterior" &&
       mesmoTexto evSancao evNova &&
       recorteTextoLrf evNova &&
       evSancao.fim ≤ evNova.inicio &&
       mesmoTexto evFormulaAnt evAnt &&
       recorteTextoLrf evFormulaAnt &&
       recorteTextoLrf evAnt &&
       evFormulaAnt.fim ≤ evAnt.inicio &&
       evDataAnt.tipoFonte == .catalogoSapl &&
       evDataAnt.ponteiroJson == "/data" &&
       recorteCatalogoLrf evDataAnt &&
       mesmaFonteTextoCatalogo evFormulaAnt evDataAnt &&
       evAnt.urn != evNova.urn &&
       (decodificarFormulaAgenteLrf evFormulaAnt.trechoExato).isSome &&
       decodificarDataSancao evDataAnt.trechoExato == some dataAnt &&
       dataAnt < dataAto then
      match decodificarItemRemuneratorioLrf evNova.trechoExato,
            decodificarItemRemuneratorioLrf evAnt.trechoExato with
      | some (idNovo, valNovo), some (idAnt, valAnt) =>
        if idNovo == identidade && idAnt == identidade &&
           valNovo == vNovo && valAnt == vAnt then
          some (.comparacaoRemuneratoria idAnt idNovo true valAnt valNovo)
        else
          none
      | _, _ => none
    else
      none

/-- Verificador booleano para planos de carreira e reajustes de vencimentos sob o
    art. 21, II, III e IV da LRF (LC 101/2000 e LC 173/2020), vinculando os incisos
    efetivamente violados. -/
def checkPlanoCarreiraPeriodoEleitoralLrf
    (evFormulaSancao evDataNorma evClausulaCarreira : FonteTrecho)
    (evParcelas : List FonteTrecho)
    (evAumento : EvidenciaAumentoCarreiraLrf)
    (agente : BrLaw.Regras.AgenteAprovadorLRF)
    (papelData : BrLaw.Regras.PapelDataAtoLRF)
    (dataAto : Dia)
    (mandatoTitular : Option BrLaw.Regras.MandatoTitularLRF)
    (mandatoExecutivo : BrLaw.Regras.MandatoTitularLRF)
    (datasParcelas : List Dia)
    (violaII violaIII violaIVa violaIVb : Bool) : Bool :=
  let mExecEsperado :=
    BrLaw.Regras.mandatoExecutivoMunicipal (dataAto / 10000) mandatoExecutivo.titularReeleito
  let okMandatoTitular :=
    match agente, mandatoTitular with
    | .chefeExecutivo, some mTit =>
      mTit.inicioMandato == mExecEsperado.inicioMandato &&
      mTit.fimMandato == mExecEsperado.fimMandato
    | .mesaLegislativo, none => true
    | _, _ => false
  match decodificarBaseAumentoCarreiraLrf evFormulaSancao dataAto evAumento with
  | none => false
  | some baseAumento =>
    let ato : BrLaw.Regras.AtoPessoalLRF :=
      { dataAto := dataAto
        papelData := papelData
        agente := agente
        escopo := .planoCarreira
        mandatoTitular := mandatoTitular
        mandatoExecutivo := some mandatoExecutivo
        datasParcelas := datasParcelas
        baseAumento := baseAumento
        anterioridadeConstitucionalEletiva := false }
    evFormulaSancao.papel == "formula_sancao" &&
    evDataNorma.papel == "data_norma" &&
    evClausulaCarreira.papel == "clausula_plano_carreira" &&
    evDataNorma.tipoFonte == .catalogoSapl &&
    evDataNorma.ponteiroJson == "/data" &&
    recorteTextoLrf evFormulaSancao &&
    recorteCatalogoLrf evDataNorma &&
    recorteTextoLrf evClausulaCarreira &&
    mesmaFonteTextoCatalogo evFormulaSancao evDataNorma &&
    mesmoTexto evFormulaSancao evClausulaCarreira &&
    evFormulaSancao.fim ≤ evClausulaCarreira.inicio &&
    decodificarFormulaAgenteLrf evFormulaSancao.trechoExato == some (agente, papelData) &&
    decodificarDataSancao evDataNorma.trechoExato == some dataAto &&
    decodificarClausulaPlanoCarreiraLrf evClausulaCarreira.trechoExato &&
    mandatoExecutivo == mExecEsperado &&
    okMandatoTitular &&
    verificarParcelasLrf evFormulaSancao evParcelas datasParcelas &&
    BrLaw.Regras.violaLrfArt21IncisoII ato == violaII &&
    BrLaw.Regras.violaLrfArt21IncisoIII ato == violaIII &&
    BrLaw.Regras.violaLrfArt21IncisoIVa ato == violaIVa &&
    BrLaw.Regras.violaLrfArt21IncisoIVb ato == violaIVb &&
    (violaII || violaIII || violaIVa || violaIVb)

/-- Evidência verificada pelo kernel para plano de carreira sob o art. 21 da LRF. -/
def PlanoCarreiraPeriodoEleitoralLrfConfere
    (evFormulaSancao evDataNorma evClausulaCarreira : FonteTrecho)
    (evParcelas : List FonteTrecho)
    (evAumento : EvidenciaAumentoCarreiraLrf)
    (agente : BrLaw.Regras.AgenteAprovadorLRF)
    (papelData : BrLaw.Regras.PapelDataAtoLRF)
    (dataAto : Dia)
    (mandatoTitular : Option BrLaw.Regras.MandatoTitularLRF)
    (mandatoExecutivo : BrLaw.Regras.MandatoTitularLRF)
    (datasParcelas : List Dia)
    (violaII violaIII violaIVa violaIVb : Bool) : Prop :=
  checkPlanoCarreiraPeriodoEleitoralLrf
    evFormulaSancao evDataNorma evClausulaCarreira evParcelas evAumento
    agente papelData dataAto mandatoTitular mandatoExecutivo datasParcelas
    violaII violaIII violaIVa violaIVb = true

instance
    (evFormulaSancao evDataNorma evClausulaCarreira : FonteTrecho)
    (evParcelas : List FonteTrecho)
    (evAumento : EvidenciaAumentoCarreiraLrf)
    (agente : BrLaw.Regras.AgenteAprovadorLRF)
    (papelData : BrLaw.Regras.PapelDataAtoLRF)
    (dataAto : Dia)
    (mandatoTitular : Option BrLaw.Regras.MandatoTitularLRF)
    (mandatoExecutivo : BrLaw.Regras.MandatoTitularLRF)
    (datasParcelas : List Dia)
    (violaII violaIII violaIVa violaIVb : Bool) :
    Decidable (PlanoCarreiraPeriodoEleitoralLrfConfere
      evFormulaSancao evDataNorma evClausulaCarreira evParcelas evAumento
      agente papelData dataAto mandatoTitular mandatoExecutivo datasParcelas
      violaII violaIII violaIVa violaIVb) :=
  inferInstanceAs (Decidable (_ = true))

/-! ### LRF art. 26 (destinação de recursos ao setor privado: LDO e LOA/crédito adicional) -/

/-- Resumo decodificado de uma cláusula completa de concessão sob o art. 26 da LRF. -/
structure ConcessaoDecodificadaLrf26 where
  artigo : Nat
  exercicioExplicito : Option Nat
  natureza : BrLaw.Regras.NaturezaDestinacaoLRFArt26
  beneficiario : BrLaw.Regras.NaturezaBeneficiarioLRFArt26
  ehComFinsLucrativos : Bool
  valorCentavos : Nat
  finalidade : Option BrLaw.Regras.FinalidadeSubvencaoLRFArt26
  raizCnpj : Option String
  ehValorPeriodico : Bool
deriving Repr, DecidableEq

private def ehEspacoLrf26 (c : Char) : Bool :=
  ehEspaco c || c == Char.ofNat 0x202F || c == Char.ofNat 0x2007 || c == Char.ofNat 0x2009

private def dividirTokensLrf26 (s : String) : List String :=
  let rec go (cs cur : List Char) (acc : List String) : List String :=
    match cs with
    | [] =>
      let acc' := if cur.isEmpty then acc else String.ofList cur.reverse :: acc
      acc'.reverse
    | c :: rest =>
      if ehEspacoLrf26 c then
        let acc' := if cur.isEmpty then acc else String.ofList cur.reverse :: acc
        go rest [] acc'
      else
        go rest (c :: cur) acc
  go (BrLaw.Texto.stringToChars s) [] []

private def tokensLrf26 (s : String) : List String :=
  ((dividirTokensLrf26 s).map limparTokenCarreiraLrf).filter (fun t => !t.isEmpty)

private def fraseCompletaLrf26Chars (cs : List Char) : Bool :=
  let n := cs.length
  if n == 0 || n > 512 then false
  else
    match cs.reverse.dropWhile ehEspacoLrf26 with
    | '.' :: _ | ';' :: _ => true
    | _ => false

private def limparBordaLrf26 (s : String) : String :=
  let cs := BrLaw.Texto.stringToChars s
  let ehBorda (c : Char) : Bool :=
    c == '.' || c == ',' || c == ';' || c == ':' || c == '(' || c == ')' ||
    c == '"' || c == '“' || c == '”' || c == '[' || c == ']'
  let cs1 := cs.dropWhile ehBorda
  String.ofList (cs1.reverse.dropWhile ehBorda).reverse

private def extrairValorUnicoBrlLrf26 (rawToks : List String) : Option Nat :=
  let rec go (rest : List String) (found : List Nat) : Option Nat :=
    match rest with
    | [] =>
      match found with
      | [v] => if v > 0 then some v else none
      | _ => none
    | tok :: tail =>
      let limpo := limparBordaLrf26 tok
      if limpo == "R$" || limpo == "r$" then
        match tail with
        | numTok :: tail2 =>
          match BrLaw.Texto.decodificarValorEscalado (limparBordaLrf26 numTok) .obrigatorio2 with
          | some v => go tail2 (v :: found)
          | none => none
        | [] => none
      else
        match BrLaw.Texto.stringToChars limpo with
        | 'R' :: '$' :: restChars | 'r' :: '$' :: restChars =>
          match BrLaw.Texto.decodificarValorEscalado
                  (limparBordaLrf26 (String.ofList restChars)) .obrigatorio2 with
          | some v => go tail (v :: found)
          | none => none
        | _ => go tail found
  go rawToks []

private def decodificarCnpjFormatadoTokenLrf26 (tok : String) : Option (String × String) :=
  match BrLaw.Texto.stringToChars (limparBordaLrf26 tok) with
  | [d1, d2, '.', d3, d4, d5, '.', d6, d7, d8, '/', d9, d10, d11, d12, '-', d13, d14] =>
    let digs := [d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14]
    if digs.all ehDigitoAscii then
      let full := String.ofList digs
      let raiz := String.ofList [d1, d2, d3, d4, d5, d6, d7, d8]
      if BrLaw.Regras.raizCnpjValidaLrfArt26 raiz then some (full, raiz) else none
    else none
  | _ => none

private def decodificarCnpjDigitos14Lrf26 (tok : String) : Option (String × String) :=
  let cs := BrLaw.Texto.stringToChars (limparBordaLrf26 tok)
  if cs.length == 14 && cs.all ehDigitoAscii then
    let full := String.ofList cs
    let raiz := String.ofList (cs.take 8)
    if BrLaw.Regras.raizCnpjValidaLrfArt26 raiz then some (full, raiz) else none
  else none

private def ehMarcadorCnpjAnteriorLrf26 (tok : String) : Bool :=
  let t := limparTokenCarreiraLrf tok
  t == "cnpj" || t == "cnpj/mf" || t == "cnpj/me"

private def ehPreenchedorCnpjLrf26 (tok : String) : Bool :=
  let t := limparTokenCarreiraLrf tok
  t == "n" || t == "nº" || t == "n°" || t == "no" || t == "sob" || t == "de" || t == "o"

/-- Extrai CNPJ único (raiz de 8 dígitos) de um recorte.
    Retorna `(raiz?, temMultiplosCnpjs)`:
    - se houver 0 CNPJs: `(none, false)`
    - se houver exatamente 1 CNPJ distinto: `(some raiz, false)`
    - se houver 2+ CNPJs distintos: `(none, true)` (falha fechada para múltiplos beneficiários). -/
def extrairCnpjUnicoLrf26 (s : String) : Option String × Bool :=
  let rawToks := dividirTokensLrf26 s
  let rec go (rest : List String) (cnpjWin : Nat) (acc : List (String × String)) :
      Option String × Bool :=
    match rest with
    | [] =>
      match acc with
      | [] => (none, false)
      | [(_, raiz)] => (some raiz, false)
      | _ => (none, true)
    | tok :: tail =>
      let cnpjWin' :=
        if ehMarcadorCnpjAnteriorLrf26 tok then 4
        else if cnpjWin > 0 && ehPreenchedorCnpjLrf26 tok then cnpjWin - 1
        else 0
      let hit? :=
        match decodificarCnpjFormatadoTokenLrf26 tok with
        | some p => some p
        | none =>
          if cnpjWin > 0 then decodificarCnpjDigitos14Lrf26 tok else none
      match hit? with
      | some (full, raiz) =>
        let acc' := if acc.any (fun p => p.1 == full) then acc else (full, raiz) :: acc
        go tail 0 acc'
      | none => go tail cnpjWin' acc
  go rawToks 0 []

private def splitCharLrf26 (sep : Char) (s : String) : List String :=
  let rec go (cs cur : List Char) (acc : List String) : List String :=
    match cs with
    | [] => (String.ofList cur.reverse :: acc).reverse
    | c :: rest =>
      if c == sep then
        go rest [] (String.ofList cur.reverse :: acc)
      else
        go rest (c :: cur) acc
  go (BrLaw.Texto.stringToChars s) [] []

/-- Extrai chave orçamentária programática completa (`OO.UU[U].FF.SSS.PPPP.AAAA`, com 6+ segmentos
    numéricos onde os 6 primeiros identificam órgão, unidade, função, subfunção, programa e ação).
    Rejeita códigos nus de natureza da despesa (como `3.1.50.43.0000` ou `3.3.50.43`). -/
private def decodificarChaveProgramaticaTokenLrf26 (tok : String) : Option String :=
  let limpo := limparBordaLrf26 tok
  let segs := splitCharLrf26 '.' limpo
  if segs.length < 6 then none
  else
    let todosDig := segs.all fun seg =>
      let cs := BrLaw.Texto.stringToChars seg
      !cs.isEmpty && cs.all ehDigitoAscii
    if !todosDig then none
    else
      match segs with
      | s1 :: s2 :: s3 :: s4 :: s5 :: s6 :: _ =>
        let l1 := (BrLaw.Texto.stringToChars s1).length
        let l2 := (BrLaw.Texto.stringToChars s2).length
        let l3 := (BrLaw.Texto.stringToChars s3).length
        let l4 := (BrLaw.Texto.stringToChars s4).length
        let l5 := (BrLaw.Texto.stringToChars s5).length
        let l6 := (BrLaw.Texto.stringToChars s6).length
        if l1 == 2 && (l2 == 2 || l2 == 3) && l3 == 2 && l4 == 3 && l5 == 4 && l6 == 4 then
          some (String.intercalate "." [s1, s2, s3, s4, s5, s6])
        else
          none
      | _ => none

/-- Extrai uma única chave programática completa de dotação no recorte (deduplicando
    repetições idênticas). Falha fechada quando há 0 ou 2+ chaves distintas. -/
def decodificarChaveDotacaoLrf26 (s : String) : Option String :=
  let rec go (rest : List String) (acc : List String) : Option String :=
    match rest with
    | [] =>
      match acc with
      | [chave] => some chave
      | _ => none
    | tok :: tail =>
      match decodificarChaveProgramaticaTokenLrf26 tok with
      | some chave =>
        let acc' := if acc.contains chave then acc else chave :: acc
        go tail acc'
      | none => go tail acc
  go (dividirTokensLrf26 s) []

/-- Decodifica a finalidade setorial única e inequívoca de um recorte sob o art. 26 da LRF.
    Falha fechada (`none`) quando nenhuma ou mais de uma finalidade distinta aparece. -/
def decodificarFinalidadeUnicaLrf26 (toks : List String) :
    Option BrLaw.Regras.FinalidadeSubvencaoLRFArt26 :=
  let temSaude :=
    toks.any fun t =>
      t == "saude" || t == "hospital" || t == "hospitalar" || t == "medico" ||
      t == "medica" || t == "ambulatorial" || t == "clinico" || t == "clinica" ||
      t == "enfermagem" || t == "odontologico" || t == "odontologica"
  let temEduc :=
    toks.any fun t =>
      t == "educacao" || t == "educacional" || t == "ensino" || t == "escolar" ||
      t == "escola" || t == "creche" || t == "alfabetizacao" || t == "pedagogico" ||
      t == "pedagogica" || t == "universitario" || t == "universitaria"
  let temAssist :=
    contemSubseqTokens toks ["assistencia", "social"] ||
    contemSubseqTokens toks ["vulnerabilidade", "social"] ||
    contemSubseqTokens toks ["crianca", "e", "adolescente"] ||
    toks.any fun t =>
      t == "assistencial" || t == "acolhimento" || t == "idoso" || t == "idosos" ||
      t == "apae" || t == "asilo"
  let temEsporte :=
    toks.any fun t =>
      t == "esporte" || t == "esportivo" || t == "esportiva" || t == "esportivos" ||
      t == "esportivas" || t == "desporto" || t == "desportivo" || t == "desportiva" ||
      t == "campeonato" || t == "torneio" || t == "atletismo" || t == "futebol"
  let temCultura :=
    toks.any fun t =>
      t == "cultura" || t == "cultural" || t == "culturais" || t == "artistico" ||
      t == "artistica" || t == "teatro" || t == "musica" || t == "musical" ||
      t == "biblioteca" || t == "museu"
  let temAgric :=
    toks.any fun t =>
      t == "agricultura" || t == "agricola" || t == "agropecuario" || t == "agropecuaria" ||
      t == "rural" || t == "rurais" || t == "pecuaria"
  let temHabit :=
    toks.any fun t =>
      t == "habitacao" || t == "habitacional" || t == "moradia" || t == "moradias"
  let temSaneam :=
    toks.any fun t =>
      t == "saneamento" || t == "esgoto" || t == "esgotamento" || t == "drenagem"
  let temEventos :=
    contemSubseqTokens toks ["eventos", "festivos"] ||
    contemSubseqTokens toks ["evento", "festivo"] ||
    toks.any fun t =>
      t == "carnaval" || t == "rodeio" || t == "festejo" || t == "festejos" ||
      t == "festividade" || t == "festividades" || t == "show" || t == "shows"
  let temInfra :=
    contemSubseqTokens toks ["infraestrutura", "viaria"] ||
    contemSubseqTokens toks ["pavimentacao", "asfaltica"] ||
    toks.any fun t =>
      t == "pavimentacao" || t == "recapeamento" || t == "asfalto" || t == "rodovia"
  let cands : List BrLaw.Regras.FinalidadeSubvencaoLRFArt26 :=
    (if temSaude then [.saude] else []) ++
    (if temEduc then [.educacao] else []) ++
    (if temAssist then [.assistenciaSocial] else []) ++
    (if temEsporte then [.esporte] else []) ++
    (if temCultura then [.cultura] else []) ++
    (if temAgric then [.agricultura] else []) ++
    (if temHabit then [.habitacao] else []) ++
    (if temSaneam then [.saneamento] else []) ++
    (if temEventos then [.eventosFestivos] else []) ++
    (if temInfra then [.infraestruturaViaria] else [])
  match cands with
  | [f] => some f
  | _ => none

private def decodificarCabecalhoArtigoLrf26 (toks : List String) : Option Nat :=
  match toks with
  | "art" :: num :: _ | "artigo" :: num :: _ => artigoCabecalhoCarreiraLrf num
  | _ => none

private def ehClausulaExcluidaConcessaoLrf26 (toks : List String) : Bool :=
  let temNegacaoOuProibicao :=
    toks.any (fun t =>
      t == "vedada" || t == "vedado" || t == "vedadas" || t == "vedados" ||
      t == "veda-se" || t == "proibida" || t == "proibido" ||
      t == "proibidas" || t == "proibidos" || t == "indevida" || t == "indevido") ||
    contemSubseqTokens toks ["nao", "autoriza"] ||
    contemSubseqTokens toks ["nao", "autorizado"] ||
    contemSubseqTokens toks ["nao", "autorizada"] ||
    contemSubseqTokens toks ["nao", "concede"] ||
    contemSubseqTokens toks ["nao", "concedera"] ||
    contemSubseqTokens toks ["nao", "podera"] ||
    contemSubseqTokens toks ["nao", "poderao"] ||
    contemSubseqTokens toks ["nao", "sera"] ||
    contemSubseqTokens toks ["nao", "serao"] ||
    contemSubseqTokens toks ["nao", "e", "permitida"] ||
    contemSubseqTokens toks ["nao", "e", "permitido"] ||
    contemSubseqTokens toks ["fica", "impedido"] ||
    contemSubseqTokens toks ["fica", "impedida"] ||
    contemSubseqTokens toks ["fica", "proibido"] ||
    contemSubseqTokens toks ["fica", "proibida"]
  let temPolitico :=
    toks.any (fun t =>
      t == "subsidio" || t == "subsidios" || t == "legislatura" ||
      t == "vereador" || t == "vereadores") ||
    contemSubseqTokens toks ["agente", "politico"] ||
    contemSubseqTokens toks ["agentes", "politicos"] ||
    contemSubseqTokens toks ["remuneracao", "do", "prefeito"] ||
    contemSubseqTokens toks ["remuneracao", "dos", "secretarios"]
  let temContratacao :=
    toks.any (fun t =>
      t == "licitacao" || t == "pregao" || t == "concorrencia" || t == "fornecimento" ||
      t == "empreitada" || t == "terceirizacao") ||
    contemSubseqTokens toks ["tomada", "de", "precos"] ||
    contemSubseqTokens toks ["contrato", "administrativo"] ||
    contemSubseqTokens toks ["contratacao", "de", "servicos"] ||
    contemSubseqTokens toks ["prestacao", "de", "servicos"] ||
    contemSubseqTokens toks ["aquisicao", "de"] ||
    contemSubseqTokens toks ["compra", "de"]
  let temExcecaoParagrafo1 :=
    contemSubseqTokens toks ["banco", "central"] ||
    contemSubseqTokens toks ["instituicao", "financeira"] ||
    contemSubseqTokens toks ["instituicoes", "financeiras"] ||
    contemSubseqTokens toks ["atuacao", "propria"]
  let temBeneficiarioPublico :=
    contemSubseqTokens toks ["consorcio", "publico"] ||
    contemSubseqTokens toks ["autarquia", "municipal"] ||
    contemSubseqTokens toks ["fundacao", "publica"] ||
    contemSubseqTokens toks ["ente", "publico"] ||
    contemSubseqTokens toks ["orgao", "publico"] ||
    contemSubseqTokens toks ["orgaos", "publicos"] ||
    contemSubseqTokens toks ["ao", "fundo", "municipal"] ||
    contemSubseqTokens toks ["a", "autarquia"] ||
    contemSubseqTokens toks ["ao", "estado"] ||
    contemSubseqTokens toks ["a", "uniao"] ||
    contemSubseqTokens toks ["para", "a", "secretaria", "municipal"] ||
    contemSubseqTokens toks ["para", "a", "camara", "municipal"]
  let temMultiBeneficiario :=
    toks.any (fun t =>
      t == "rateio" || t == "rateado" || t == "rateada" || t == "rateados" || t == "rateadas" ||
      t == "dividido" || t == "dividida" || t == "divididos" || t == "divididas" ||
      t == "partilhado" || t == "partilhada") ||
    contemSubseqTokens toks ["entre", "a"] ||
    contemSubseqTokens toks ["entre", "o"] ||
    contemSubseqTokens toks ["entre", "as"] ||
    contemSubseqTokens toks ["entre", "os"] ||
    contemSubseqTokens toks ["as", "entidades"] ||
    contemSubseqTokens toks ["as", "associacoes"] ||
    contemSubseqTokens toks ["entidades", "abaixo"] ||
    contemSubseqTokens toks ["entidades", "relacionadas"] ||
    contemSubseqTokens toks ["seguintes", "entidades"] ||
    contemSubseqTokens toks ["e", "ao", "centro"] ||
    contemSubseqTokens toks ["e", "ao", "clube"] ||
    contemSubseqTokens toks ["e", "o", "clube"] ||
    contemSubseqTokens toks ["e", "a", "associacao"] ||
    contemSubseqTokens toks ["e", "a", "entidade"] ||
    contemSubseqTokens toks ["e", "a", "fundacao"] ||
    contemSubseqTokens toks ["e", "ao", "instituto"] ||
    contemSubseqTokens toks ["e", "a", "empresa"] ||
    contemSubseqTokens toks ["e", "a", "osc"] ||
    contemSubseqTokens toks ["e", "a", "apae"]
  temNegacaoOuProibicao || temPolitico || temContratacao || temExcecaoParagrafo1 ||
    temBeneficiarioPublico || temMultiBeneficiario

private def decodificarNaturezaDestinacaoLrf26 (toks : List String) :
    Option BrLaw.Regras.NaturezaDestinacaoLRFArt26 :=
  let temVerboConcessao :=
    toks.any fun t =>
      t == "conceder" || t == "concede" || t == "concedida" || t == "concedido" ||
      t == "repassar" || t == "repasse" || t == "transferir" || t == "transferencia" ||
      t == "destinar" || t == "destinacao" || t == "autorizado" || t == "autorizada" ||
      t == "autoriza"
  if !temVerboConcessao then none
  else if contemSubseqTokens toks ["subvencao", "social"] ||
          contemSubseqTokens toks ["subvencoes", "sociais"] ||
          contemSubseqTokens toks ["subvencao", "economica"] ||
          contemSubseqTokens toks ["subvencoes", "economicas"] ||
          contemSubseqTokens toks ["auxilio", "financeiro"] ||
          contemSubseqTokens toks ["contribuicao", "financeira"] ||
          contemSubseqTokens toks ["contribuicao", "corrente"] ||
          toks.any (fun t => t == "subvencao" || t == "auxilio" || t == "contribuicao") then
    some .subvencaoOuAuxilioPrivado
  else if contemSubseqTokens toks ["cobertura", "de", "deficit"] ||
          contemSubseqTokens toks ["cobertura", "de", "deficits"] ||
          contemSubseqTokens toks ["cobrir", "deficit"] ||
          contemSubseqTokens toks ["cobrir", "necessidades"] then
    some .coberturaDeficitOuNecessidade
  else if toks.any (fun t => t == "emprestimo" || t == "financiamento" || t == "refinanciamento") then
    some .emprestimoOuFinanciamento
  else if contemSubseqTokens toks ["constituicao", "de", "capital"] ||
          contemSubseqTokens toks ["aumento", "de", "capital"] ||
          contemSubseqTokens toks ["participacao", "no", "capital"] then
    some .participacaoCapital
  else
    none

private def decodificarNaturezaBeneficiarioLrf26 (toks : List String) :
    Option (BrLaw.Regras.NaturezaBeneficiarioLRFArt26 × Bool) :=
  let temSemFins :=
    contemSubseqTokens toks ["sem", "fins", "lucrativos"] ||
    contemSubseqTokens toks ["utilidade", "publica"] ||
    contemSubseqTokens toks ["entidade", "civil"] ||
    contemSubseqTokens toks ["entidade", "assistencial"] ||
    contemSubseqTokens toks ["entidade", "beneficente"] ||
    contemSubseqTokens toks ["entidade", "filantropica"] ||
    contemSubseqTokens toks ["organizacao", "da", "sociedade", "civil"] ||
    contemSubseqTokens toks ["fundacao", "privada"] ||
    toks.any fun t =>
      t == "associacao" || t == "apae" || t == "filantropica" || t == "beneficente" ||
      t == "osc" || t == "instituto" || t == "clube"
  let temComFins :=
    contemSubseqTokens toks ["com", "fins", "lucrativos"] ||
    contemSubseqTokens toks ["empresa", "privada"] ||
    contemSubseqTokens toks ["empresas", "privadas"] ||
    contemSubseqTokens toks ["sociedade", "empresaria"] ||
    contemSubseqTokens toks ["sociedades", "empresarias"] ||
    toks.any fun t =>
      t == "ltda" || t == "eireli" || t == "s/a" || t == "empresarial"
  let temPf :=
    contemSubseqTokens toks ["pessoa", "fisica"] ||
    contemSubseqTokens toks ["produtor", "rural"] ||
    contemSubseqTokens toks ["agricultor", "familiar"]
  let hits : List (BrLaw.Regras.NaturezaBeneficiarioLRFArt26 × Bool) :=
    (if temComFins then [(.entidadePrivada, true)] else []) ++
    (if temSemFins then [(.entidadePrivada, false)] else []) ++
    (if temPf then [(.pessoaFisica, false)] else [])
  match hits with
  | [b] => some b
  | _ => none

private def extrairAnosExercicioAncoradosLrf26 (toks : List String) : List Nat :=
  let rec go (rest : List String) (acc : List Nat) : List Nat :=
    match rest with
    | [] => acc.reverse
    | "exercicio" :: "financeiro" :: "de" :: y :: tail
    | "exercicio" :: "de" :: y :: tail
    | "exercicio" :: "financeiro" :: y :: tail
    | "exercicio" :: y :: tail
    | "orcamento" :: "anual" :: "de" :: y :: tail
    | "orcamento" :: "de" :: y :: tail
    | "ano" :: "de" :: y :: tail =>
      match decodificarNatDigitos y 4 4 with
      | some ano =>
        if 2000 ≤ ano && ano ≤ 2100 then
          let acc' := if acc.contains ano then acc else ano :: acc
          go tail acc'
        else go tail acc
      | none => go tail acc
    | _ :: tail => go tail acc
  go toks []

private def extrairAnoExercicioAncoradoLrf26 (toks : List String) : Option Nat :=
  match extrairAnosExercicioAncoradosLrf26 toks with
  | [ano] => some ano
  | _ => none

private def contemExercicioRelativoLrf26 (toks : List String) : Bool :=
  contemSubseqTokens toks ["exercicio", "seguinte"] ||
  contemSubseqTokens toks ["proximo", "exercicio"] ||
  contemSubseqTokens toks ["exercicio", "subsequente"] ||
  contemSubseqTokens toks ["exercicios", "subsequentes"] ||
  contemSubseqTokens toks ["exercicios", "seguintes"] ||
  contemSubseqTokens toks ["exercicios", "futuros"] ||
  contemSubseqTokens toks ["ano", "seguinte"] ||
  contemSubseqTokens toks ["proximo", "ano"]

/-- Decodifica estritamente uma cláusula operativa completa de concessão de subvenção,
    auxílio, contribuição ou financiamento a beneficiário privado único sob o art. 26 da LRF. -/
def decodificarConcessaoLrfArt26 (s : String) : Option ConcessaoDecodificadaLrf26 :=
  let cs := BrLaw.Texto.stringToChars s
  if !fraseCompletaLrf26Chars cs then none
  else
    let toks := tokensLrf26 s
    if ehClausulaExcluidaConcessaoLrf26 toks then none
    else
      let anosEx := extrairAnosExercicioAncoradosLrf26 toks
      let exercicioAto? : Option (Option Nat) :=
        match anosEx with
        | [] =>
          if contemExercicioRelativoLrf26 toks then none else some none
        | [ano] => some (some ano)
        | _ => none
      match exercicioAto?,
            decodificarCabecalhoArtigoLrf26 toks,
            decodificarNaturezaDestinacaoLrf26 toks,
            decodificarNaturezaBeneficiarioLrf26 toks,
            extrairValorUnicoBrlLrf26 (dividirTokensLrf26 s) with
      | some exOpt, some art, some natDest, some (natBen, comFins), some valor =>
        let (raiz?, multiCnpj) := extrairCnpjUnicoLrf26 s
        if multiCnpj then none
        else
          let ehPeriodico :=
            toks.any (fun t =>
              t == "mensal" || t == "mensais" || t == "mensalmente" ||
              t == "anualmente" || t == "parcela" || t == "parcelas" ||
              t == "parcelado" || t == "parcelada" ||
              t == "trimestral" || t == "trimestralmente" ||
              t == "semestral" || t == "semestralmente" ||
              t == "quinzenal" || t == "quinzenais" || t == "quinzenalmente") ||
            contemSubseqTokens toks ["por", "mes"] ||
            contemSubseqTokens toks ["ao", "mes"] ||
            contemSubseqTokens toks ["por", "parcela"] ||
            contemSubseqTokens toks ["cada", "parcela"]
          some
            { artigo := art
              exercicioExplicito := exOpt
              natureza := natDest
              beneficiario := natBen
              ehComFinsLucrativos := comFins
              valorCentavos := valor
              finalidade := decodificarFinalidadeUnicaLrf26 toks
              raizCnpj := raiz?
              ehValorPeriodico := ehPeriodico }
      | _, _, _, _, _ => none

private def ehNormaAlteradoraLrf26 (toks : List String) : Bool :=
  match toks with
  | "altera" :: _ | "revoga" :: _ | "modifica" :: _ | "acrescenta" :: _ => true
  | _ =>
    contemSubseqTokens toks ["altera", "a", "lei"] ||
    contemSubseqTokens toks ["altera", "dispositivos"] ||
    contemSubseqTokens toks ["passa", "a", "vigorar"]

private def contemReferenciaSubordinadaLrf26 (toks : List String) : Bool :=
  contemSubseqTokens toks ["observadas", "as", "diretrizes"] ||
  contemSubseqTokens toks ["observada", "a", "lei"] ||
  contemSubseqTokens toks ["nos", "termos", "da", "lei"] ||
  contemSubseqTokens toks ["conforme", "a", "lei"] ||
  contemSubseqTokens toks ["de", "acordo", "com", "a", "lei"] ||
  contemSubseqTokens toks ["em", "conformidade", "com"] ||
  contemSubseqTokens toks ["em", "consonancia", "com"] ||
  contemSubseqTokens toks ["atendidas", "as", "diretrizes"] ||
  contemSubseqTokens toks ["na", "forma", "da", "lei"] ||
  contemSubseqTokens toks ["previstas", "na", "lei"] ||
  contemSubseqTokens toks ["prevista", "na", "lei"] ||
  contemSubseqTokens toks ["constante", "da", "lei"]

/-- Decodifica o exercício financeiro de vigência de uma LDO (nunca usa o ano da sanção
    como substituto do exercício financeiro; ex.: LDO 5643/2025 para 2026 decodifica `some 2026`).
    Exige redação instituidora de LDO e rejeita meras remissões subordinadas. -/
def decodificarExercicioLdoRefLrf26 (s : String) : Option Nat :=
  let cs := BrLaw.Texto.stringToChars s
  if cs.isEmpty || cs.length > 512 then none
  else
    let toks := tokensLrf26 s
    if ehNormaAlteradoraLrf26 toks || contemReferenciaSubordinadaLrf26 toks then none
    else
      let ehLdo :=
        contemSubseqTokens toks ["dispoe", "sobre", "as", "diretrizes", "orcamentarias"] ||
        contemSubseqTokens toks ["estabelece", "as", "diretrizes", "orcamentarias"] ||
        contemSubseqTokens toks ["estabelecidas", "as", "diretrizes", "orcamentarias"] ||
        contemSubseqTokens toks ["fixa", "as", "diretrizes", "orcamentarias"] ||
        contemSubseqTokens toks ["aprova", "as", "diretrizes", "orcamentarias"] ||
        contemSubseqTokens toks ["institui", "as", "diretrizes", "orcamentarias"] ||
        contemSubseqTokens toks ["diretrizes", "orcamentarias", "da", "administracao"] ||
        contemSubseqTokens toks ["diretrizes", "orcamentarias", "do", "municipio"] ||
        contemSubseqTokens toks ["diretrizes", "para", "a", "elaboracao", "da", "lei", "orcamentaria"] ||
        contemSubseqTokens toks ["diretrizes", "para", "elaboracao", "da", "lei", "orcamentaria"] ||
        contemSubseqTokens toks ["lei", "de", "diretrizes", "orcamentarias", "para"]
      if !ehLdo then none
      else extrairAnoExercicioAncoradoLrf26 toks

/-- Decodifica `(exercicio, ehLoa)` de uma LOA (`ehLoa = true`) ou lei de crédito adicional
    (`ehLoa = false`). -/
def decodificarExercicioOrcamentoRefLrf26 (s : String) (dataRef : Dia) : Option (Nat × Bool) :=
  let cs := BrLaw.Texto.stringToChars s
  if cs.isEmpty || cs.length > 512 then none
  else
    let toks := tokensLrf26 s
    if ehNormaAlteradoraLrf26 toks || contemReferenciaSubordinadaLrf26 toks then none
    else
      let ehLoa :=
        contemSubseqTokens toks ["estima", "a", "receita", "e", "fixa", "a", "despesa"] ||
        contemSubseqTokens toks ["estimado", "o", "orcamento", "anual"] ||
        contemSubseqTokens toks ["dispoe", "sobre", "a", "lei", "orcamentaria", "anual"] ||
        contemSubseqTokens toks ["aprova", "o", "orcamento", "anual"] ||
        contemSubseqTokens toks ["orcamento", "anual", "do", "municipio", "para"]
      let ehCredito :=
        contemSubseqTokens toks ["credito", "adicional"] ||
        contemSubseqTokens toks ["credito", "especial"] ||
        contemSubseqTokens toks ["credito", "suplementar"]
      if ehLoa then
        (extrairAnoExercicioAncoradoLrf26 toks).map (fun ano => (ano, true))
      else if ehCredito then
        match extrairAnoExercicioAncoradoLrf26 toks with
        | some ano => some (ano, false)
        | none =>
          let usaVigente :=
            contemSubseqTokens toks ["orcamento", "vigente"] ||
            contemSubseqTokens toks ["orcamento", "em", "vigor"] ||
            contemSubseqTokens toks ["corrente", "exercicio"] ||
            contemSubseqTokens toks ["presente", "exercicio"] ||
            contemSubseqTokens toks ["orcamento", "do", "exercicio"]
          let anoRef := dataRef / 10000
          if usaVigente && 2000 ≤ anoRef && anoRef ≤ 2100 then some (anoRef, false) else none
      else
        none

private def contemRessalvaOuExcecaoLrf26 (toks : List String) : Bool :=
  toks.any (fun t =>
    t == "salvo" || t == "exceto" || t == "ressalvado" || t == "ressalvada" ||
    t == "ressalvados" || t == "ressalvadas" || t == "excetuado" || t == "excetuada" ||
    t == "excetuados" || t == "excetuadas" || t == "excetua-se" || t == "excetuam-se" ||
    t == "excetuando-se") ||
  contemSubseqTokens toks ["desde", "que"] ||
  contemSubseqTokens toks ["podendo", "ser", "ultrapassado"] ||
  contemSubseqTokens toks ["mediante", "autorizacao"] ||
  contemSubseqTokens toks ["nao", "se", "aplica"] ||
  contemSubseqTokens toks ["nao", "se", "aplicam"] ||
  contemSubseqTokens toks ["a", "excecao"] ||
  contemSubseqTokens toks ["com", "excecao"]

private def contemSinalSubvencaoLrf26 (toks : List String) : Bool :=
  toks.any fun t =>
    t == "subvencao" || t == "subvencoes" || t == "auxilio" || t == "auxilios" ||
    t == "contribuicao" || t == "contribuicoes" || t == "transferencia" ||
    t == "transferencias" || t == "repasse" || t == "repasses"

private def contemSinalLdoLrf26 (toks : List String) : Bool :=
  contemSinalSubvencaoLrf26 toks ||
  toks.any (fun t =>
    t == "emprestimo" || t == "emprestimos" ||
    t == "financiamento" || t == "financiamentos") ||
  contemSubseqTokens toks ["cobertura", "de", "deficit"] ||
  contemSubseqTokens toks ["cobertura", "de", "deficits"] ||
  contemSubseqTokens toks ["participacao", "no", "capital"] ||
  contemSubseqTokens toks ["constituicao", "de", "capital"] ||
  contemSubseqTokens toks ["aumento", "de", "capital"] ||
  contemSubseqTokens toks ["destinacao", "de", "recursos"] ||
  contemSubseqTokens toks ["recursos", "publicos"]

private def naturezaCompativelLdoLrf26
    (nat : BrLaw.Regras.NaturezaDestinacaoLRFArt26) (toks : List String) : Bool :=
  let temGenerico :=
    contemSubseqTokens toks ["destinacao", "de", "recursos"] ||
    contemSubseqTokens toks ["recursos", "publicos"] ||
    toks.any (fun t =>
      t == "transferencia" || t == "transferencias" ||
      t == "repasse" || t == "repasses")
  match nat with
  | .subvencaoOuAuxilioPrivado =>
    temGenerico ||
    toks.any (fun t =>
      t == "subvencao" || t == "subvencoes" ||
      t == "auxilio" || t == "auxilios" ||
      t == "contribuicao" || t == "contribuicoes")
  | .coberturaDeficitOuNecessidade =>
    temGenerico ||
    contemSubseqTokens toks ["cobertura", "de", "deficit"] ||
    contemSubseqTokens toks ["cobertura", "de", "deficits"] ||
    contemSubseqTokens toks ["cobrir", "deficit"]
  | .emprestimoOuFinanciamento =>
    temGenerico ||
    toks.any (fun t =>
      t == "emprestimo" || t == "emprestimos" ||
      t == "financiamento" || t == "financiamentos")
  | .participacaoCapital =>
    temGenerico ||
    contemSubseqTokens toks ["participacao", "no", "capital"] ||
    contemSubseqTokens toks ["constituicao", "de", "capital"] ||
    contemSubseqTokens toks ["aumento", "de", "capital"]
  | _ => false

/-- Decodifica cláusula de vedação expressa e incondicional na LDO. -/
def decodificarVedacaoLdoLrf26 (s : String) : Option BrLaw.Regras.AlvoVedacaoLdoLRFArt26 :=
  let cs := BrLaw.Texto.stringToChars s
  if !fraseCompletaLrf26Chars cs then none
  else
    let toks := tokensLrf26 s
    let temVedacaoNegada :=
      contemSubseqTokens toks ["nao", "e", "vedada"] ||
      contemSubseqTokens toks ["nao", "e", "vedado"] ||
      contemSubseqTokens toks ["nao", "fica", "vedada"] ||
      contemSubseqTokens toks ["nao", "fica", "vedado"] ||
      contemSubseqTokens toks ["nao", "sao", "vedadas"] ||
      contemSubseqTokens toks ["nao", "sao", "vedados"] ||
      contemSubseqTokens toks ["nao", "e", "proibida"] ||
      contemSubseqTokens toks ["nao", "e", "proibido"] ||
      contemSubseqTokens toks ["nao", "fica", "proibida"] ||
      contemSubseqTokens toks ["nao", "fica", "proibido"] ||
      contemSubseqTokens toks ["deixa", "de", "ser", "vedada"] ||
      contemSubseqTokens toks ["deixa", "de", "ser", "vedado"]
    if contemRessalvaOuExcecaoLrf26 toks || temVedacaoNegada || !contemSinalLdoLrf26 toks then none
    else
      let temVedacao :=
        contemSubseqTokens toks ["fica", "vedada"] ||
        contemSubseqTokens toks ["fica", "vedado"] ||
        contemSubseqTokens toks ["e", "vedada"] ||
        contemSubseqTokens toks ["e", "vedado"] ||
        contemSubseqTokens toks ["sao", "vedadas"] ||
        contemSubseqTokens toks ["sao", "vedados"] ||
        contemSubseqTokens toks ["vedada", "a", "concessao"] ||
        contemSubseqTokens toks ["vedado", "o", "repasse"] ||
        contemSubseqTokens toks ["vedada", "a", "destinacao"] ||
        contemSubseqTokens toks ["vedada", "a", "transferencia"] ||
        contemSubseqTokens toks ["nao", "podera", "conceder"] ||
        contemSubseqTokens toks ["nao", "poderao", "ser", "concedidas"] ||
        toks.any (fun t => t == "veda-se" || t == "proibida" || t == "proibido")
      if !temVedacao then none
      else
        let temComFins :=
          contemSubseqTokens toks ["com", "fins", "lucrativos"] ||
          contemSubseqTokens toks ["empresas", "privadas"] ||
          contemSubseqTokens toks ["sociedades", "empresarias"]
        let temSemFins := contemSubseqTokens toks ["sem", "fins", "lucrativos"]
        let fin? := decodificarFinalidadeUnicaLrf26 toks
        if temComFins && !temSemFins && fin?.isNone then
          some .entidadeComFinsLucrativos
        else if !temComFins then
          match fin? with
          | some f => some (.finalidadeVedada f)
          | none => none
        else
          none

/-- Decodifica teto monetário individual (por entidade/concessão) expresso e incondicional na LDO.
    Rejeita tetos mensais/periódicos, tetos globais de orçamento, tetos restritos a setor/entidade
    específicos e cláusulas com ressalvas. -/
def decodificarTetoLdoLrf26 (s : String) : Option Nat :=
  let cs := BrLaw.Texto.stringToChars s
  if !fraseCompletaLrf26Chars cs then none
  else
    let toks := tokensLrf26 s
    let temPeriodicoOuGlobal :=
      toks.any (fun t =>
        t == "mensal" || t == "mensais" || t == "mensalmente" ||
        t == "trimestral" || t == "trimestralmente" ||
        t == "semestral" || t == "semestralmente" ||
        t == "global" || t == "minimo" || t == "minima") ||
      contemSubseqTokens toks ["por", "mes"] ||
      contemSubseqTokens toks ["ao", "mes"] ||
      contemSubseqTokens toks ["total", "global"] ||
      contemSubseqTokens toks ["conjunto", "das", "entidades"] ||
      contemSubseqTokens toks ["totalidade", "das", "entidades"]
    let temTetoNegado :=
      contemSubseqTokens toks ["nao", "se", "limita"] ||
      contemSubseqTokens toks ["sem", "limite"] ||
      contemSubseqTokens toks ["nao", "esta", "limitada"] ||
      contemSubseqTokens toks ["nao", "esta", "limitado"]
    let temEscopoRestrito :=
      (decodificarFinalidadeUnicaLrf26 toks).isSome ||
      contemSubseqTokens toks ["com", "fins", "lucrativos"] ||
      (extrairCnpjUnicoLrf26 s) != (none, false)
    if contemRessalvaOuExcecaoLrf26 toks || temPeriodicoOuGlobal ||
       temTetoNegado || temEscopoRestrito || !contemSinalLdoLrf26 toks then none
    else
      let temTeto :=
        contemSubseqTokens toks ["limite", "maximo"] ||
        contemSubseqTokens toks ["valor", "maximo"] ||
        contemSubseqTokens toks ["teto", "maximo"] ||
        contemSubseqTokens toks ["nao", "podera", "exceder"] ||
        contemSubseqTokens toks ["nao", "podera", "ultrapassar"] ||
        contemSubseqTokens toks ["nao", "poderao", "exceder"] ||
        contemSubseqTokens toks ["nao", "poderao", "ultrapassar"] ||
        contemSubseqTokens toks ["limitada", "a"] ||
        contemSubseqTokens toks ["limitado", "a"] ||
        contemSubseqTokens toks ["limitadas", "a"] ||
        contemSubseqTokens toks ["limitados", "a"] ||
        contemSubseqTokens toks ["limitada", "ao", "valor"] ||
        contemSubseqTokens toks ["limitado", "ao", "valor"] ||
        contemSubseqTokens toks ["ate", "o", "limite"] ||
        contemSubseqTokens toks ["no", "maximo"]
      let temEscopoIndividual :=
        contemSubseqTokens toks ["por", "entidade"] ||
        contemSubseqTokens toks ["por", "beneficiaria"] ||
        contemSubseqTokens toks ["por", "beneficiario"] ||
        contemSubseqTokens toks ["por", "instituicao"] ||
        contemSubseqTokens toks ["por", "associacao"] ||
        contemSubseqTokens toks ["por", "organizacao"] ||
        contemSubseqTokens toks ["por", "concessao"] ||
        contemSubseqTokens toks ["cada", "entidade"] ||
        contemSubseqTokens toks ["cada", "subvencao"] ||
        contemSubseqTokens toks ["cada", "auxilio"] ||
        contemSubseqTokens toks ["cada", "repasse"] ||
        toks.contains "individual"
      if !temTeto || !temEscopoIndividual then none
      else extrairValorUnicoBrlLrf26 (dividirTokensLrf26 s)

private def contemSinalExclusividadeDotacaoLrf26 (toks : List String) : Bool :=
  let temNegacao :=
    contemSubseqTokens toks ["nao", "exclusivamente"] ||
    contemSubseqTokens toks ["nao", "unicamente"] ||
    contemSubseqTokens toks ["nao", "e", "exclusiva"] ||
    contemSubseqTokens toks ["nao", "e", "exclusivo"] ||
    contemSubseqTokens toks ["nao", "se", "destina", "exclusivamente"] ||
    contemSubseqTokens toks ["nao", "restrita"] ||
    contemSubseqTokens toks ["nao", "restrito"] ||
    contemSubseqTokens toks ["nao", "somente"] ||
    contemSubseqTokens toks ["nao", "apenas"]
  if temNegacao then false
  else
    toks.any (fun t => t == "exclusivamente" || t == "unicamente") ||
    contemSubseqTokens toks ["somente", "para"] ||
    contemSubseqTokens toks ["especificamente", "para"] ||
    contemSubseqTokens toks ["beneficiaria", "exclusiva"] ||
    contemSubseqTokens toks ["beneficiario", "exclusivo"] ||
    contemSubseqTokens toks ["restrita", "a"] ||
    contemSubseqTokens toks ["restrito", "a"] ||
    contemSubseqTokens toks ["vedada", "a", "transferencia", "a", "outra"] ||
    contemSubseqTokens toks ["vedado", "o", "repasse", "a", "outra"] ||
    contemSubseqTokens toks ["vedada", "a", "aplicacao", "em", "outra"] ||
    contemSubseqTokens toks ["vedada", "a", "utilizacao", "em", "outra"]

private def contemSinalBeneficiarioExclusivoDotacaoLrf26 (toks : List String) : Bool :=
  contemSubseqTokens toks ["exclusivamente", "a", "associacao"] ||
  contemSubseqTokens toks ["exclusivamente", "ao", "clube"] ||
  contemSubseqTokens toks ["exclusivamente", "a", "entidade"] ||
  contemSubseqTokens toks ["exclusivamente", "ao", "instituto"] ||
  contemSubseqTokens toks ["exclusivamente", "a", "fundacao"] ||
  contemSubseqTokens toks ["exclusivamente", "a", "empresa"] ||
  contemSubseqTokens toks ["exclusivamente", "a", "apae"] ||
  contemSubseqTokens toks ["beneficiaria", "exclusiva"] ||
  contemSubseqTokens toks ["beneficiario", "exclusivo"]

/-- Decodifica `(ano, numero)` da URN canônica `...:YYYY[-MM-DD];NUM`. -/
def decodificarAnoNumeroUrnLrf26 (urn : String) : Option (Nat × Nat) :=
  match (splitCharLrf26 ':' urn).reverse with
  | last :: _ =>
    match splitCharLrf26 ';' last with
    | [dataPart, numPart] =>
      let anoChars := (BrLaw.Texto.stringToChars dataPart).take 4
      match decodificarNatDigitos (String.ofList anoChars) 4 4,
            decodificarNatDigitos numPart 1 8 with
      | some ano, some num => some (ano, num)
      | _, _ => none
    | _ => none
  | [] => none

private def decodificarNumeroLeiBarraAnoLrf26 (tok : String) : Option (Nat × Nat) :=
  let limpo := limparBordaLrf26 tok
  match splitCharLrf26 '/' limpo with
  | [numStr, anoStr] =>
    let numDigs := (BrLaw.Texto.stringToChars numStr).filter (· != '.')
    match decodificarNatDigitos (String.ofList numDigs) 1 8,
          decodificarNatDigitos anoStr 4 4 with
    | some num, some ano =>
      if 1900 ≤ ano && ano ≤ 2100 then some (ano, num) else none
    | _, _ => none
  | _ => none

private def ehCitacaoLeiFederalConhecidaLrf26 (ano num : Nat) : Bool :=
  (ano == 1964 && num == 4320) ||
  (ano == 2000 && num == 101) ||
  (ano == 2014 && num == 13019) ||
  (ano == 1993 && num == 8666) ||
  (ano == 2021 && num == 14133)

/-- Extrai eventual citação expressa a lei municipal (`Lei [Municipal] [nº] N/YYYY`) em um recorte
    de dotação. Retorna:
    - `some none` quando não há citação a lei municipal específica;
    - `some (some (ano, num))` quando há exatamente uma lei municipal citada;
    - `none` quando há 2+ leis municipais distintas citadas (ambíguo: falha fechada). -/
def decodificarCitacaoLeiMunicipalLrf26 (s : String) : Option (Option (Nat × Nat)) :=
  let rawToks := dividirTokensLrf26 s
  let rec go (rest : List String) (leiWin : Nat) (acc : List (Nat × Nat)) :
      Option (Option (Nat × Nat)) :=
    match rest with
    | [] =>
      match acc with
      | [] => some none
      | [par] => some (some par)
      | _ => none
    | tok :: tail =>
      let norm := limparTokenCarreiraLrf tok
      let ehLei := norm == "lei"
      let ehPreench :=
        norm == "municipal" || norm == "ordinaria" || norm == "orcamentaria" ||
        norm == "anual" || norm == "n" || norm == "nº" || norm == "n°" ||
        norm == "no" || norm == "numero"
      let leiWin' :=
        if ehLei then 5
        else if leiWin > 0 && ehPreench then leiWin - 1
        else 0
      if leiWin > 0 then
        match decodificarNumeroLeiBarraAnoLrf26 tok with
        | some (ano, num) =>
          if ehCitacaoLeiFederalConhecidaLrf26 ano num then
            go tail 0 acc
          else
            let acc' := if acc.contains (ano, num) then acc else (ano, num) :: acc
            go tail 0 acc'
        | none => go tail leiWin' acc
      else
        go tail leiWin' acc
  go rawToks 0 []

private def extrairArtigosCitadosCorpoLrf26 (toks : List String) : List Nat :=
  let corpo :=
    match toks with
    | "art" :: _ :: rest | "artigo" :: _ :: rest => rest
    | _ => toks
  let rec go (rest : List String) (acc : List Nat) : List Nat :=
    match rest with
    | [] => acc.reverse
    | "art" :: num :: tail | "artigo" :: num :: tail =>
      match artigoCabecalhoCarreiraLrf num with
      | some n =>
        let acc' := if acc.contains n then acc else n :: acc
        go tail acc'
      | none => go tail acc
    | _ :: tail => go tail acc
  go corpo []

private def vinculaDotacaoAtoLrf26
    (artigo : Nat) (evConcessao evDot : FonteTrecho)
    (csDot : List Char) : Bool :=
  if mesmoRecorteLrf evConcessao evDot then
    evDot.ponteiroJson == "" && evDot.trechoPartes.isEmpty
  else
    let toksDot := tokensLrf26 evDot.trechoExato
    let artsCitados := extrairArtigosCitadosCorpoLrf26 toksDot
    if !artsCitados.isEmpty then
      artsCitados.contains artigo
    else
      let rawDot := tokenizarNormChars csDot
      let cleanDot := tokensLimposChars rawDot
      let citaEstaLei :=
        contemSubseqTokens toksDot ["desta", "lei"] ||
        contemSubseqTokens toksDot ["presente", "lei"]
      vinculaAoArtigoChars artigo evConcessao evDot csDot rawDot cleanDot ||
        (evConcessao.fim ≤ evDot.inicio && citaEstaLei)

/-- Verificador booleano para `subvencao_lrf_art26`.
    Decodifica os fatos da concessão e da norma de referência (LDO ou LOA/crédito)
    diretamente dos recortes de `FonteTrecho`, constrói `AtoSubvencaoLRFArt26` apenas
    com valores decodificados e valida `BrLaw.Regras.violaLrfArt26`. -/
def checkSubvencaoLrfArt26
    (evSancao evData evConcessao : FonteTrecho)
    (evDotacaoAto : Option FonteTrecho)
    (evSancaoRef evDataRef evExercicioRef evNormaRef : FonteTrecho)
    (dataAto dataRef : Dia)
    (artigo : Nat)
    (naturezaDestinacao : BrLaw.Regras.NaturezaDestinacaoLRFArt26)
    (naturezaBeneficiario : BrLaw.Regras.NaturezaBeneficiarioLRFArt26)
    (valorCentavos : Nat)
    (contradicao : BrLaw.Regras.ContradicaoLRFArt26) : Bool :=
  let metaAtoOk :=
    evSancao.papel == "formula_sancao" &&
    evData.papel == "data_norma" &&
    evConcessao.papel == "concessao_subvencao" &&
    evData.tipoFonte == .catalogoSapl &&
    evData.ponteiroJson == "/data" &&
    recorteTextoLrf evSancao &&
    recorteCatalogoLrf evData &&
    mesmaFonteTextoCatalogo evSancao evData &&
    mesmoTexto evSancao evConcessao &&
    evSancao.fim ≤ evConcessao.inicio &&
    ehFormulaSancao evSancao.trechoExato &&
    decodificarDataSancao evData.trechoExato == some dataAto
  let metaRefOk :=
    evSancaoRef.papel == "formula_sancao_referencia" &&
    evDataRef.papel == "data_norma_referencia" &&
    evExercicioRef.papel == "exercicio_referencia" &&
    evDataRef.tipoFonte == .catalogoSapl &&
    evDataRef.ponteiroJson == "/data" &&
    evDataRef.urn != evData.urn &&
    recorteTextoLrf evSancaoRef &&
    recorteCatalogoLrf evDataRef &&
    recorteTextoLrf evExercicioRef &&
    mesmaFonteTextoCatalogo evSancaoRef evDataRef &&
    mesmoTexto evSancaoRef evExercicioRef &&
    mesmoTexto evSancaoRef evNormaRef &&
    evSancaoRef.fim ≤ evNormaRef.inicio &&
    ehFormulaSancao evSancaoRef.trechoExato &&
    decodificarDataSancao evDataRef.trechoExato == some dataRef
  if !metaAtoOk || !metaRefOk then false
  else
    let csConc := BrLaw.Texto.stringToChars evConcessao.trechoExato
    let csRef := BrLaw.Texto.stringToChars evNormaRef.trechoExato
    if !recorteTextoLrfComChars evConcessao csConc ||
       !recorteTextoLrfComChars evNormaRef csRef then false
    else
      match decodificarConcessaoLrfArt26 evConcessao.trechoExato with
      | none => false
      | some conc =>
        if conc.artigo != artigo ||
           conc.natureza != naturezaDestinacao ||
           conc.beneficiario != naturezaBeneficiario ||
           conc.valorCentavos != valorCentavos then false
        else
          let exercicioAto := conc.exercicioExplicito.getD (dataAto / 10000)
          let contraDec? : Option BrLaw.Regras.ContradicaoLRFArt26 :=
            match contradicao with
            | .vedacaoExpressaLdo _ _ _ =>
              if evDotacaoAto.isSome || evNormaRef.papel != "clausula_ldo" then none
              else
                let toksRef := tokensLrf26 evNormaRef.trechoExato
                if !naturezaCompativelLdoLrf26 conc.natureza toksRef then none
                else
                  match decodificarExercicioLdoRefLrf26 evExercicioRef.trechoExato,
                        decodificarVedacaoLdoLrf26 evNormaRef.trechoExato with
                  | some exLdo, some alvoVedado =>
                    let alvoAto? : Option BrLaw.Regras.AlvoVedacaoLdoLRFArt26 :=
                      match alvoVedado with
                      | .entidadeComFinsLucrativos =>
                        if conc.ehComFinsLucrativos then some .entidadeComFinsLucrativos else none
                      | .finalidadeVedada _ =>
                        conc.finalidade.map .finalidadeVedada
                    match alvoAto? with
                    | some alvoAto => some (.vedacaoExpressaLdo exLdo alvoAto alvoVedado)
                    | none => none
                  | _, _ => none
            | .tetoValorLdoExcedido _ _ =>
              if evDotacaoAto.isSome || evNormaRef.papel != "clausula_ldo" ||
                 conc.ehValorPeriodico then none
              else
                let toksRef := tokensLrf26 evNormaRef.trechoExato
                if !naturezaCompativelLdoLrf26 conc.natureza toksRef then none
                else
                  match decodificarExercicioLdoRefLrf26 evExercicioRef.trechoExato,
                        decodificarTetoLdoLrf26 evNormaRef.trechoExato with
                  | some exLdo, some teto =>
                    some (.tetoValorLdoExcedido exLdo teto)
                  | _, _ => none
            | .dotacaoBeneficiarioDivergente _ _ _ _ _ _ =>
              if evNormaRef.papel != "dotacao_orcamento" ||
                 !fraseCompletaLrf26Chars csRef then none
              else
                match evDotacaoAto,
                      decodificarExercicioOrcamentoRefLrf26 evExercicioRef.trechoExato dataRef with
                | some evDot, some (exOrc, ehLoa) =>
                  let csDot := BrLaw.Texto.stringToChars evDot.trechoExato
                  let citOk :=
                    match decodificarCitacaoLeiMunicipalLrf26 evDot.trechoExato with
                    | some none => ehLoa
                    | some (some parCit) => decodificarAnoNumeroUrnLrf26 evDataRef.urn == some parCit
                    | none => false
                  if evDot.papel != "dotacao_citada_ato" ||
                     !mesmoTexto evSancao evDot ||
                     !recorteTextoLrfComChars evDot csDot ||
                     !fraseCompletaLrf26Chars csDot ||
                     !vinculaDotacaoAtoLrf26 conc.artigo evConcessao evDot csDot ||
                     !citOk then none
                  else
                    let toksRef := tokensLrf26 evNormaRef.trechoExato
                    let exclusiva := contemSinalExclusividadeDotacaoLrf26 toksRef
                    let (raizOrc?, multiOrc) := extrairCnpjUnicoLrf26 evNormaRef.trechoExato
                    if !exclusiva || multiOrc then none
                    else
                      match decodificarChaveDotacaoLrf26 evDot.trechoExato,
                            decodificarChaveDotacaoLrf26 evNormaRef.trechoExato,
                            conc.raizCnpj,
                            raizOrc? with
                      | some chaveAto, some chaveOrc, some raizAto, some raizOrc =>
                        some (.dotacaoBeneficiarioDivergente
                          exOrc chaveAto chaveOrc raizAto raizOrc exclusiva)
                      | _, _, _, _ => none
                | _, _ => none
            | .dotacaoFinalidadeDivergente _ _ _ _ _ _ =>
              if evNormaRef.papel != "dotacao_orcamento" ||
                 !fraseCompletaLrf26Chars csRef then none
              else
                match evDotacaoAto,
                      decodificarExercicioOrcamentoRefLrf26 evExercicioRef.trechoExato dataRef with
                | some evDot, some (exOrc, ehLoa) =>
                  let csDot := BrLaw.Texto.stringToChars evDot.trechoExato
                  let citOk :=
                    match decodificarCitacaoLeiMunicipalLrf26 evDot.trechoExato with
                    | some none => ehLoa
                    | some (some parCit) => decodificarAnoNumeroUrnLrf26 evDataRef.urn == some parCit
                    | none => false
                  if evDot.papel != "dotacao_citada_ato" ||
                     !mesmoTexto evSancao evDot ||
                     !recorteTextoLrfComChars evDot csDot ||
                     !fraseCompletaLrf26Chars csDot ||
                     !vinculaDotacaoAtoLrf26 conc.artigo evConcessao evDot csDot ||
                     !citOk then none
                  else
                    let toksRef := tokensLrf26 evNormaRef.trechoExato
                    let exclusiva := contemSinalExclusividadeDotacaoLrf26 toksRef
                    let temBeneficiarioExclusivo :=
                      (extrairCnpjUnicoLrf26 evNormaRef.trechoExato) != (none, false) ||
                      contemSinalBeneficiarioExclusivoDotacaoLrf26 toksRef
                    if !exclusiva || temBeneficiarioExclusivo then none
                    else
                      match decodificarChaveDotacaoLrf26 evDot.trechoExato,
                            decodificarChaveDotacaoLrf26 evNormaRef.trechoExato,
                            conc.finalidade,
                            decodificarFinalidadeUnicaLrf26 toksRef with
                      | some chaveAto, some chaveOrc, some finAto, some finOrc =>
                        some (.dotacaoFinalidadeDivergente
                          exOrc chaveAto chaveOrc finAto finOrc exclusiva)
                      | _, _, _, _ => none
                | _, _ => none
          match contraDec? with
          | none => false
          | some contraDec =>
            let ato : BrLaw.Regras.AtoSubvencaoLRFArt26 :=
              { dataSancao := dataAto
                dataReferencia := dataRef
                exercicio := exercicioAto
                natureza := conc.natureza
                beneficiario := conc.beneficiario
                autorizacao := .leiEspecificaComIdentificacao
                excecao := .nenhuma
                valorCentavos := conc.valorCentavos
                contradicao := contraDec }
            contraDec == contradicao && BrLaw.Regras.violaLrfArt26 ato

/-- Evidência verificada pelo kernel para `subvencao_lrf_art26`. -/
def SubvencaoLrfArt26Confere
    (evSancao evData evConcessao : FonteTrecho)
    (evDotacaoAto : Option FonteTrecho)
    (evSancaoRef evDataRef evExercicioRef evNormaRef : FonteTrecho)
    (dataAto dataRef : Dia)
    (artigo : Nat)
    (naturezaDestinacao : BrLaw.Regras.NaturezaDestinacaoLRFArt26)
    (naturezaBeneficiario : BrLaw.Regras.NaturezaBeneficiarioLRFArt26)
    (valorCentavos : Nat)
    (contradicao : BrLaw.Regras.ContradicaoLRFArt26) : Prop :=
  checkSubvencaoLrfArt26
    evSancao evData evConcessao evDotacaoAto
    evSancaoRef evDataRef evExercicioRef evNormaRef
    dataAto dataRef artigo naturezaDestinacao naturezaBeneficiario
    valorCentavos contradicao = true

instance
    (evSancao evData evConcessao : FonteTrecho)
    (evDotacaoAto : Option FonteTrecho)
    (evSancaoRef evDataRef evExercicioRef evNormaRef : FonteTrecho)
    (dataAto dataRef : Dia)
    (artigo : Nat)
    (naturezaDestinacao : BrLaw.Regras.NaturezaDestinacaoLRFArt26)
    (naturezaBeneficiario : BrLaw.Regras.NaturezaBeneficiarioLRFArt26)
    (valorCentavos : Nat)
    (contradicao : BrLaw.Regras.ContradicaoLRFArt26) :
    Decidable (SubvencaoLrfArt26Confere
      evSancao evData evConcessao evDotacaoAto
      evSancaoRef evDataRef evExercicioRef evNormaRef
      dataAto dataRef artigo naturezaDestinacao naturezaBeneficiario
      valorCentavos contradicao) :=
  inferInstanceAs (Decidable (_ = true))

end BrLaw.Evidencia
