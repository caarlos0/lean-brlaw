import BrLaw.Evidencia.Estrutura
import BrLaw.Regras.Remissoes

namespace BrLaw.Evidencia

/-! ## Decodificadores de datas ISO, números e identidade normativa -/

/-- Decodifica estritamente uma data ISO `YYYY-MM-DD` com validação de calendário gregoriano. -/
def decodificarIsoData (s : String) : Option Dia :=
  match BrLaw.Texto.stringToChars s with
  | [y1, y2, y3, y4, '-', m1, m2, '-', d1, d2] =>
    match decodificarNatDigitos (String.ofList [y1, y2, y3, y4]) 4 4,
          decodificarNatDigitos (String.ofList [m1, m2]) 2 2,
          decodificarNatDigitos (String.ofList [d1, d2]) 2 2 with
    | some ano, some mes, some dia =>
      if ano ≥ 1000 && BrLaw.Texto.dataValida dia mes ano then
        some (ano * 10000 + mes * 100 + dia)
      else none
    | _, _, _ => none
  | _ => none

/-- Decodifica número de norma com separador de milhar opcional (`12`, `012`, `4.351`). -/
def decodificarNumeroNorma (s : String) : Option Nat :=
  let cs := BrLaw.Texto.stringToChars s
  if cs.isEmpty then none
  else
    let rec splitDots (xs cur : List Char) (acc : List (List Char)) : List (List Char) :=
      match xs with
      | [] => (cur.reverse :: acc).reverse
      | '.' :: rest => splitDots rest [] (cur.reverse :: acc)
      | c :: rest => splitDots rest (c :: cur) acc
    let parts := splitDots cs [] []
    match parts with
    | [only] => decodificarNatDigitos (String.ofList only) 1 6
    | first :: rest =>
      if first.length < 1 || first.length > 3 then none
      else if rest.any (fun p => p.length != 3) then none
      else
        let flat := first ++ rest.flatten
        decodificarNatDigitos (String.ofList flat) 1 6
    | [] => none

/-- Normaliza ano de 2 ou 4 dígitos (pivô 50: `>= 50` -> 1900+, `< 50` -> 2000+). -/
def normalizarAnoCurto (s : String) : Option Nat :=
  let n := (BrLaw.Texto.stringToChars s).length
  if n == 4 then decodificarNatDigitos s 4 4
  else if n == 2 then
    match decodificarNatDigitos s 2 2 with
    | some y => some (if y ≥ 50 then 1900 + y else 2000 + y)
    | none => none
  else none

/-- Espécie normativa municipal canônica. -/
inductive TipoNormaSigla where
  | lo
  | lc
  | lom
  | elo
  | dec
  | res
  | dl
deriving Repr, DecidableEq

def TipoNormaSigla.deString (s : String) : Option TipoNormaSigla :=
  match normalizarAscii s with
  | "lo" | "lei" | "lei ordinaria" | "lei municipal" => some .lo
  | "lc" | "lei complementar" => some .lc
  | "lom" | "lei organica" => some .lom
  | "elo" | "emenda a lei organica" => some .elo
  | "dec" | "decreto" => some .dec
  | "res" | "resolucao" => some .res
  | "dl" | "decreto legislativo" => some .dl
  | _ => none

def TipoNormaSigla.paraSigla : TipoNormaSigla → String
  | .lo => "LO"
  | .lc => "LC"
  | .lom => "LOM"
  | .elo => "ELO"
  | .dec => "DEC"
  | .res => "RES"
  | .dl => "DL"

/-- Mapeia a espécie normativa canônica do catálogo para a hierarquia configurada
    (`LO < LC < LOM/ELO`). Espécies fora desta escada (`DEC`, `RES`, `DL`) falham fechado. -/
def TipoNormaSigla.hierarquia? : TipoNormaSigla → Option BrLaw.Regras.Hierarquia
  | .lo => some .leiOrdinaria
  | .lc => some .leiComplementar
  | .lom => some .leiOrganica
  | .elo => some .leiOrganica
  | .dec | .res | .dl => none

/-- Chave normalizada de uma norma (`tipo_sigla`, `numero` como `Nat`, `ano`). -/
structure ChaveNorma where
  tipo : TipoNormaSigla
  numero : Nat
  ano : Nat
deriving Repr, DecidableEq

/-- Citação normativa decodificada de um trecho textual exato. -/
structure CitacaoNorma where
  alvo : ChaveNorma
  artigo : Desig
  paragrafo : Desig
  dataEscrita : Option Dia
deriving Repr, DecidableEq

/-- Origem textual de uma declaração de revogação. -/
inductive OrigemRevogacao where
  | clausulaOperativa
  | cabecalhoConsolidado
deriving Repr, DecidableEq

/-- Cláusula de revogação ou cabeçalho consolidado decodificado de um trecho exato. -/
structure EventoRevogacaoDecodificado where
  alvo : ChaveNorma
  artigo : Desig
  dataEscrita : Option Dia
  origem : OrigemRevogacao
  ementaCitada : Option (List Tok) := none
deriving Repr, DecidableEq

/-! ## Parsers estritos de citações, revogações, cabeçalhos e artigos -/

private def sufixoLetra (c : Char) : Option Nat :=
  let a := charAsciiMinuscula c
  if 'a' ≤ a && a ≤ 'z' then some (a.toNat - 'a'.toNat + 1) else none

private def pularVirgula : List Tok → List Tok
  | .sym ',' :: rest => rest
  | ts => ts

private def pularPonto : List Tok → List Tok
  | .sym '.' :: rest => rest
  | ts => ts

private def pularOrdinal : List Tok → List Tok
  | .sym 'º' :: rest => rest
  | .sym '°' :: rest => rest
  | .word "o" :: rest => rest
  | ts => ts

private def consumirSufixoLetra : List Tok → Nat × List Tok
  | .sym '-' :: .word w :: rest =>
    match BrLaw.Texto.stringToChars w with
    | [c] =>
      match sufixoLetra c with
      | some suf => (suf, rest)
      | none => (0, .sym '-' :: .word w :: rest)
    | _ => (0, .sym '-' :: .word w :: rest)
  | ts => (0, ts)

private def consumirParagrafo : List Tok → Option (Desig × List Tok)
  | .word "paragrafo" :: .word "unico" :: rest => some (1, rest)
  | .sym '§' :: .num nStr :: rest =>
    match decodificarNatDigitos nStr 1 3 with
    | none => none
    | some n =>
      if n == 0 then none
      else
        let rest1 := pularOrdinal rest
        let (suf, rest2) := consumirSufixoLetra rest1
        some (n * 100 + suf, rest2)
  | _ => none

private def consumirArtigo : List Tok → Option (Desig × List Tok)
  | .word w :: rest =>
    if w == "art" || w == "artigo" then
      let rest0 := pularPonto rest
      match rest0 with
      | .num nStr :: rest1 =>
        match decodificarNatDigitos nStr 1 4 with
        | none => none
        | some n =>
          if n == 0 then none
          else
            let rest2 := pularOrdinal rest1
            let (suf, rest3) := consumirSufixoLetra rest2
            some (n * 100 + suf, rest3)
      | _ => none
    else none
  | _ => none

private def consumirPreposicaoDoDa : List Tok → Option (List Tok)
  | .word "da" :: rest => some rest
  | .word "do" :: rest => some rest
  | _ => none

private def consumirTipoLei : List Tok → Option (TipoNormaSigla × List Tok)
  | .word "emenda" :: .word "a" :: .word "lei" :: .word "organica" :: .word "municipal" :: rest =>
    some (.elo, rest)
  | .word "emenda" :: .word "a" :: .word "lei" :: .word "organica" :: rest => some (.elo, rest)
  | .word "lei" :: .word "complementar" :: .word "municipal" :: rest => some (.lc, rest)
  | .word "lei" :: .word "complementar" :: rest => some (.lc, rest)
  | .word "lei" :: .word "organica" :: .word "municipal" :: rest => some (.lom, rest)
  | .word "lei" :: .word "organica" :: rest => some (.lom, rest)
  | .word "lei" :: .word "municipal" :: rest => some (.lo, rest)
  | .word "lei" :: .word "ordinaria" :: rest => some (.lo, rest)
  | .word "lei" :: rest => some (.lo, rest)
  | _ => none

private def pularPrefixoNumero : List Tok → List Tok
  | .word "n" :: rest =>
    let rest1 := pularPonto rest
    let rest2 := pularOrdinal rest1
    pularPonto rest2
  | .word "no" :: rest => pularPonto rest
  | ts => ts

private def consumirAnoOuData : List Tok → Option (Nat × Option Dia × List Tok)
  | .sym '/' :: .num yStr :: rest =>
    match normalizarAnoCurto yStr with
    | some ano => some (ano, none, rest)
    | none => none
  | ts =>
    let ts1 := pularVirgula ts
    match ts1 with
    | .word "de" :: .num diaStr :: rest1 =>
      let rest2 := pularOrdinal rest1
      match rest2 with
      | .word "de" :: .word mesStr :: .word "de" :: .num anoStr :: rest3 =>
        match decodificarNatDigitos diaStr 1 2, decodificarMesPt mesStr, decodificarNatDigitos anoStr 4 4 with
        | some dia, some mes, some ano =>
          if ano ≥ 1 && BrLaw.Texto.dataValida dia mes ano then
            some (ano, some (ano * 10000 + mes * 100 + dia), rest3)
          else none
        | _, _, _ => none
      | _ => none
    | _ => none

private def consumirRefLei (ts : List Tok) : Option (ChaveNorma × Option Dia × List Tok) :=
  match consumirTipoLei ts with
  | none => none
  | some (tipo, rest1) =>
    let rest2 := pularPrefixoNumero rest1
    match rest2 with
    | .num numStr :: rest3 =>
      match decodificarNumeroNorma numStr with
      | none => none
      | some numero =>
        match consumirAnoOuData rest3 with
        | none => none
        | some (ano, dataEsc, rest4) =>
          some ({ tipo := tipo, numero := numero, ano := ano }, dataEsc, rest4)
    | _ => none

/-- Decodifica estritamente uma citação normativa completa (sem ignorar texto excedente). -/
def decodificarCitacao (s : String) : Option CitacaoNorma :=
  let ts0 := tokenizarTexto s
  let (temParAntes, parAntes, ts1) :=
    match consumirParagrafo ts0 with
    | some (p, rest) =>
      match consumirPreposicaoDoDa (pularVirgula rest) with
      | some rest2 => (true, p, rest2)
      | none => (false, 0, ts0)
    | none => (false, 0, ts0)
  let (art, parFinal, ts2) :=
    match consumirArtigo ts1 with
    | some (a, rest) =>
      let rest1 := pularVirgula rest
      let (parOk, parDep, rest2) :=
        match consumirParagrafo rest1 with
        | some (p2, r2) =>
          if !temParAntes then (true, p2, pularVirgula r2)
          else (false, 0, [])
        | none => (true, parAntes, rest1)
      if !parOk then (0, 0, [])
      else
        match consumirPreposicaoDoDa rest2 with
        | some rest3 => (a, parDep, rest3)
        | none => (0, 0, [])
    | none =>
      if temParAntes then (0, 0, []) else (0, 0, ts1)
  match consumirRefLei ts2 with
  | some (chave, dataEsc, []) =>
    some { alvo := chave, artigo := art, paragrafo := parFinal, dataEscrita := dataEsc }
  | _ => none

private def consumirVerboRevogacao : List Tok → Option (List Tok)
  | .word "fica" :: .word w :: rest =>
    if w == "revogada" || w == "revogado" || w == "revogadas" || w == "revogados" then some rest else none
  | .word "ficam" :: .word w :: rest =>
    if w == "revogadas" || w == "revogados" || w == "revogada" || w == "revogado" then some rest else none
  | .word w :: .sym '-' :: .word "se" :: rest =>
    if w == "revoga" || w == "revogam" || w == "revogando" then some rest else none
  | .word "revoga" :: rest => some rest
  | _ => none

private def consumirDisposicoesContrarioEspecialmente : List Tok → Option (List Tok)
  | .word w :: rest =>
    let rest1 :=
      if w == "revogando" then
        match rest with
        | .sym '-' :: .word "se" :: r => r
        | r => r
      else rest
    if w == "revogada" || w == "revogadas" || w == "revogando" then
      match rest1 with
      | .word "as" :: .word "disposicoes" :: .word "em" :: .word "contrario" :: rest2 =>
        match pularVirgula rest2 with
        | .word "especialmente" :: rest3 => some rest3
        | .word "em" :: .word "especial" :: rest3 => some rest3
        | _ => none
      | _ => none
    else none
  | _ => none

private def consumirModificadorIntegral : List Tok → Option (List Tok)
  | .word "na" :: .word "integra" :: r => some r
  | .word "integralmente" :: r => some r
  | .word "em" :: .word "seu" :: .word "inteiro" :: .word "teor" :: r => some r
  | .word "em" :: .word "sua" :: .word "totalidade" :: r => some r
  | .word "totalmente" :: r => some r
  | _ => none

private def pularModificadorIntegral (ts : List Tok) : List Tok :=
  match ts with
  | .sym ',' :: ts1 =>
    match consumirModificadorIntegral ts1 with
    | some ts2 => pularVirgula ts2
    | none => ts
  | _ =>
    match consumirModificadorIntegral ts with
    | some ts2 => pularVirgula ts2
    | none => ts

private def pularArtigoDefinido : List Tok → List Tok
  | .word "a" :: rest => rest
  | .word "o" :: rest => rest
  | ts => ts

private def fimClausulaOperativa : List Tok → Bool
  | [.sym '.'] => true
  | _ => false

private def consumirDataPorExtenso : List Tok → Option (Dia × List Tok)
  | .num diaStr :: rest1 =>
    let rest2 := pularOrdinal rest1
    match rest2 with
    | .word "de" :: .word mesStr :: .word "de" :: .num anoStr :: rest3 =>
      match decodificarNatDigitos diaStr 1 2, decodificarMesPt mesStr, decodificarNatDigitos anoStr 4 4 with
      | some dia, some mes, some ano =>
        if ano ≥ 1 && BrLaw.Texto.dataValida dia mes ano then
          some (ano * 10000 + mes * 100 + dia, rest3)
        else none
      | _, _, _ => none
    | _ => none
  | _ => none

private def consumirPreambuloVigencia (ts : List Tok) : Option (List Tok) :=
  let restSujeito? :=
    match ts with
    | .word "esta" :: .word "lei" :: .word "complementar" :: r => some r
    | .word "esta" :: .word "lei" :: .word "municipal" :: r => some r
    | .word "esta" :: .word "lei" :: .word "ordinaria" :: r => some r
    | .word "esta" :: .word "lei" :: r => some r
    | _ => none
  match restSujeito? with
  | none => none
  | some rest1 =>
    let restVerbo? :=
      match rest1 with
      | .word "entra" :: .word "em" :: .word "vigor" :: r => some r
      | .word "entrara" :: .word "em" :: .word "vigor" :: r => some r
      | _ => none
    match restVerbo? with
    | none => none
    | some rest2 =>
      let rest3 := pularVirgula rest2
      let restMarco? :=
        match rest3 with
        | .word "na" :: .word "data" :: .word "de" :: .word "sua" :: .word "publicacao" :: r => some r
        | .word "na" :: .word "data" :: .word "da" :: .word "sua" :: .word "publicacao" :: r => some r
        | .word "no" :: .word "dia" :: r =>
          match consumirDataPorExtenso r with
          | some (_, r2) => some r2
          | none => none
        | .word "a" :: .word "partir" :: .word "de" :: r =>
          match consumirDataPorExtenso r with
          | some (_, r2) => some r2
          | none => none
        | .word "em" :: r =>
          match consumirDataPorExtenso r with
          | some (_, r2) => some r2
          | none => none
        | _ => none
      match restMarco? with
      | some (.sym ',' :: r) => some r
      | _ => none

private def consumirAtribuicaoAlteracoes : List Tok → Bool
  | .sym ',' :: .word "com" :: .word "as" :: .word "alteracoes" :: .word "introduzidas" :: .word "a" :: .word "partir" :: rest =>
    match consumirPreposicaoDoDa rest with
    | some rest1 =>
      match consumirRefLei rest1 with
      | some (_, _, tail) => fimClausulaOperativa tail
      | none => false
    | none => false
  | _ => false

private def extrairEmentaAteFim : List Tok → List Tok → Option (List Tok)
  | [], _ => none
  | [.sym '.'], acc =>
    let ementa := acc.reverse
    if ementa.isEmpty then none else some ementa
  | .sym ';' :: _, _ => none
  | t :: more, acc =>
    if consumirAtribuicaoAlteracoes (t :: more) then
      let ementa := acc.reverse
      if ementa.isEmpty then none else some ementa
    else
      extrairEmentaAteFim more (t :: acc)

private def consumirCaudaEmentaAtribuicao : List Tok → Option (List Tok)
  | .sym ',' :: .word "que" :: rest => extrairEmentaAteFim rest []
  | _ => none

private def fimClausulaRevogacaoNorma : List Tok → Bool
  | [.sym '.'] => true
  | [.word "e", .word "alteracoes", .word "posteriores", .sym '.'] => true
  | [.sym ',', .word "e", .word "alteracoes", .word "posteriores", .sym '.'] => true
  | [.word "e", .word "suas", .word "alteracoes", .word "posteriores", .sym '.'] => true
  | [.sym ',', .word "e", .word "suas", .word "alteracoes", .word "posteriores", .sym '.'] => true
  | [.word "e", .word "suas", .word "alteracoes", .sym '.'] => true
  | [.sym ',', .word "e", .word "suas", .word "alteracoes", .sym '.'] => true
  | [.word "e", .word "alteracoes", .sym '.'] => true
  | [.sym ',', .word "e", .word "alteracoes", .sym '.'] => true
  | [.sym ',', .word "e", .word "demais", .word "disposicoes", .word "em", .word "contrario", .sym '.'] => true
  | [.word "e", .word "demais", .word "disposicoes", .word "em", .word "contrario", .sym '.'] => true
  | [.sym ',', .word "e", .word "as", .word "demais", .word "disposicoes", .word "em", .word "contrario", .sym '.'] => true
  | [.word "e", .word "as", .word "demais", .word "disposicoes", .word "em", .word "contrario", .sym '.'] => true
  | _ => false

private def consumirListaAlvosNormaAux :
    Nat → List Tok → List EventoRevogacaoDecodificado → Option (List EventoRevogacaoDecodificado)
  | 0, _, _ => none
  | fuel + 1, tail, acc =>
    if fimClausulaRevogacaoNorma tail then
      some acc.reverse
    else
      let sepRest? :=
        match tail with
        | .sym ',' :: .word "e" :: r => some r
        | .sym ',' :: r => some r
        | .word "e" :: r => some r
        | _ => none
      match sepRest? with
      | none => none
      | some rest1 =>
        let restNorm := pularArtigoDefinido (pularModificadorIntegral rest1)
        match consumirRefLei restNorm with
        | some (chave, dataEsc, tail2) =>
          let ev : EventoRevogacaoDecodificado := {
            alvo := chave
            artigo := 0
            dataEscrita := dataEsc
            origem := .clausulaOperativa
          }
          consumirListaAlvosNormaAux fuel tail2 (ev :: acc)
        | none => none

/-- Decodifica estritamente uma cláusula operativa de revogação integral de uma ou mais normas.
    Aceita preâmbulo fechado de vigência (`Esta Lei entra/entrará em vigor ...`), lista explícita
    de normas com sufixo fechado (`e alterações posteriores.` / `, e demais disposições em contrário.`)
    ou aposto de ementa (`..., que <ementa> [, com as alterações introduzidas a partir da <norma>].`),
    falhando fechado diante de qualquer ressalva, qualificador parcial ou restrição por dispositivo. -/
def decodificarClausulaRevogacaoNormas (s : String) : Option (List EventoRevogacaoDecodificado) :=
  let ts0 := tokenizarTexto s
  let tsAposPreambulo :=
    match consumirPreambuloVigencia ts0 with
    | some r => r
    | none => ts0
  let restAlvos? :=
    match consumirVerboRevogacao tsAposPreambulo with
    | some r => some r
    | none => consumirDisposicoesContrarioEspecialmente tsAposPreambulo
  match restAlvos? with
  | none => none
  | some rest1 =>
    let restNorm := pularArtigoDefinido (pularModificadorIntegral rest1)
    match consumirRefLei restNorm with
    | none => none
    | some (chave, dataEsc, tail1) =>
      match tail1 with
      | .sym ',' :: .word "que" :: _ =>
        match consumirCaudaEmentaAtribuicao tail1 with
        | some emToks =>
          some [{
            alvo := chave
            artigo := 0
            dataEscrita := dataEsc
            origem := .clausulaOperativa
            ementaCitada := some emToks
          }]
        | none => none
      | _ =>
        let ev1 : EventoRevogacaoDecodificado := {
          alvo := chave
          artigo := 0
          dataEscrita := dataEsc
          origem := .clausulaOperativa
        }
        consumirListaAlvosNormaAux (tail1.length + 1) tail1 [ev1]

/-- Decodifica estritamente uma cláusula operativa de revogação (norma integral ou artigo).
    Exige ponto final explícito (`.`) para garantir que a cláusula não foi truncada nem
    seguida por ressalva após `;`, e falha fechado diante de prefixos ou qualificadores. -/
def decodificarClausulaRevogacao (s : String) : Option EventoRevogacaoDecodificado :=
  let ts0 := tokenizarTexto s
  -- Primeiro tenta revogação de artigo específico
  match consumirVerboRevogacao ts0 with
  | some rest1 =>
    let restArt := pularArtigoDefinido rest1
    match consumirArtigo restArt with
    | some (art, rest2) =>
      match consumirPreposicaoDoDa (pularVirgula rest2) with
      | some rest3 =>
        match consumirRefLei rest3 with
        | some (chave, dataEsc, tail) =>
          if fimClausulaOperativa tail then
            some { alvo := chave, artigo := art, dataEscrita := dataEsc, origem := .clausulaOperativa }
          else none
        | none => none
      | none => none
    | none =>
      -- Revogação integral de norma
      let restNorm := pularArtigoDefinido (pularModificadorIntegral rest1)
      match consumirRefLei restNorm with
      | some (chave, dataEsc, tail) =>
        if fimClausulaOperativa tail then
          some { alvo := chave, artigo := 0, dataEscrita := dataEsc, origem := .clausulaOperativa }
        else none
      | none => none
  | none =>
    match consumirDisposicoesContrarioEspecialmente ts0 with
    | some rest1 =>
      let restNorm := pularArtigoDefinido (pularModificadorIntegral rest1)
      match consumirRefLei restNorm with
      | some (chave, dataEsc, tail) =>
        if fimClausulaOperativa tail then
          some { alvo := chave, artigo := 0, dataEscrita := dataEsc, origem := .clausulaOperativa }
        else none
      | none => none
    | none => none

/-- Decodifica separadamente um cabeçalho consolidado parentetizado:
    `(Revogada pela Lei Complementar nº 12/2001)`. Rejeita cabeçalhos truncados. -/
def decodificarCabecalhoRevogacao (s : String) : Option EventoRevogacaoDecodificado :=
  match tokenizarTexto s with
  | .sym '(' :: .word rev :: .word prep :: rest =>
    if (rev == "revogada" || rev == "revogado") && (prep == "pela" || prep == "pelo") then
      match consumirRefLei rest with
      | some (chave, dataEsc, [.sym ')']) =>
        some { alvo := chave, artigo := 0, dataEscrita := dataEsc, origem := .cabecalhoConsolidado }
      | _ => none
    else none
  | _ => none

/-- Decodifica cláusula de emenda de artigo (`altera / dá nova redação ao art. X da Lei Y`),
    para distinguir emendas que preservam o artigo de cláusulas de revogação. -/
def decodificarClausulaEmenda (s : String) : Option (ChaveNorma × Desig) :=
  let ts0 := tokenizarTexto s
  let rest? :=
    match ts0 with
    | .word "altera" :: r | .word "alteram" :: r | .word "modifica" :: r | .word "modificam" :: r =>
      some (pularArtigoDefinido r)
    | .word "da" :: .word "nova" :: .word "redacao" :: .word "ao" :: r => some r
    | .word "da" :: .word "nova" :: .word "redacao" :: .word "a" :: r => some (pularArtigoDefinido r)
    | _ => none
  match rest? with
  | some r1 =>
    match consumirArtigo r1 with
    | some (art, r2) =>
      match consumirPreposicaoDoDa (pularVirgula r2) with
      | some r3 =>
        match consumirRefLei r3 with
        | some (chave, _, []) => some (chave, art)
        | _ => none
      | none => none
    | none => none
  | none => none

/-- Cláusula operativa de revogação ou alteração decodificada para checagem de hierarquia normativa. -/
structure ClausulaHierarquiaDecodificada where
  operacao : BrLaw.Regras.OpNormativa
  alvo : ChaveNorma
  artigo : Desig
  paragrafo : Desig
  dataEscrita : Option Dia
deriving Repr, DecidableEq

private def consumirPreposicaoAcrescimoLei : List Tok → Option (List Tok)
  | .word "da" :: rest => some rest
  | .word "do" :: rest => some rest
  | .word "na" :: rest => some rest
  | .word "no" :: rest => some rest
  | .word "a" :: rest => some rest
  | .word "ao" :: rest => some rest
  | _ => none

private def consumirVerboAlteracao : List Tok → Option (List Tok)
  | .word "fica" :: .word w :: rest =>
    if w == "alterada" || w == "alterado" || w == "alteradas" || w == "alterados" ||
       w == "modificada" || w == "modificado" || w == "modificadas" || w == "modificados" then
      some rest
    else none
  | .word "ficam" :: .word w :: rest =>
    if w == "alteradas" || w == "alterados" || w == "alterada" || w == "alterado" ||
       w == "modificadas" || w == "modificados" || w == "modificada" || w == "modificado" then
      some rest
    else none
  | .word w :: .sym '-' :: .word "se" :: rest =>
    if w == "altera" || w == "alteram" || w == "modifica" || w == "modificam" then
      some rest
    else none
  | .word "altera" :: rest | .word "alteram" :: rest | .word "modifica" :: rest | .word "modificam" :: rest =>
    some rest
  | .word v :: .word "nova" :: .word "redacao" :: .word "ao" :: rest =>
    if v == "da" || v == "dao" then some rest else none
  | .word v :: .word "nova" :: .word "redacao" :: .word "a" :: rest =>
    if v == "da" || v == "dao" then some rest else none
  | _ => none

private def consumirVerboAcrescimo : List Tok → Option (List Tok)
  | .word "fica" :: .word w :: rest =>
    if w == "acrescentado" || w == "acrescentada" || w == "acrescentados" || w == "acrescentadas" then
      some rest
    else none
  | .word "ficam" :: .word w :: rest =>
    if w == "acrescentados" || w == "acrescentadas" || w == "acrescentado" || w == "acrescentada" then
      some rest
    else none
  | .word w :: .sym '-' :: .word "se" :: rest =>
    if w == "acrescenta" || w == "acrescentam" then some rest else none
  | .word "acrescenta" :: rest | .word "acrescentam" :: rest => some rest
  | _ => none

private def fimPassaAVigorar : List Tok → Bool
  | ts =>
    match ts with
    | .word v :: .word "a" :: .word inf :: rest =>
      if (v == "passa" || v == "passam") && (inf == "vigorar" || inf == "ter") then
        let rest1 :=
          match rest with
          | .word "com" :: r => r
          | r => r
        match rest1 with
        | .word "a" :: .word "seguinte" :: .word "redacao" :: [.sym ':'] => true
        | .word "a" :: .word "seguinte" :: .word "alteracao" :: [.sym ':'] => true
        | _ => false
      else false
    | _ => false

private def fimClausulaAlteracao : List Tok → Bool
  | [.sym '.'] => true
  | [.sym ':'] => true
  | ts =>
    let ts1 := pularVirgula ts
    let ts2 :=
      match ts1 with
      | .word "que" :: r => r
      | r => r
    fimPassaAVigorar ts2

private def consumirDispositivoAlvo
    (consumirPrepArt : List Tok → Option (List Tok))
    (consumirPrepLei : List Tok → Option (List Tok))
    (ts : List Tok) : Option (ChaveNorma × Desig × Desig × Option Dia × List Tok) :=
  let ts0 := pularArtigoDefinido ts
  match consumirParagrafo ts0 with
  | some (par, r1) =>
    match consumirPrepArt (pularVirgula r1) with
    | some r2 =>
      match consumirArtigo r2 with
      | some (art, r3) =>
        match consumirPreposicaoDoDa (pularVirgula r3) with
        | some r4 =>
          match consumirRefLei r4 with
          | some (chave, dataEsc, tail) => some (chave, art, par, dataEsc, tail)
          | none => none
        | none => none
      | none => none
    | none => none
  | none =>
    match consumirArtigo ts0 with
    | some (art, r1) =>
      let r1' := pularVirgula r1
      let (par, r2) :=
        match consumirParagrafo r1' with
        | some (p, rPar) => (p, pularVirgula rPar)
        | none => (0, r1')
      match consumirPrepLei r2 with
      | some r3 =>
        match consumirRefLei r3 with
        | some (chave, dataEsc, tail) => some (chave, art, par, dataEsc, tail)
        | none => none
      | none => none
    | none => none

private def consumirAlvoOperativo (ts : List Tok) :
    Option (ChaveNorma × Desig × Desig × Option Dia × List Tok) :=
  match consumirDispositivoAlvo consumirPreposicaoDoDa consumirPreposicaoDoDa ts with
  | some res => some res
  | none =>
    match consumirRefLei (pularArtigoDefinido ts) with
    | some (chave, dataEsc, tail) => some (chave, 0, 0, dataEsc, tail)
    | none => none

/-- Decodifica estritamente uma cláusula operativa de revogação ou alteração normativa para
    checagem de hierarquia normativa. Rejeita menções passivas (`pela Lei ...`), trechos
    citados/negados, cláusulas truncadas sem pontuação terminal (`.` ou `:`) e caudas não
    operativas ou condicionais. -/
def decodificarClausulaHierarquia (s : String) : Option ClausulaHierarquiaDecodificada :=
  match decodificarClausulaRevogacao s with
  | some evRev =>
    if evRev.origem == .clausulaOperativa then
      some {
        operacao := .revoga
        alvo := evRev.alvo
        artigo := evRev.artigo
        paragrafo := 0
        dataEscrita := evRev.dataEscrita
      }
    else none
  | none =>
    let ts0 := tokenizarTexto s
    -- Revogação operativa de parágrafo/artigo
    match consumirVerboRevogacao ts0 with
    | some r1 =>
      match consumirDispositivoAlvo consumirPreposicaoDoDa consumirPreposicaoDoDa r1 with
      | some (chave, art, par, dataEsc, tail) =>
        if fimClausulaOperativa tail then
          some { operacao := .revoga, alvo := chave, artigo := art, paragrafo := par, dataEscrita := dataEsc }
        else none
      | none => none
    | none =>
      -- Alteração operativa por verbo direto (norma inteira, artigo ou parágrafo)
      match consumirVerboAlteracao ts0 with
      | some r1 =>
        match consumirAlvoOperativo r1 with
        | some (chave, art, par, dataEsc, tail) =>
          if fimClausulaAlteracao tail then
            some { operacao := .altera, alvo := chave, artigo := art, paragrafo := par, dataEscrita := dataEsc }
          else none
        | none => none
      | none =>
        -- Acréscimo operativo de dispositivo (`acrescenta o art. X à Lei ...` / `§ Y ao art. X da Lei ...`)
        match consumirVerboAcrescimo ts0 with
        | some r1 =>
          match consumirDispositivoAlvo consumirPreposicaoAcrescimoLei consumirPreposicaoAcrescimoLei r1 with
          | some (chave, art, par, dataEsc, tail) =>
            if fimClausulaAlteracao tail then
              some { operacao := .altera, alvo := chave, artigo := art, paragrafo := par, dataEscrita := dataEsc }
            else none
          | none => none
        | none =>
          -- Alteração operativa sujeito-primeiro (`O art. X da Lei ... passa a vigorar com a seguinte redação:`)
          match consumirDispositivoAlvo consumirPreposicaoDoDa consumirPreposicaoDoDa ts0 with
          | some (chave, art, par, dataEsc, tail) =>
            if fimPassaAVigorar (pularVirgula tail) then
              some { operacao := .altera, alvo := chave, artigo := art, paragrafo := par, dataEscrita := dataEsc }
            else none
          | none => none

/-- Decodifica estritamente um cabeçalho isolado de artigo (`Art. 1º`, `Art. 14-A.`, `Artigo 10.`). -/
def decodificarCabecalhoArtigoEstrito (s : String) : Option Desig :=
  match consumirArtigo (tokenizarTexto s) with
  | some (desig, []) => some desig
  | some (desig, [.sym '.']) => some desig
  | some (desig, [.sym ',']) => some desig
  | some (desig, [.sym '-']) => some desig
  | some (desig, [.sym '–']) => some desig
  | some (desig, [.sym '—']) => some desig
  | _ => none

/-! ## Decodificador JSON redutível limitado (sem `Lean.Json.parse`) -/

/-- Valor JSON do subconjunto canônico usado por catálogo, votações e configuração de quórum. -/
inductive JVal where
  | null
  | bool (b : Bool)
  | nat (n : Nat)
  | negInt (n : Nat)
  | str (s : String)
  | arr (xs : List JVal)
  | obj (kvs : List (String × JVal))
deriving Repr

private def hexDigito (c : Char) : Option Nat :=
  if '0' ≤ c && c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'a' ≤ c && c ≤ 'f' then some (c.toNat - 'a'.toNat + 10)
  else if 'A' ≤ c && c ≤ 'F' then some (c.toNat - 'A'.toNat + 10)
  else none

private def pularEspacosJson : List Char → List Char
  | c :: rest => if ehEspaco c then pularEspacosJson rest else c :: rest
  | [] => []

private def lerStringJson (cs : List Char) : Option (String × List Char) :=
  match cs with
  | '"' :: rest =>
    let rec go : List Char → List Char → Option (String × List Char)
      | [], _ => none
      | '"' :: tail, acc => some (String.ofList acc.reverse, tail)
      | '\\' :: esc :: tail, acc =>
        match esc with
        | '"' => go tail ('"' :: acc)
        | '\\' => go tail ('\\' :: acc)
        | '/' => go tail ('/' :: acc)
        | 'b' => go tail (Char.ofNat 8 :: acc)
        | 'f' => go tail (Char.ofNat 12 :: acc)
        | 'n' => go tail ('\n' :: acc)
        | 'r' => go tail ('\r' :: acc)
        | 't' => go tail ('\t' :: acc)
        | 'u' =>
          match tail with
          | h1 :: h2 :: h3 :: h4 :: tail2 =>
            match hexDigito h1, hexDigito h2, hexDigito h3, hexDigito h4 with
            | some d1, some d2, some d3, some d4 =>
              let code := d1 * 4096 + d2 * 256 + d3 * 16 + d4
              go tail2 (Char.ofNat code :: acc)
            | _, _, _, _ => none
          | _ => none
        | _ => none
      | c :: tail, acc =>
        if c.toNat < 0x20 then none else go tail (c :: acc)
    go rest []
  | _ => none

private def lerDigitosEstritos (cs : List Char) : Option (Nat × List Char) :=
  match cs with
  | '0' :: d :: _ => if ehDigitoAscii d then none else some (0, cs.tail)
  | '0' :: tail => some (0, tail)
  | c :: tail =>
    match digitoNat c with
    | none => none
    | some d0 =>
      let rec go : List Char → Nat → Nat × List Char
        | x :: rest, acc =>
          match digitoNat x with
          | some d => go rest (acc * 10 + d)
          | none => (acc, x :: rest)
        | [], acc => (acc, [])
      some (go tail d0)
  | [] => none

private def lerNumeroJson (cs : List Char) : Option (JVal × List Char) :=
  let (isNeg, rest0) :=
    match cs with
    | '-' :: tail => (true, tail)
    | _ => (false, cs)
  match lerDigitosEstritos rest0 with
  | none => none
  | some (n, rest1) =>
    -- Rejeita ponto decimal ou expoente como natural/inteiro estrito
    match rest1 with
    | '.' :: _ | 'e' :: _ | 'E' :: _ => none
    | _ => some (if isNeg then .negInt n else .nat n, rest1)

private def chaveJaExiste (k : String) : List (String × JVal) → Bool
  | [] => false
  | (k', _) :: rest => if k == k' then true else chaveJaExiste k rest

private def lerValorJsonFuel : Nat → List Char → Option (JVal × List Char)
  | 0, _ => none
  | fuel + 1, cs0 =>
    let cs := pularEspacosJson cs0
    match cs with
    | 'n' :: 'u' :: 'l' :: 'l' :: rest => some (.null, rest)
    | 't' :: 'r' :: 'u' :: 'e' :: rest => some (.bool true, rest)
    | 'f' :: 'a' :: 'l' :: 's' :: 'e' :: rest => some (.bool false, rest)
    | '"' :: _ =>
      match lerStringJson cs with
      | some (s, rest) => some (.str s, rest)
      | none => none
    | '[' :: rest =>
      let rest1 := pularEspacosJson rest
      match rest1 with
      | ']' :: tail => some (.arr [], tail)
      | _ => lerElementosArray fuel rest1 []
    | '{' :: rest =>
      let rest1 := pularEspacosJson rest
      match rest1 with
      | '}' :: tail => some (.obj [], tail)
      | _ => lerCamposObjeto fuel rest1 []
    | _ => lerNumeroJson cs
where
  lerElementosArray : Nat → List Char → List JVal → Option (JVal × List Char)
    | 0, _, _ => none
    | fuel + 1, cs, acc =>
      match lerValorJsonFuel fuel cs with
      | none => none
      | some (v, rest) =>
        match pularEspacosJson rest with
        | ',' :: tail => lerElementosArray fuel tail (v :: acc)
        | ']' :: tail => some (.arr (v :: acc).reverse, tail)
        | _ => none
  lerCamposObjeto : Nat → List Char → List (String × JVal) → Option (JVal × List Char)
    | 0, _, _ => none
    | fuel + 1, cs, acc =>
      match lerStringJson (pularEspacosJson cs) with
      | none => none
      | some (k, rest1) =>
        if chaveJaExiste k acc then none
        else
          match pularEspacosJson rest1 with
          | ':' :: rest2 =>
            match lerValorJsonFuel fuel rest2 with
            | none => none
            | some (v, rest3) =>
              match pularEspacosJson rest3 with
              | ',' :: tail => lerCamposObjeto fuel tail ((k, v) :: acc)
              | '}' :: tail => some (.obj ((k, v) :: acc).reverse, tail)
              | _ => none
          | _ => none

/-- Decodifica um documento JSON completo no subconjunto canônico (rejeita chaves duplicadas e sobra). -/
def decodificarJson (s : String) : Option JVal :=
  let cs := BrLaw.Texto.stringToChars s
  match lerValorJsonFuel (cs.length + 2) cs with
  | some (v, rest) =>
    if (pularEspacosJson rest).isEmpty then some v else none
  | none => none

/-- Consulta um campo em uma lista de pares chave/valor JSON. -/
def JVal.campoObj (kvs : List (String × JVal)) (chave : String) : Option JVal :=
  match kvs with
  | [] => none
  | (k, v) :: rest => if k == chave then some v else JVal.campoObj rest chave

def JVal.comoObj : JVal → Option (List (String × JVal))
  | .obj kvs => some kvs
  | _ => none

def JVal.comoStr : JVal → Option String
  | .str s => some s
  | _ => none

def JVal.comoNat : JVal → Option Nat
  | .nat n => some n
  | _ => none

/-- Decodifica um campo de catálogo `"<campo>":<valor>`, exigindo que `ev.ponteiroJson == "/<campo>"`. -/
def decodificarCampoCatalogo (ev : FonteTrecho) (campoEsperado : String) : Option JVal :=
  if ev.tipoFonte != .catalogoSapl then none
  else if ev.ponteiroJson != "/" ++ campoEsperado then none
  else if ev.sha256.isEmpty then none
  else
    let cs := BrLaw.Texto.stringToChars ev.trechoExato
    match lerStringJson (pularEspacosJson cs) with
    | none => none
    | some (k, rest1) =>
      if k != campoEsperado then none
      else
        match pularEspacosJson rest1 with
        | ':' :: rest2 =>
          match lerValorJsonFuel (rest2.length + 2) rest2 with
          | some (v, rest3) =>
            if (pularEspacosJson rest3).isEmpty then some v else none
          | none => none
        | _ => none

/-! ## Vínculo de identidade de registro do catálogo SAPL -/

/-- Conjunto de trechos de campos do mesmo registro de catálogo SAPL. -/
structure EvidenciaCatalogo where
  evSourceId : FonteTrecho
  evUrn : FonteTrecho
  evTipoSigla : FonteTrecho
  evNumero : FonteTrecho
  evAno : FonteTrecho
  evData : FonteTrecho
  evDataPublicacao : Option FonteTrecho := none
  evMateriaId : Option FonteTrecho := none
  evEmenta : Option FonteTrecho := none
deriving Repr, DecidableEq

/-- Metadados decodificados e vinculados de um registro do catálogo SAPL. -/
structure RegistroCatalogo where
  sourceId : Nat
  urn : String
  tipoSiglaRaw : String
  numeroRaw : String
  chave : ChaveNorma
  dataSancao : Option Dia
  dataPublicacao : Option Dia
  materiaId : Option Nat
  ementa : Option String := none
deriving Repr, DecidableEq

private def mesmoRegistroCatalogo (base ev : FonteTrecho) : Bool :=
  ev.tipoFonte == .catalogoSapl &&
  ev.sourceId == base.sourceId &&
  ev.urn == base.urn &&
  ev.snapshot == base.snapshot &&
  ev.sha256 == base.sha256 &&
  !ev.sha256.isEmpty

private def decodificarDataCampoOpcional (v : JVal) : Option (Option Dia) :=
  match v with
  | .null => some none
  | .str "" => some none
  | .str s =>
    match decodificarIsoData s with
    | some d => some (some d)
    | none => none
  | _ => none

private def decodificarNatPosOpcional (v : JVal) : Option (Option Nat) :=
  match v with
  | .null => some none
  | .nat n => if n > 0 then some (some n) else none
  | _ => none

private def decodificarStringNaoVaziaOpcional (v : JVal) : Option (Option String) :=
  match v with
  | .null => some none
  | .str "" => some none
  | .str s => some (some s)
  | _ => none

/-- Decodifica e amarra todos os campos de um mesmo registro do catálogo SAPL. -/
def decodificarRegistroCatalogo (ec : EvidenciaCatalogo) : Option RegistroCatalogo :=
  let base := ec.evSourceId
  let expectedSnap := "catalog.json?source_id=" ++ toString base.sourceId
  if base.sourceId == 0 || base.urn.isEmpty || base.snapshot != expectedSnap || base.sha256.isEmpty then
    none
  else if !mesmoRegistroCatalogo base ec.evUrn ||
          !mesmoRegistroCatalogo base ec.evTipoSigla ||
          !mesmoRegistroCatalogo base ec.evNumero ||
          !mesmoRegistroCatalogo base ec.evAno ||
          !mesmoRegistroCatalogo base ec.evData then
    none
  else
    let pubOk := match ec.evDataPublicacao with
      | none => true
      | some ev => mesmoRegistroCatalogo base ev
    let matOk := match ec.evMateriaId with
      | none => true
      | some ev => mesmoRegistroCatalogo base ev
    let emOk := match ec.evEmenta with
      | none => true
      | some ev => mesmoRegistroCatalogo base ev
    if !pubOk || !matOk || !emOk then none
    else
      match decodificarCampoCatalogo ec.evSourceId "source_id",
            decodificarCampoCatalogo ec.evUrn "urn",
            decodificarCampoCatalogo ec.evTipoSigla "tipo_sigla",
            decodificarCampoCatalogo ec.evNumero "numero",
            decodificarCampoCatalogo ec.evAno "ano",
            decodificarCampoCatalogo ec.evData "data" with
      | some (.nat sid), some (.str urnStr), some (.str tipoStr), some (.str numStr), some (.nat ano), some jData =>
        if sid != base.sourceId || urnStr != base.urn then none
        else
          match TipoNormaSigla.deString tipoStr, decodificarNumeroNorma numStr, decodificarDataCampoOpcional jData with
          | some tipo, some numero, some dataSanc =>
            let dataPub? : Option (Option Dia) :=
              match ec.evDataPublicacao with
              | none => some none
              | some evPub =>
                match decodificarCampoCatalogo evPub "data_publicacao" with
                | some jPub => decodificarDataCampoOpcional jPub
                | none => none
            let matId? : Option (Option Nat) :=
              match ec.evMateriaId with
              | none => some none
              | some evMat =>
                match decodificarCampoCatalogo evMat "materia_id" with
                | some jMat => decodificarNatPosOpcional jMat
                | none => none
            let ementa? : Option (Option String) :=
              match ec.evEmenta with
              | none => some none
              | some evEm =>
                match decodificarCampoCatalogo evEm "ementa" with
                | some jEm => decodificarStringNaoVaziaOpcional jEm
                | none => none
            match dataPub?, matId?, ementa? with
            | some dataPub, some matId, some ementa =>
              some {
                sourceId := sid
                urn := urnStr
                tipoSiglaRaw := tipoStr
                numeroRaw := numStr
                chave := { tipo := tipo, numero := numero, ano := ano }
                dataSancao := dataSanc
                dataPublicacao := dataPub
                materiaId := matId
                ementa := ementa
              }
            | _, _, _ => none
          | _, _, _ => none
      | _, _, _, _, _, _ => none

/-! ## Predicados verificados no kernel para remissões e histórico de revogação -/

private def trechoPertenceAoRegistro (ev : FonteTrecho) (reg : RegistroCatalogo) : Bool :=
  ev.tipoFonte == .textoExtraido &&
  ev.sourceId == reg.sourceId &&
  ev.urn == reg.urn &&
  !ev.sha256.isEmpty

private def dataEscritaConfereComCatalogo (dataEsc : Option Dia) (alvo : RegistroCatalogo) : Bool :=
  match dataEsc with
  | none => true
  | some d => alvo.dataSancao == some d

private def removerPontoFinal (ts : List Tok) : List Tok :=
  match ts.reverse with
  | .sym '.' :: revRest => revRest.reverse
  | _ => ts

private def ementaCitadaConfereComCatalogo (emCit : Option (List Tok)) (alvo : RegistroCatalogo) : Bool :=
  match emCit with
  | none => true
  | some toks =>
    match alvo.ementa with
    | none => false
    | some emStr => !toks.isEmpty && toks == removerPontoFinal (tokenizarTexto emStr)

private def eventosRevogamAlvoIntegral (evs : List EventoRevogacaoDecodificado) (alvo : RegistroCatalogo) : Bool :=
  let correspondentes := evs.filter (fun ev => ev.alvo == alvo.chave)
  !correspondentes.isEmpty &&
  correspondentes.all (fun ev =>
    ev.origem == .clausulaOperativa &&
    ev.artigo == 0 &&
    dataEscritaConfereComCatalogo ev.dataEscrita alvo &&
    ementaCitadaConfereComCatalogo ev.ementaCitada alvo)

private def extrairDataPorBase (reg : RegistroCatalogo) (base : BaseData) : Option Dia :=
  match base with
  | .sancaoCatalogo => reg.dataSancao
  | .publicacaoEvidenciada => reg.dataPublicacao
  | .vigenciaExpressa => none
  | .desconhecida => none

/-- Verifica `remissao_norma_revogada` diretamente a partir dos trechos-fonte e registros de catálogo. -/
def checkRemissaoNormaRevogada
    (evRemissao : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (evRevogacao : FonteTrecho)
    (catRevogadora : EvidenciaCatalogo)
    (baseData : BaseData)
    (dataCorte : Dia)
    (artigoEsperado paragrafoEsperado : Desig)
    (resultadoEsperado : ResultadoTemporal) : Bool :=
  if resultadoEsperado != .jaQuebradaNaOrigem && resultadoEsperado != .quebrouEmVida then false
  else
    match decodificarRegistroCatalogo catOrigem,
          decodificarRegistroCatalogo catAlvo,
          decodificarRegistroCatalogo catRevogadora,
          decodificarCitacao evRemissao.trechoExato,
          decodificarClausulaRevogacaoNormas evRevogacao.trechoExato with
    | some orig, some alvo, some revog, some cit, some evsRev =>
      if !trechoPertenceAoRegistro evRemissao orig || !trechoPertenceAoRegistro evRevogacao revog then false
      else if orig.urn == alvo.urn || orig.urn == revog.urn || alvo.urn == revog.urn then false
      else if cit.alvo != alvo.chave || cit.artigo != artigoEsperado || cit.paragrafo != paragrafoEsperado then false
      else if !dataEscritaConfereComCatalogo cit.dataEscrita alvo then false
      else if !eventosRevogamAlvoIntegral evsRev alvo then false
      else
        match extrairDataPorBase orig baseData, extrairDataPorBase revog baseData with
        | some dOrig, some dRev =>
          let evento : EventoDatado := {
            emissorUrn := revog.urn
            alvoUrn := alvo.urn
            artigo := 0
            tipo := .revogacaoIntegral
            data := dRev
            baseData := baseData
          }
          avaliarNormaIntegralEm orig.urn alvo.urn dOrig dataCorte [evento] == resultadoEsperado
        | _, _ => false
    | _, _, _, _, _ => false

def RemissaoNormaRevogadaConfere
    (evRemissao : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (evRevogacao : FonteTrecho)
    (catRevogadora : EvidenciaCatalogo)
    (baseData : BaseData)
    (dataCorte : Dia)
    (artigoEsperado paragrafoEsperado : Desig)
    (resultadoEsperado : ResultadoTemporal) : Prop :=
  checkRemissaoNormaRevogada evRemissao catOrigem catAlvo evRevogacao catRevogadora
    baseData dataCorte artigoEsperado paragrafoEsperado resultadoEsperado = true

instance (evRemissao : FonteTrecho) (catOrigem catAlvo : EvidenciaCatalogo)
    (evRevogacao : FonteTrecho) (catRevogadora : EvidenciaCatalogo)
    (baseData : BaseData) (dataCorte : Dia)
    (artigoEsperado paragrafoEsperado : Desig) (resultadoEsperado : ResultadoTemporal) :
    Decidable (RemissaoNormaRevogadaConfere evRemissao catOrigem catAlvo evRevogacao catRevogadora
      baseData dataCorte artigoEsperado paragrafoEsperado resultadoEsperado) :=
  inferInstanceAs (Decidable (_ = true))

/-- Verifica `remissao_futura` a partir da citação exata e dos registros de catálogo de origem e alvo. -/
def checkRemissaoFutura
    (evRemissao : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (artigoEsperado paragrafoEsperado : Desig)
    (dataOrigemEsperada dataAlvoEsperada : Dia) : Bool :=
  if !BrLaw.Regras.remissaoFutura dataOrigemEsperada dataAlvoEsperada then false
  else
  match decodificarRegistroCatalogo catOrigem,
        decodificarRegistroCatalogo catAlvo,
        decodificarCitacao evRemissao.trechoExato with
  | some orig, some alvo, some cit =>
    if !trechoPertenceAoRegistro evRemissao orig then false
    else if orig.urn == alvo.urn then false
    else if cit.alvo != alvo.chave || cit.artigo != artigoEsperado || cit.paragrafo != paragrafoEsperado then false
    else if !dataEscritaConfereComCatalogo cit.dataEscrita alvo then false
    else if orig.chave.ano ≥ alvo.chave.ano then false
    else
      match orig.dataSancao, alvo.dataSancao with
      | some dOrig, some dAlvo =>
        dOrig == dataOrigemEsperada &&
        dAlvo == dataAlvoEsperada &&
        BrLaw.Regras.remissaoFutura dOrig dAlvo
      | _, _ => false
  | _, _, _ => false

def RemissaoFuturaConfere
    (evRemissao : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (artigoEsperado paragrafoEsperado : Desig)
    (dataOrigemEsperada dataAlvoEsperada : Dia) : Prop :=
  checkRemissaoFutura evRemissao catOrigem catAlvo artigoEsperado paragrafoEsperado
    dataOrigemEsperada dataAlvoEsperada = true

instance (evRemissao : FonteTrecho) (catOrigem catAlvo : EvidenciaCatalogo)
    (artigoEsperado paragrafoEsperado : Desig) (dataOrigemEsperada dataAlvoEsperada : Dia) :
    Decidable (RemissaoFuturaConfere evRemissao catOrigem catAlvo artigoEsperado paragrafoEsperado
      dataOrigemEsperada dataAlvoEsperada) :=
  inferInstanceAs (Decidable (_ = true))

/-- Verifica `hierarquia_normativa` diretamente a partir da cláusula operativa de revogação ou
    alteração no texto extraído e dos registros canônicos de catálogo de origem e alvo.
    Comprova a tentativa textual de norma de hierarquia inferior alterar ou revogar norma de
    hierarquia superior na escada configurada (`LO < LC < LOM/ELO`), sem inferir reserva
    material de lei complementar ou inconstitucionalidade apenas pelos rótulos de espécie. -/
def checkHierarquiaNormativa
    (evClausula : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (operacaoEsperada : BrLaw.Regras.OpNormativa)
    (artigoEsperado paragrafoEsperado : Desig)
    (origemEsperada alvoEsperada : BrLaw.Regras.Hierarquia) : Bool :=
  if BrLaw.Regras.podeAlterar origemEsperada alvoEsperada then false
  else
    match evClausula.partesTexto with
    | some [clausulaTxt] =>
      match decodificarRegistroCatalogo catOrigem,
            decodificarRegistroCatalogo catAlvo,
            decodificarClausulaHierarquia clausulaTxt with
      | some orig, some alvo, some cl =>
        if !trechoPertenceAoRegistro evClausula orig then false
        else if orig.urn == alvo.urn || orig.sourceId == alvo.sourceId then false
        else if cl.operacao != operacaoEsperada then false
        else if cl.alvo != alvo.chave || cl.artigo != artigoEsperado || cl.paragrafo != paragrafoEsperado then false
        else if !dataEscritaConfereComCatalogo cl.dataEscrita alvo then false
        else
          match orig.chave.tipo.hierarquia?, alvo.chave.tipo.hierarquia? with
          | some hOrig, some hAlvo =>
            hOrig == origemEsperada &&
            hAlvo == alvoEsperada &&
            !BrLaw.Regras.podeAlterar hOrig hAlvo
          | _, _ => false
      | _, _, _ => false
    | _ => false

def HierarquiaNormativaConfere
    (evClausula : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (operacaoEsperada : BrLaw.Regras.OpNormativa)
    (artigoEsperado paragrafoEsperado : Desig)
    (origemEsperada alvoEsperada : BrLaw.Regras.Hierarquia) : Prop :=
  checkHierarquiaNormativa evClausula catOrigem catAlvo operacaoEsperada
    artigoEsperado paragrafoEsperado origemEsperada alvoEsperada = true

instance (evClausula : FonteTrecho) (catOrigem catAlvo : EvidenciaCatalogo)
    (operacaoEsperada : BrLaw.Regras.OpNormativa)
    (artigoEsperado paragrafoEsperado : Desig)
    (origemEsperada alvoEsperada : BrLaw.Regras.Hierarquia) :
    Decidable (HierarquiaNormativaConfere evClausula catOrigem catAlvo operacaoEsperada
      artigoEsperado paragrafoEsperado origemEsperada alvoEsperada) :=
  inferInstanceAs (Decidable (_ = true))

/-- Verifica `revogacao_duplicada` a partir de duas cláusulas operativas de emissores distintos
    e dos registros de catálogo do alvo e de ambas as revogadoras. -/
def checkRevogacaoDuplicada
    (catAlvo : EvidenciaCatalogo)
    (evPrimeira : FonteTrecho) (catPrimeira : EvidenciaCatalogo)
    (evSegunda : FonteTrecho) (catSegunda : EvidenciaCatalogo)
    (baseData : BaseData)
    (primeiraEsperada segundaEsperada : Dia) : Bool :=
  if !BrLaw.Regras.revogacaoDuplicada primeiraEsperada segundaEsperada then false
  else
  match decodificarRegistroCatalogo catAlvo,
        decodificarRegistroCatalogo catPrimeira,
        decodificarRegistroCatalogo catSegunda,
        decodificarClausulaRevogacaoNormas evPrimeira.trechoExato,
        decodificarClausulaRevogacaoNormas evSegunda.trechoExato with
  | some alvo, some r1Cat, some r2Cat, some r1Evs, some r2Evs =>
    if !trechoPertenceAoRegistro evPrimeira r1Cat || !trechoPertenceAoRegistro evSegunda r2Cat then false
    else if !eventosRevogamAlvoIntegral r1Evs alvo || !eventosRevogamAlvoIntegral r2Evs alvo then false
    else
      match extrairDataPorBase r1Cat baseData, extrairDataPorBase r2Cat baseData with
      | some d1, some d2 =>
        let e1 : EventoDatado := {
          emissorUrn := r1Cat.urn, alvoUrn := alvo.urn, artigo := 0,
          tipo := .revogacaoIntegral, data := d1, baseData := baseData
        }
        let e2 : EventoDatado := {
          emissorUrn := r2Cat.urn, alvoUrn := alvo.urn, artigo := 0,
          tipo := .revogacaoIntegral, data := d2, baseData := baseData
        }
        d1 == primeiraEsperada && d2 == segundaEsperada && revogacaoDuplicadaEventos e1 e2
      | _, _ => false
  | _, _, _, _, _ => false

def RevogacaoDuplicadaConfere
    (catAlvo : EvidenciaCatalogo)
    (evPrimeira : FonteTrecho) (catPrimeira : EvidenciaCatalogo)
    (evSegunda : FonteTrecho) (catSegunda : EvidenciaCatalogo)
    (baseData : BaseData)
    (primeiraEsperada segundaEsperada : Dia) : Prop :=
  checkRevogacaoDuplicada catAlvo evPrimeira catPrimeira evSegunda catSegunda
    baseData primeiraEsperada segundaEsperada = true

instance (catAlvo : EvidenciaCatalogo)
    (evPrimeira : FonteTrecho) (catPrimeira : EvidenciaCatalogo)
    (evSegunda : FonteTrecho) (catSegunda : EvidenciaCatalogo)
    (baseData : BaseData) (primeiraEsperada segundaEsperada : Dia) :
    Decidable (RevogacaoDuplicadaConfere catAlvo evPrimeira catPrimeira evSegunda catSegunda
      baseData primeiraEsperada segundaEsperada) :=
  inferInstanceAs (Decidable (_ = true))

/-- Verifica `remissao_artigo_revogado` a partir da citação, do cabeçalho do artigo no alvo
    e de cláusula operativa datada de revogação do artigo. -/
def checkRemissaoArtigoRevogado
    (evRemissao : FonteTrecho) (catOrigem : EvidenciaCatalogo)
    (evArtigoAlvo : FonteTrecho) (catAlvo : EvidenciaCatalogo)
    (evRevogacaoArtigo : FonteTrecho) (catRevogadora : EvidenciaCatalogo)
    (baseData : BaseData) (dataCorte : Dia)
    (artigoEsperado paragrafoEsperado : Desig)
    (resultadoEsperado : ResultadoTemporal) : Bool :=
  if artigoEsperado == 0 then false
  else if resultadoEsperado != .jaQuebradaNaOrigem && resultadoEsperado != .quebrouEmVida then false
  else
    match decodificarRegistroCatalogo catOrigem,
          decodificarRegistroCatalogo catAlvo,
          decodificarRegistroCatalogo catRevogadora,
          decodificarCitacao evRemissao.trechoExato,
          decodificarCabecalhoArtigoEstrito evArtigoAlvo.trechoExato,
          decodificarClausulaRevogacao evRevogacaoArtigo.trechoExato with
    | some orig, some alvo, some revog, some cit, some artBase, some evRev =>
      if !trechoPertenceAoRegistro evRemissao orig ||
         !trechoPertenceAoRegistro evArtigoAlvo alvo ||
         !trechoPertenceAoRegistro evRevogacaoArtigo revog then false
      else if orig.urn == alvo.urn || orig.urn == revog.urn || alvo.urn == revog.urn then false
      else if cit.alvo != alvo.chave || cit.artigo != artigoEsperado || cit.paragrafo != paragrafoEsperado then false
      else if !dataEscritaConfereComCatalogo cit.dataEscrita alvo then false
      else if artBase != artigoEsperado then false
      else if evRev.origem != .clausulaOperativa || evRev.alvo != alvo.chave || evRev.artigo != artigoEsperado then false
      else if !dataEscritaConfereComCatalogo evRev.dataEscrita alvo then false
      else
        match extrairDataPorBase orig baseData, extrairDataPorBase revog baseData with
        | some dOrig, some dRev =>
          let evento : EventoDatado := {
            emissorUrn := revog.urn
            alvoUrn := alvo.urn
            artigo := artigoEsperado
            tipo := .revogacaoArtigo
            data := dRev
            baseData := baseData
          }
          avaliarArtigoEm orig.urn alvo.urn artigoEsperado true dOrig dataCorte [evento] == resultadoEsperado
        | _, _ => false
    | _, _, _, _, _, _ => false

def RemissaoArtigoRevogadoConfere
    (evRemissao : FonteTrecho) (catOrigem : EvidenciaCatalogo)
    (evArtigoAlvo : FonteTrecho) (catAlvo : EvidenciaCatalogo)
    (evRevogacaoArtigo : FonteTrecho) (catRevogadora : EvidenciaCatalogo)
    (baseData : BaseData) (dataCorte : Dia)
    (artigoEsperado paragrafoEsperado : Desig)
    (resultadoEsperado : ResultadoTemporal) : Prop :=
  checkRemissaoArtigoRevogado evRemissao catOrigem evArtigoAlvo catAlvo evRevogacaoArtigo catRevogadora
    baseData dataCorte artigoEsperado paragrafoEsperado resultadoEsperado = true

instance (evRemissao : FonteTrecho) (catOrigem : EvidenciaCatalogo)
    (evArtigoAlvo : FonteTrecho) (catAlvo : EvidenciaCatalogo)
    (evRevogacaoArtigo : FonteTrecho) (catRevogadora : EvidenciaCatalogo)
    (baseData : BaseData) (dataCorte : Dia)
    (artigoEsperado paragrafoEsperado : Desig) (resultadoEsperado : ResultadoTemporal) :
    Decidable (RemissaoArtigoRevogadoConfere evRemissao catOrigem evArtigoAlvo catAlvo
      evRevogacaoArtigo catRevogadora baseData dataCorte artigoEsperado paragrafoEsperado
      resultadoEsperado) :=
  inferInstanceAs (Decidable (_ = true))

/-! ## Remissão ambígua a dispositivo duplicado -/

/-- Modo da remissão decodificada em `decodificarCitacaoDispositivo`. -/
inductive ModoCitacaoDispositivo where
  | internaExplicita
  | nomeada (alvo : ChaveNorma) (dataEscrita : Option Dia)
deriving Repr, DecidableEq

/-- Citação completa de um dispositivo (artigo, parágrafo/caput, inciso e alínea). -/
structure CitacaoDispositivo where
  modo : ModoCitacaoDispositivo
  caminho : BrLaw.Regras.CaminhoDispositivo
deriving Repr, DecidableEq

/-- Contexto de identidade da remissão a dispositivo duplicado. -/
inductive ContextoRemissaoDuplicado where
  | internaExplicita
  | internaNomeada (catOrigem catAlvo : EvidenciaCatalogo)
  | externa (catOrigem catAlvo : EvidenciaCatalogo)
deriving Repr

private def ehAspaAlinea (c : Char) : Bool :=
  c == '"' || c == '\'' || c == '“' || c == '”' || c == '‘' || c == '’'

private def pularAspaAlinea : List Tok → List Tok
  | .sym c :: rest => if ehAspaAlinea c then rest else .sym c :: rest
  | ts => ts

private def pularFechaParen : List Tok → List Tok
  | .sym ')' :: rest => rest
  | ts => ts

private def consumirAlinea : List Tok → Option (Desig × List Tok)
  | .word "alinea" :: rest =>
    let rest1 := pularAspaAlinea rest
    match rest1 with
    | .word w :: rest2 =>
      match BrLaw.Texto.stringToChars w with
      | [c] =>
        if 'a' ≤ c && c ≤ 'z' then
          let (suf, rest3) := consumirSufixoLetra rest2
          let rest4 := pularFechaParen (pularAspaAlinea rest3)
          some ((c.toNat - 'a'.toNat + 1) * 100 + suf, rest4)
        else none
      | _ => none
    | _ => none
  | _ => none

private def maiusculaAscii (c : Char) : Char :=
  if 'a' ≤ c && c ≤ 'z' then Char.ofNat (c.toNat - 32) else c

private def consumirInciso : List Tok → Option (Desig × List Tok)
  | .word "inciso" :: .word rom :: rest =>
    let romUpper := String.ofList ((BrLaw.Texto.stringToChars rom).map maiusculaAscii)
    match decodificarRomanoCanonico romUpper with
    | none => none
    | some val =>
      let (suf, rest1) := consumirSufixoLetra rest
      some (val * 100 + suf, rest1)
  | _ => none

private def consumirCaput : List Tok → Option (List Tok)
  | .word "caput" :: rest => some rest
  | _ => none

private def pularQualificadorLeiPropria : List Tok → List Tok
  | .word w :: rest =>
    if w == "complementar" || w == "municipal" || w == "ordinaria" then rest
    else .word w :: rest
  | ts => ts

private def consumirRefPropria : List Tok → Option (List Tok)
  | .word "desta" :: .word "lei" :: rest => some (pularQualificadorLeiPropria rest)
  | .word "da" :: .word "presente" :: .word "lei" :: rest => some (pularQualificadorLeiPropria rest)
  | _ => none

private def consumirAlvoLei (ts : List Tok) : Option (ModoCitacaoDispositivo × List Tok) :=
  match consumirRefPropria ts with
  | some rest => some (.internaExplicita, rest)
  | none =>
    match consumirPreposicaoDoDa ts with
    | none => none
    | some rest1 =>
      match consumirRefLei rest1 with
      | some (chave, dataEsc, rest2) => some (.nomeada chave dataEsc, rest2)
      | none => none

/-- Decodifica estritamente uma citação singular completa a dispositivo (até 4 níveis) com
    alvo próprio explícito (`desta`/`da presente` Lei) ou lei nomeada. -/
def decodificarCitacaoDispositivo (s : String) : Option CitacaoDispositivo :=
  let ts0 := tokenizarTexto s
  let stepAlinea : Option (Desig × List Tok) :=
    match consumirAlinea ts0 with
    | some (a, rest) =>
      match consumirPreposicaoDoDa (pularVirgula rest) with
      | some rest2 => some (a, rest2)
      | none => none
    | none => some (0, ts0)
  match stepAlinea with
  | none => none
  | some (ali, ts1) =>
    let stepInciso : Option (Desig × List Tok) :=
      match consumirInciso ts1 with
      | some (i, rest) =>
        match consumirPreposicaoDoDa (pularVirgula rest) with
        | some rest2 => some (i, rest2)
        | none => none
      | none =>
        if ali != 0 then none else some (0, ts1)
    match stepInciso with
    | none => none
    | some (inc, ts2) =>
      let stepCaputOuPar : Option (Bool × Desig × List Tok) :=
        match consumirCaput ts2 with
        | some rest =>
          match consumirPreposicaoDoDa (pularVirgula rest) with
          | some rest2 => some (true, 0, rest2)
          | none => none
        | none =>
          match consumirParagrafo ts2 with
          | some (p, rest) =>
            match consumirPreposicaoDoDa (pularVirgula rest) with
            | some rest2 => some (false, p, rest2)
            | none => none
          | none => some (false, 0, ts2)
      match stepCaputOuPar with
      | none => none
      | some (hasCaput, parAntes, ts3) =>
        match consumirArtigo ts3 with
        | none => none
        | some (art, restArt) =>
          let restArt1 := pularVirgula restArt
          let (parFinal, restPar) :=
            if ali == 0 && inc == 0 && !hasCaput && parAntes == 0 then
              match consumirParagrafo restArt1 with
              | some (p2, r2) => (p2, pularVirgula r2)
              | none => (0, restArt1)
            else
              (parAntes, restArt1)
          match consumirAlvoLei restPar with
          | some (modo, []) =>
            let caminho : BrLaw.Regras.CaminhoDispositivo :=
              { artigo := art, paragrafo := parFinal, inciso := inc, alinea := ali }
            if caminho.valido then some { modo := modo, caminho := caminho } else none
          | _ => none

/-- Verifica a citação, o contexto de identidade (interna explícita, interna nomeada ou externa)
    e o vínculo com os registros de catálogo quando aplicável. -/
def verificarCitacaoRemissaoDuplicado
    (evCit evAlvo : FonteTrecho)
    (ctx : ContextoRemissaoDuplicado)
    (caminho : BrLaw.Regras.CaminhoDispositivo) : Bool :=
  if !caminho.valido then false
  else
    match decodificarCitacaoDispositivo evCit.trechoExato with
    | none => false
    | some cit =>
      if cit.caminho != caminho then false
      else
        match ctx, cit.modo with
        | .internaExplicita, .internaExplicita =>
          evCit.tipoFonte == .textoExtraido &&
          evAlvo.tipoFonte == .textoExtraido &&
          !evCit.sha256.isEmpty &&
          evCit.sourceId == evAlvo.sourceId &&
          evCit.urn == evAlvo.urn &&
          evCit.snapshot == evAlvo.snapshot &&
          evCit.sha256 == evAlvo.sha256
        | .internaNomeada catOrig catAlvo, .nomeada chave dataEsc =>
          match decodificarRegistroCatalogo catOrig, decodificarRegistroCatalogo catAlvo with
          | some orig, some alvo =>
            orig.urn == alvo.urn &&
            orig.sourceId == alvo.sourceId &&
            trechoPertenceAoRegistro evCit orig &&
            trechoPertenceAoRegistro evAlvo alvo &&
            evCit.snapshot == evAlvo.snapshot &&
            evCit.sha256 == evAlvo.sha256 &&
            chave == alvo.chave &&
            dataEscritaConfereComCatalogo dataEsc alvo
          | _, _ => false
        | .externa catOrig catAlvo, .nomeada chave dataEsc =>
          match decodificarRegistroCatalogo catOrig, decodificarRegistroCatalogo catAlvo with
          | some orig, some alvo =>
            orig.urn != alvo.urn &&
            orig.sourceId != alvo.sourceId &&
            trechoPertenceAoRegistro evCit orig &&
            trechoPertenceAoRegistro evAlvo alvo &&
            chave == alvo.chave &&
            dataEscritaConfereComCatalogo dataEsc alvo
          | _, _ => false
        | _, _ => false

/-- Verifica sobre as linhas escaneadas do recorte contíguo `evAlvo` que `pos1 < pos2` apontam
    para duas ocorrências ativas distintas do dispositivo folha em `caminho` dentro de uma única
    ocorrência ativa de cada ancestral, sem saídas de escopo, ancestrais duplicados ou marcadores
    inválidos/revogados. Suporta `parágrafo único` repetido e incisos no `caput`. -/
def verificarAlvoDuplicadoLinhas
    (linhas : List LinhaEscaneada)
    (caminho : BrLaw.Regras.CaminhoDispositivo)
    (pos1 pos2 : Nat) : Bool :=
  if !BrLaw.Regras.remissaoDispositivoDuplicadoValida caminho
      { caminho := caminho, pos1 := pos1, pos2 := pos2 } then false
  else
    let parOk (curPar : Option Desig) (curParRev : Bool) : Bool :=
      if caminho.paragrafo == 0 then curPar == none
      else curPar == some caminho.paragrafo && !curParRev
    let ehArtigo := caminho.paragrafo == 0 && caminho.inciso == 0 && caminho.alinea == 0
    let ehParagrafo := caminho.paragrafo != 0 && caminho.inciso == 0 && caminho.alinea == 0
    let ehInciso := caminho.inciso != 0 && caminho.alinea == 0
    let rec go
        (idx : Nat)
        (rest : List LinhaEscaneada)
        (curPar : Option Desig) (curParRev : Bool) (parSeen : Nat)
        (curInc : Option Desig) (curIncRev : Bool) (incSeen : Nat)
        (m1 m2 : Bool) : Bool :=
      match rest with
      | [] => m1 && m2
      | .fimNorma :: _ => false
      | .invalida :: _ => false
      | ln :: tail =>
        if idx == 0 then
          match ln with
          | .cabecalho .artigo d rev =>
            if d != caminho.artigo || rev then false
            else if ehArtigo then
              if pos1 != 0 then false
              else go 1 tail none false 0 none false 0 true false
            else
              if pos1 == 0 then false
              else go 1 tail none false 0 none false 0 false false
          | _ => false
        else if ehArtigo then
          match ln with
          | .cabecalho .artigo d rev =>
            if idx == pos2 then
              if d == caminho.artigo && !rev then
                go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 true
              else false
            else
              go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
          | _ =>
            if idx == pos2 then false
            else go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
        else if ehParagrafo then
          match ln with
          | .cabecalho .artigo _ _ => false
          | .cabecalho .paragrafo d rev =>
            if idx == pos1 then
              if d == caminho.paragrafo && !rev then
                go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen true m2
              else false
            else if idx == pos2 then
              if d == caminho.paragrafo && !rev then
                go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 true
              else false
            else
              go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
          | _ =>
            if idx == pos1 || idx == pos2 then false
            else go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
        else if ehInciso then
          match ln with
          | .cabecalho .artigo _ _ => false
          | .cabecalho .paragrafo d rev =>
            if idx == pos1 || idx == pos2 then false
            else if caminho.paragrafo == 0 then false
            else if m1 then false
            else
              let parSeen' := if d == caminho.paragrafo then parSeen + 1 else parSeen
              if parSeen' > 1 then false
              else go (idx + 1) tail (some d) rev parSeen' none false 0 m1 m2
          | .cabecalho .inciso d rev =>
            if idx == pos1 then
              if d == caminho.inciso && !rev && parOk curPar curParRev then
                go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen true m2
              else false
            else if idx == pos2 then
              if d == caminho.inciso && !rev && parOk curPar curParRev then
                go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 true
              else false
            else
              go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
          | _ =>
            if idx == pos1 || idx == pos2 then false
            else go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
        else
          -- Alínea (caminho.alinea != 0 && caminho.inciso != 0)
          match ln with
          | .cabecalho .artigo _ _ => false
          | .cabecalho .paragrafo d rev =>
            if idx == pos1 || idx == pos2 then false
            else if caminho.paragrafo == 0 then false
            else if m1 then false
            else
              let parSeen' := if d == caminho.paragrafo then parSeen + 1 else parSeen
              if parSeen' > 1 then false
              else go (idx + 1) tail (some d) rev parSeen' none false 0 m1 m2
          | .cabecalho .inciso d rev =>
            if idx == pos1 || idx == pos2 then false
            else if m1 then false
            else
              let incSeen' :=
                if parOk curPar curParRev && d == caminho.inciso then incSeen + 1 else incSeen
              if incSeen' > 1 then false
              else go (idx + 1) tail curPar curParRev parSeen (some d) rev incSeen' m1 m2
          | .cabecalho .alinea d rev =>
            if idx == pos1 then
              if d == caminho.alinea && !rev && parOk curPar curParRev &&
                 curInc == some caminho.inciso && !curIncRev then
                go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen true m2
              else false
            else if idx == pos2 then
              if d == caminho.alinea && !rev && parOk curPar curParRev &&
                 curInc == some caminho.inciso && !curIncRev then
                go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 true
              else false
            else
              go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
          | _ =>
            if idx == pos1 || idx == pos2 then false
            else go (idx + 1) tail curPar curParRev parSeen curInc curIncRev incSeen m1 m2
    go 0 linhas none false 0 none false 0 false false

def checkRemissaoDispositivoDuplicado
    (evCit evAlvo : FonteTrecho)
    (ctx : ContextoRemissaoDuplicado)
    (caminho : BrLaw.Regras.CaminhoDispositivo)
    (pos1 pos2 : Nat) : Bool :=
  if !verificarCitacaoRemissaoDuplicado evCit evAlvo ctx caminho then false
  else
    match escanearRecorte evAlvo with
    | none => false
    | some linhas => verificarAlvoDuplicadoLinhas linhas caminho pos1 pos2

def RemissaoDispositivoDuplicadoConfere
    (evCit evAlvo : FonteTrecho)
    (ctx : ContextoRemissaoDuplicado)
    (caminho : BrLaw.Regras.CaminhoDispositivo)
    (pos1 pos2 : Nat) : Prop :=
  checkRemissaoDispositivoDuplicado evCit evAlvo ctx caminho pos1 pos2 = true

instance (evCit evAlvo : FonteTrecho) (ctx : ContextoRemissaoDuplicado)
    (caminho : BrLaw.Regras.CaminhoDispositivo) (pos1 pos2 : Nat) :
    Decidable (RemissaoDispositivoDuplicadoConfere evCit evAlvo ctx caminho pos1 pos2) :=
  inferInstanceAs (Decidable (_ = true))

theorem remissaoDispositivoDuplicadoConfere_of_partes
    {evCit evAlvo : FonteTrecho} {partes : List String}
    {stFinal : CursorScan}
    {emitidas : List (LinhaEscaneada × Bool)}
    {ultima : LinhaEscaneada × Bool}
    {ctx : ContextoRemissaoDuplicado}
    {caminho : BrLaw.Regras.CaminhoDispositivo}
    {pos1 pos2 : Nat}
    (hPartes : evAlvo.partesTexto = some partes)
    (hScan : escanearPartes cursorScanInicial partes = some (stFinal, emitidas))
    (hFim : finalizarScan stFinal = some ultima)
    (hCit : verificarCitacaoRemissaoDuplicado evCit evAlvo ctx caminho = true)
    (hAlvo : verificarAlvoDuplicadoLinhas (propagarRevogacaoClausula (emitidas ++ [ultima])) caminho pos1 pos2 = true) :
    RemissaoDispositivoDuplicadoConfere evCit evAlvo ctx caminho pos1 pos2 := by
  simp [RemissaoDispositivoDuplicadoConfere, checkRemissaoDispositivoDuplicado,
        escanearRecorte, hPartes, hScan, hFim, hCit, hAlvo]

/-! ## Colisão normativa simultânea (mesma data de vigência e autocontradição no mesmo ato) -/

/-- Soma `dias` dias corridos a uma data `YYYYMMDD` no calendário gregoriano.
    Retorna `none` para data inválida ou `dias > 3650`. -/
def somarDiasDia (base : Dia) (dias : Nat) : Option Dia :=
  let ano := base / 10000
  let mes := (base / 100) % 100
  let dia := base % 100
  if ano < 1800 || ano > 2200 || !BrLaw.Texto.dataValida dia mes ano || dias > 3650 then
    none
  else
    let rec go : Nat → Nat → Nat → Nat → Nat → Option Dia
      | 0, d, m, a, rem => if rem == 0 then some (a * 10000 + m * 100 + d) else none
      | fuel + 1, d, m, a, rem =>
        let maxD := BrLaw.Texto.diasDoMes m a
        let faltaNoMes := maxD - d
        if rem ≤ faltaNoMes then
          some (a * 10000 + m * 100 + (d + rem))
        else
          let rem' := rem - faltaNoMes - 1
          if m == 12 then
            go fuel 1 1 (a + 1) rem'
          else
            go fuel 1 (m + 1) a rem'
    go (dias / 28 + 3) dia mes ano dias

/-- Tipo de cláusula de vigência decodificada estritamente para `colisao_normativa_simultanea`. -/
inductive ClausulaVigenciaColisao where
  | naPublicacao
  | dataExplicita (data : Dia)
  | diasPosPublicacao (dias : Nat)
deriving Repr, DecidableEq

/-- Cláusula operativa de alteração ou revogação de dispositivo específico decodificada para
    `colisao_normativa_simultanea`. -/
structure ClausulaAcaoDispositivoDecodificada where
  operacao : BrLaw.Regras.OpNormativa
  alvo : ChaveNorma
  dispositivo : String
  dataEscrita : Option Dia
deriving Repr, DecidableEq

private def sufixoParaStr (suf : Nat) : String :=
  if suf == 0 then ""
  else "-" ++ String.ofList [Char.ofNat ('A'.toNat + suf - 1)]

private def formatDesig (d : Desig) : String :=
  toString (d / 100) ++ sufixoParaStr (d % 100)

private def consumirVerboRevogacaoColisao : List Tok → Option (List Tok)
  | .word "fica" :: .word w :: rest =>
    if w == "revogada" || w == "revogado" || w == "revogadas" || w == "revogados" ||
       w == "suprimida" || w == "suprimido" || w == "suprimidas" || w == "suprimidos" then
      some rest
    else none
  | .word "ficam" :: .word w :: rest =>
    if w == "revogadas" || w == "revogados" || w == "revogada" || w == "revogado" ||
       w == "suprimidas" || w == "suprimidos" || w == "suprimida" || w == "suprimido" then
      some rest
    else none
  | .word w :: .sym '-' :: .word "se" :: rest =>
    if w == "revoga" || w == "revogam" || w == "suprime" || w == "suprimem" then
      some rest
    else none
  | .word "revoga" :: rest | .word "revogam" :: rest | .word "suprime" :: rest | .word "suprimem" :: rest =>
    some rest
  | _ => none

private def consumirVerboAcrescimoColisao : List Tok → Option (List Tok)
  | .word "fica" :: .word w :: rest =>
    if w == "acrescentado" || w == "acrescentada" || w == "acrescentados" || w == "acrescentadas" ||
       w == "acrescido" || w == "acrescida" || w == "acrescidos" || w == "acrescidas" ||
       w == "incluido" || w == "incluida" || w == "incluidos" || w == "incluidas" then
      some rest
    else none
  | .word "ficam" :: .word w :: rest =>
    if w == "acrescentados" || w == "acrescentadas" || w == "acrescentado" || w == "acrescentada" ||
       w == "acrescidos" || w == "acrescidas" || w == "acrescido" || w == "acrescida" ||
       w == "incluidos" || w == "incluidas" || w == "incluido" || w == "incluida" then
      some rest
    else none
  | .word w :: .sym '-' :: .word "se" :: rest =>
    if w == "acrescenta" || w == "acrescentam" || w == "acresce" || w == "acrescem" ||
       w == "inclui" || w == "incluem" then
      some rest
    else none
  | .word "acrescenta" :: rest | .word "acrescentam" :: rest |
    .word "acresce" :: rest | .word "acrescem" :: rest |
    .word "inclui" :: rest | .word "incluem" :: rest =>
    some rest
  | _ => none

private def pularARedacaoDoDa : List Tok → List Tok
  | .word "a" :: .word "redacao" :: .word prep :: rest =>
    if prep == "do" || prep == "da" then rest
    else .word "a" :: .word "redacao" :: .word prep :: rest
  | ts => ts

private def consumirPreposicaoColisao (permiteAcrescimo : Bool) (ts : List Tok) : Option (List Tok) :=
  if permiteAcrescimo then consumirPreposicaoAcrescimoLei ts
  else consumirPreposicaoDoDa ts

private def consumirArtigoColisao (ts : List Tok) : Option (Desig × List Tok) :=
  match consumirArtigo ts with
  | some (art, rest) => if art ≥ 100 then some (art, rest) else none
  | none => none

private def consumirParagrafoColisao : List Tok → Option (Desig × List Tok)
  | .word "paragrafo" :: .word "unico" :: rest => some (1, rest)
  | .word "paragrafo" :: .num nStr :: rest =>
    match decodificarNatDigitos nStr 1 3 with
    | some n =>
      if n > 0 then
        let rest1 := pularOrdinal rest
        let (suf, rest2) := consumirSufixoLetra rest1
        some (n * 100 + suf, rest2)
      else none
    | none => none
  | .sym '§' :: .num nStr :: rest =>
    match decodificarNatDigitos nStr 1 3 with
    | some n =>
      if n > 0 then
        let rest1 := pularOrdinal rest
        let (suf, rest2) := consumirSufixoLetra rest1
        some (n * 100 + suf, rest2)
      else none
    | none => none
  | _ => none

private def consumirIncisoColisao : List Tok → Option (String × Nat × List Tok)
  | .word "inciso" :: .word rom :: rest =>
    let romUpper := String.ofList ((BrLaw.Texto.stringToChars rom).map maiusculaAscii)
    match decodificarRomanoCanonico romUpper with
    | none => none
    | some _ =>
      let (suf, rest1) := consumirSufixoLetra rest
      some (romUpper, suf, rest1)
  | _ => none

private def consumirAlineaColisao : List Tok → Option (Char × Nat × List Tok)
  | .word "alinea" :: rest =>
    let rest1 := pularAspaAlinea rest
    match rest1 with
    | .word w :: rest2 =>
      match BrLaw.Texto.stringToChars w with
      | [c] =>
        if 'a' ≤ c && c ≤ 'z' then
          let (suf, rest3) := consumirSufixoLetra rest2
          let rest4 := pularFechaParen (pularAspaAlinea rest3)
          some (c, suf, rest4)
        else none
      | _ => none
    | _ => none
  | _ => none

private def consumirItemColisao : List Tok → Option (Nat × Nat × List Tok)
  | .word "item" :: .num nStr :: rest =>
    match decodificarNatDigitos nStr 1 4 with
    | some n =>
      if n > 0 then
        let (suf, rest1) := consumirSufixoLetra rest
        some (n, suf, rest1)
      else none
    | none => none
  | _ => none

private def ordinalLivro : String → Option String
  | "primeiro" => some "1"
  | "segundo" => some "2"
  | "terceiro" => some "3"
  | "quarto" => some "4"
  | "quinto" => some "5"
  | "sexto" => some "6"
  | "setimo" => some "7"
  | "oitavo" => some "8"
  | "nono" => some "9"
  | "decimo" => some "10"
  | _ => none

private def consumirValorDivisao (aceitaOrdinalLivro : Bool) : List Tok → Option (String × List Tok)
  | .num nStr :: rest =>
    match decodificarNatDigitos nStr 1 4 with
    | some n => if n > 0 then some (toString n, pularOrdinal rest) else none
    | none => none
  | .word w :: rest =>
    if aceitaOrdinalLivro then
      match ordinalLivro w with
      | some ord => some (ord, rest)
      | none =>
        let romUpper := String.ofList ((BrLaw.Texto.stringToChars w).map maiusculaAscii)
        match decodificarRomanoCanonico romUpper with
        | some _ => some (romUpper, rest)
        | none => none
    else
      let romUpper := String.ofList ((BrLaw.Texto.stringToChars w).map maiusculaAscii)
      match decodificarRomanoCanonico romUpper with
      | some _ => some (romUpper, rest)
      | none => none
  | _ => none

private def consumirDivisaoUnica (chave : String) (aceitaOrdinalLivro : Bool) :
    List Tok → Option (String × List Tok)
  | .word w :: rest =>
    if w == chave then
      match consumirValorDivisao aceitaOrdinalLivro rest with
      | some (val, rest1) => some (chave ++ "." ++ val, rest1)
      | none => none
    else none
  | _ => none

private def consumirDispositivoArtigoColisao (permiteAcrescimo : Bool) (ts : List Tok) :
    Option (String × ChaveNorma × Option Dia × List Tok) :=
  let ts0 := pularArtigoDefinido ts
  let stepItem : Option (Option (Nat × Nat) × List Tok) :=
    match consumirItemColisao ts0 with
    | some (n, suf, r) =>
      match consumirPreposicaoColisao permiteAcrescimo (pularVirgula r) with
      | some r2 => some (some (n, suf), r2)
      | none => none
    | none => some (none, ts0)
  match stepItem with
  | none => none
  | some (itemPre, ts1) =>
    let stepAli : Option (Option (Char × Nat) × List Tok) :=
      match consumirAlineaColisao ts1 with
      | some (ch, suf, r) =>
        match consumirPreposicaoColisao permiteAcrescimo (pularVirgula r) with
        | some r2 => some (some (ch, suf), r2)
        | none => none
      | none => some (none, ts1)
    match stepAli with
    | none => none
    | some (aliPre, ts2) =>
      let stepInc : Option (Option (String × Nat) × List Tok) :=
        match consumirIncisoColisao ts2 with
        | some (rom, suf, r) =>
          match consumirPreposicaoColisao permiteAcrescimo (pularVirgula r) with
          | some r2 => some (some (rom, suf), r2)
          | none => none
        | none => some (none, ts2)
      match stepInc with
      | none => none
      | some (incPre, ts3) =>
        let stepCapPar : Option (Bool × Desig × List Tok) :=
          match consumirCaput ts3 with
          | some r =>
            match consumirPreposicaoColisao permiteAcrescimo (pularVirgula r) with
            | some r2 => some (true, 0, r2)
            | none => none
          | none =>
            match consumirParagrafoColisao ts3 with
            | some (p, r) =>
              match consumirPreposicaoColisao permiteAcrescimo (pularVirgula r) with
              | some r2 => some (false, p, r2)
              | none => none
            | none => some (false, 0, ts3)
        match stepCapPar with
        | none => none
        | some (capPre, parPre, ts4) =>
          match consumirArtigoColisao ts4 with
          | none => none
          | some (art, ts5) =>
            let r0 := pularVirgula ts5
            let (capFinal, parFinal, r1) :=
              if capPre || parPre != 0 then (capPre, parPre, r0)
              else
                match consumirCaput r0 with
                | some rCap => (true, 0, pularVirgula rCap)
                | none =>
                  match consumirParagrafoColisao r0 with
                  | some (p2, rPar) => (false, p2, pularVirgula rPar)
                  | none => (false, 0, r0)
            let (incFinal, r2) :=
              match incPre with
              | some _ => (incPre, r1)
              | none =>
                match consumirIncisoColisao r1 with
                | some (rom, suf, rInc) => (some (rom, suf), pularVirgula rInc)
                | none => (none, r1)
            let (aliFinal, r3) :=
              match aliPre with
              | some _ => (aliPre, r2)
              | none =>
                match consumirAlineaColisao r2 with
                | some (ch, suf, rAli) => (some (ch, suf), pularVirgula rAli)
                | none => (none, r2)
            let (itemFinal, r4) :=
              match itemPre with
              | some _ => (itemPre, r3)
              | none =>
                match consumirItemColisao r3 with
                | some (n, suf, rIt) => (some (n, suf), pularVirgula rIt)
                | none => (none, r3)
            match consumirPreposicaoColisao permiteAcrescimo r4 with
            | none => none
            | some r5 =>
              match consumirRefLei r5 with
              | none => none
              | some (chave, dataEsc, tail) =>
                let base := "art." ++ formatDesig art
                let s1 :=
                  if capFinal then base ++ ":caput"
                  else if parFinal == 1 then base ++ ":par.unico"
                  else if parFinal ≥ 100 then base ++ ":par." ++ formatDesig parFinal
                  else base
                let s2 :=
                  match incFinal with
                  | some (rom, suf) => s1 ++ ":inc." ++ rom ++ sufixoParaStr suf
                  | none => s1
                let s3 :=
                  match aliFinal with
                  | some (ch, suf) => s2 ++ ":al." ++ String.ofList [ch] ++ sufixoParaStr suf
                  | none => s2
                let s4 :=
                  match itemFinal with
                  | some (n, suf) => s3 ++ ":item." ++ toString n ++ sufixoParaStr suf
                  | none => s3
                some (s4, chave, dataEsc, tail)

private def consumirDispositivoDivisaoColisao (permiteAcrescimo : Bool) (ts : List Tok) :
    Option (String × ChaveNorma × Option Dia × List Tok) :=
  let ts0 := pularArtigoDefinido ts
  let step (chave : String) (aceitaOrd : Bool) (acc : List String) (cur : List Tok) :
      List String × List Tok :=
    let cur1 := if acc.isEmpty then cur else pularVirgula cur
    match consumirDivisaoUnica chave aceitaOrd cur1 with
    | some (part, rest) => (acc ++ [part], rest)
    | none => (acc, cur)
  let (a1, r1) := step "livro" true [] ts0
  let (a2, r2) := step "titulo" false a1 r1
  let (a3, r3) := step "capitulo" false a2 r2
  let (a4, r4) := step "secao" false a3 r3
  let (a5, r5) := step "subsecao" false a4 r4
  if a5.isEmpty then none
  else
    match consumirPreposicaoColisao permiteAcrescimo (pularVirgula r5) with
    | none => none
    | some r6 =>
      match consumirRefLei r6 with
      | none => none
      | some (chave, dataEsc, tail) =>
        some (String.intercalate ":" a5, chave, dataEsc, tail)

private def consumirDispositivoColisao (permiteAcrescimo : Bool) (ts : List Tok) :
    Option (String × ChaveNorma × Option Dia × List Tok) :=
  match consumirDispositivoArtigoColisao permiteAcrescimo ts with
  | some res => some res
  | none => consumirDispositivoDivisaoColisao permiteAcrescimo ts

private def fimComSeguinteRedacao : List Tok → Bool
  | .word "com" :: .word "a" :: .word "seguinte" :: .word w :: [.sym ':'] =>
    w == "redacao" || w == "alteracao"
  | _ => false

private def fimClausulaAlteracaoColisao : List Tok → Bool
  | [.sym '.'] => true
  | [.sym ':'] => true
  | ts =>
    let ts1 := pularVirgula ts
    if fimComSeguinteRedacao ts1 then true
    else
      let ts2 :=
        match ts1 with
        | .word "que" :: r => r
        | r => r
      fimPassaAVigorar ts2

/-- Decodifica estritamente uma cláusula operativa de alteração ou revogação de dispositivo
    específico de norma nomeada para `colisao_normativa_simultanea`. Rejeita menções passivas,
    trechos negados/citados, listas plurais, ruído de OCR em romanos, qualificadores e cláusulas
    truncadas sem pontuação terminal (`.` ou `:`). -/
def decodificarClausulaAcaoDispositivo (s : String) : Option ClausulaAcaoDispositivoDecodificada :=
  let ts0 := tokenizarTexto s
  match consumirVerboRevogacaoColisao ts0 with
  | some r1 =>
    match consumirDispositivoColisao false r1 with
    | some (disp, chave, dataEsc, tail) =>
      if fimClausulaOperativa tail then
        some { operacao := .revoga, alvo := chave, dispositivo := disp, dataEscrita := dataEsc }
      else none
    | none => none
  | none =>
    match consumirVerboAlteracao ts0 with
    | some r1 =>
      match consumirDispositivoColisao false (pularARedacaoDoDa r1) with
      | some (disp, chave, dataEsc, tail) =>
        if fimClausulaAlteracaoColisao tail then
          some { operacao := .altera, alvo := chave, dispositivo := disp, dataEscrita := dataEsc }
        else none
      | none => none
    | none =>
      match consumirVerboAcrescimoColisao ts0 with
      | some r1 =>
        match consumirDispositivoColisao true r1 with
        | some (disp, chave, dataEsc, tail) =>
          if fimClausulaAlteracaoColisao tail then
            some { operacao := .altera, alvo := chave, dispositivo := disp, dataEscrita := dataEsc }
          else none
        | none => none
      | none =>
        match consumirDispositivoColisao false ts0 with
        | some (disp, chave, dataEsc, tail) =>
          if fimPassaAVigorar (pularVirgula tail) then
            some { operacao := .altera, alvo := chave, dispositivo := disp, dataEscrita := dataEsc }
          else none
        | none => none

private def consumirSujeitoVigencia : List Tok → Option (List Tok)
  | .word "esta" :: rest =>
    match rest with
    | .word "lei" :: .word "complementar" :: .word "municipal" :: r => some r
    | .word "lei" :: .word "complementar" :: r => some r
    | .word "lei" :: .word "ordinaria" :: r => some r
    | .word "lei" :: .word "municipal" :: r => some r
    | .word "lei" :: r => some r
    | .word "resolucao" :: r => some r
    | .word "emenda" :: .word "a" :: .word "lei" :: .word "organica" :: .word "municipal" :: r => some r
    | .word "emenda" :: .word "a" :: .word "lei" :: .word "organica" :: r => some r
    | .word "emenda" :: r => some r
    | _ => none
  | .word "este" :: .word "decreto" :: r => some r
  | .word "a" :: .word "presente" :: rest =>
    match rest with
    | .word "lei" :: .word "complementar" :: .word "municipal" :: r => some r
    | .word "lei" :: .word "complementar" :: r => some r
    | .word "lei" :: .word "ordinaria" :: r => some r
    | .word "lei" :: .word "municipal" :: r => some r
    | .word "lei" :: r => some r
    | .word "resolucao" :: r => some r
    | .word "emenda" :: .word "a" :: .word "lei" :: .word "organica" :: .word "municipal" :: r => some r
    | .word "emenda" :: .word "a" :: .word "lei" :: .word "organica" :: r => some r
    | .word "emenda" :: r => some r
    | _ => none
  | .word "o" :: .word "presente" :: .word "decreto" :: r => some r
  | ts => some ts

private def consumirVerboVigencia : List Tok → Option (List Tok)
  | .word v :: .word "em" :: .word "vigor" :: rest =>
    if v == "entra" || v == "entrara" then some rest else none
  | .word v :: rest =>
    if v == "vigora" || v == "vigorara" then some rest else none
  | _ => none

private def fimClausulaVigencia : List Tok → Bool
  | [.sym '.'] => true
  | ts =>
    match pularVirgula ts with
    | .word "revogadas" :: .word "as" :: .word "disposicoes" :: .word "em" :: .word "contrario" :: [.sym '.'] => true
    | .word "revogada" :: .word "as" :: .word "disposicoes" :: .word "em" :: .word "contrario" :: [.sym '.'] => true
    | .word "revogando" :: .sym '-' :: .word "se" :: .word "as" :: .word "disposicoes" :: .word "em" :: .word "contrario" :: [.sym '.'] => true
    | _ => false

private def consumirNaPublicacao : List Tok → Option (List Tok)
  | .word "na" :: .word "data" :: .word "de" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "na" :: .word "data" :: .word "da" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "na" :: .word "data" :: .word "da" :: .word "publicacao" :: rest => some rest
  | .word "a" :: .word "partir" :: .word "da" :: .word "data" :: .word "de" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "a" :: .word "partir" :: .word "da" :: .word "data" :: .word "da" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "a" :: .word "partir" :: .word "da" :: .word "data" :: .word "da" :: .word "publicacao" :: rest => some rest
  | .word "a" :: .word "partir" :: .word "de" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "a" :: .word "partir" :: .word "da" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "a" :: .word "partir" :: .word "da" :: .word "publicacao" :: rest => some rest
  | .word "no" :: .word "ato" :: .word "de" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | _ => none

private def consumirExtensoParentetico (dias : Nat) : List Tok → Option (List Tok)
  | .sym '(' :: rest =>
    let rec lerPalavras : List Tok → List String → Option (List String × List Tok)
      | .sym ')' :: tail, acc => if acc.isEmpty then none else some (acc.reverse, tail)
      | .word w :: tail, acc => lerPalavras tail (w :: acc)
      | _, _ => none
    match lerPalavras rest [] with
    | some (palavras, tail) =>
      if BrLaw.Texto.decodificarCardinalSimples palavras == some dias then some tail else none
    | none => none
  | ts => some ts

private def consumirCaudaPublicacaoDias : List Tok → Option (List Tok)
  | .word "a" :: .word "contar" :: rest => consumirCaudaPublicacaoDias rest
  | .word "contados" :: rest => consumirCaudaPublicacaoDias rest
  | .word "a" :: .word "partir" :: rest => consumirCaudaPublicacaoDias rest
  | .word "apos" :: .word "a" :: .word "data" :: .word "de" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "apos" :: .word "a" :: .word "data" :: .word "da" :: .word "publicacao" :: rest => some rest
  | .word "apos" :: .word "a" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "apos" :: .word "a" :: .word "publicacao" :: rest => some rest
  | .word "apos" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "da" :: .word "data" :: .word "de" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "da" :: .word "data" :: .word "da" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "da" :: .word "data" :: .word "da" :: .word "publicacao" :: rest => some rest
  | .word "de" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "da" :: .word "sua" :: .word "publicacao" :: rest => some rest
  | .word "da" :: .word "publicacao" :: rest => some rest
  | _ => none

private def consumirDiasPosPublicacao (ts : List Tok) : Option (Nat × List Tok) :=
  let ts1 :=
    match ts with
    | .word "decorridos" :: r | .word "decorrido" :: r | .word "apos" :: r | .word "em" :: r => r
    | .word "no" :: .word "prazo" :: .word "de" :: r => r
    | r => r
  match ts1 with
  | .num nStr :: r1 =>
    match decodificarNatDigitos nStr 1 4 with
    | some dias =>
      if dias == 0 || dias > 3650 then none
      else
        match consumirExtensoParentetico dias r1 with
        | none => none
        | some (.word unid :: r2) =>
          let unidOk := (dias == 1 && unid == "dia") || (dias > 1 && unid == "dias")
          if !unidOk then none
          else
            let r3 :=
              match r2 with
              | .word "corridos" :: r => r
              | r => r
            match consumirCaudaPublicacaoDias r3 with
            | some tail => some (dias, tail)
            | none => none
        | some _ => none
    | none => none
  | _ => none

private def consumirDataVigenciaExplicita (ts : List Tok) : Option (Dia × List Tok) :=
  let ts1? :=
    match ts with
    | .word "em" :: r => some r
    | .word "a" :: .word "partir" :: .word "do" :: .word "dia" :: r => some r
    | .word "a" :: .word "partir" :: .word "de" :: r => some r
    | .word "no" :: .word "dia" :: r => some r
    | .word "na" :: .word "data" :: .word "de" :: r => some r
    | _ => none
  match ts1? with
  | none => none
  | some (.num dStr :: .sym '/' :: .num mStr :: .sym '/' :: .num aStr :: rest) =>
    match decodificarNatDigitos dStr 1 2, decodificarNatDigitos mStr 1 2, decodificarNatDigitos aStr 4 4 with
    | some d, some m, some a =>
      if 1800 ≤ a && a ≤ 2200 && BrLaw.Texto.dataValida d m a then
        some (a * 10000 + m * 100 + d, rest)
      else none
    | _, _, _ => none
  | some (.num dStr :: r1) =>
    match pularOrdinal r1 with
    | .word "de" :: .word mesStr :: .word "de" :: .num aStr :: rest =>
      match decodificarNatDigitos dStr 1 2, decodificarMesPt mesStr, decodificarNatDigitos aStr 4 4 with
      | some d, some m, some a =>
        if 1800 ≤ a && a ≤ 2200 && BrLaw.Texto.dataValida d m a then
          some (a * 10000 + m * 100 + d, rest)
        else none
      | _, _, _ => none
    | _ => none
  | _ => none

/-- Decodifica estritamente uma cláusula de vigência para `colisao_normativa_simultanea`.
    Rejeita `;`, exceções/ressalvas (`salvo`, `exceto`, `retroagindo`, `efeitos`), dias úteis,
    parentéticos inconsistentes e cláusulas sem ponto final. -/
def decodificarClausulaVigenciaColisao (s : String) : Option ClausulaVigenciaColisao :=
  match consumirSujeitoVigencia (tokenizarTexto s) with
  | none => none
  | some r1 =>
    match consumirVerboVigencia r1 with
    | none => none
    | some r2 =>
      match consumirNaPublicacao r2 with
      | some tail => if fimClausulaVigencia tail then some .naPublicacao else none
      | none =>
        match consumirDiasPosPublicacao r2 with
        | some (dias, tail) => if fimClausulaVigencia tail then some (.diasPosPublicacao dias) else none
        | none =>
          match consumirDataVigenciaExplicita r2 with
          | some (d, tail) => if fimClausulaVigencia tail then some (.dataExplicita d) else none
          | none => none

/-- Resolve a data efetiva de vigência a partir da cláusula decodificada e do registro de catálogo. -/
def resolverDataVigenciaColisao (cl : ClausulaVigenciaColisao) (reg : RegistroCatalogo) : Option Dia :=
  match cl with
  | .naPublicacao => reg.dataPublicacao
  | .dataExplicita d => some d
  | .diasPosPublicacao dias =>
    match reg.dataPublicacao with
    | some pub => somarDiasDia pub dias
    | none => none

private def textoDePartes (ev : FonteTrecho) : Option String :=
  match ev.partesTexto with
  | some [] => none
  | some [s] => some s
  | some ps => some (ps.foldl (· ++ ·) "")
  | none => none

private def trechoTextoEstritoPertenceAoRegistro (ev : FonteTrecho) (reg : RegistroCatalogo) : Option String :=
  if !trechoPertenceAoRegistro ev reg || ev.ponteiroJson != "" || !(ev.inicio < ev.fim) then
    none
  else
    match textoDePartes ev with
    | none => none
    | some txt =>
      if (BrLaw.Texto.stringToChars txt).length == ev.fim - ev.inicio then
        some txt
      else
        none

/-- Verifica `colisao_normativa_simultanea` no modo `mesma_data` diretamente no kernel:
    duas normas distintas (`catA`, `catB`, distintas entre si e da norma-alvo `catAlvo`), cada
    uma com cláusula operativa sobre o mesmo dispositivo canônico da mesma norma-alvo (com ao
    menos uma alteração) e cláusula de vigência cujo cálculo calendárico/publicação resulta na
    mesma data efetiva `dataVigenciaEsperada`. Não pressupõe nem certifica ausência global de
    revogação mútua (`revogaOutra`). -/
def checkColisaoMesmaData
    (evAcaoA evVigA : FonteTrecho) (catA : EvidenciaCatalogo)
    (evAcaoB evVigB : FonteTrecho) (catB : EvidenciaCatalogo)
    (catAlvo : EvidenciaCatalogo)
    (opAEsperada opBEsperada : BrLaw.Regras.OpNormativa)
    (dispositivoEsperado : String)
    (dataVigenciaEsperada : Dia) : Bool :=
  if dispositivoEsperado.isEmpty || dataVigenciaEsperada == 0 then false
  else
    match decodificarRegistroCatalogo catA,
          decodificarRegistroCatalogo catB,
          decodificarRegistroCatalogo catAlvo with
    | some regA, some regB, some regAlvo =>
      if regA.urn == regB.urn || regA.sourceId == regB.sourceId ||
         regA.urn == regAlvo.urn || regA.sourceId == regAlvo.sourceId ||
         regB.urn == regAlvo.urn || regB.sourceId == regAlvo.sourceId then
        false
      else if !mesmoTexto evAcaoA evVigA || !mesmoTexto evAcaoB evVigB then
        false
      else if !(evAcaoA.fim ≤ evVigA.inicio || evVigA.fim ≤ evAcaoA.inicio) ||
              !(evAcaoB.fim ≤ evVigB.inicio || evVigB.fim ≤ evAcaoB.inicio) then
        false
      else
        match trechoTextoEstritoPertenceAoRegistro evAcaoA regA,
              trechoTextoEstritoPertenceAoRegistro evVigA regA,
              trechoTextoEstritoPertenceAoRegistro evAcaoB regB,
              trechoTextoEstritoPertenceAoRegistro evVigB regB with
        | some txtAcaoA, some txtVigA, some txtAcaoB, some txtVigB =>
          match decodificarClausulaAcaoDispositivo txtAcaoA,
                decodificarClausulaVigenciaColisao txtVigA,
                decodificarClausulaAcaoDispositivo txtAcaoB,
                decodificarClausulaVigenciaColisao txtVigB with
          | some clA, some vigA, some clB, some vigB =>
            if clA.operacao != opAEsperada || clB.operacao != opBEsperada then false
            else if clA.alvo != regAlvo.chave || clB.alvo != regAlvo.chave then false
            else if !dataEscritaConfereComCatalogo clA.dataEscrita regAlvo ||
                    !dataEscritaConfereComCatalogo clB.dataEscrita regAlvo then false
            else if clA.dispositivo != dispositivoEsperado || clB.dispositivo != dispositivoEsperado then false
            else
              match resolverDataVigenciaColisao vigA regA, resolverDataVigenciaColisao vigB regB with
              | some dA, some dB =>
                if dA != dataVigenciaEsperada || dB != dataVigenciaEsperada then false
                else
                  let acaoA : BrLaw.Regras.AcaoDispositivo := {
                    normaId := regA.sourceId
                    dataVigencia := dA
                    alvoId := regAlvo.sourceId
                    dispositivo := clA.dispositivo
                    op := clA.operacao
                    revogaOutra := false
                  }
                  let acaoB : BrLaw.Regras.AcaoDispositivo := {
                    normaId := regB.sourceId
                    dataVigencia := dB
                    alvoId := regAlvo.sourceId
                    dispositivo := clB.dispositivo
                    op := clB.operacao
                    revogaOutra := false
                  }
                  BrLaw.Regras.coatuacaoMesmaData acaoA acaoB
              | _, _ => false
          | _, _, _, _ => false
        | _, _, _, _ => false
    | _, _, _ => false

def ColisaoMesmaDataConfere
    (evAcaoA evVigA : FonteTrecho) (catA : EvidenciaCatalogo)
    (evAcaoB evVigB : FonteTrecho) (catB : EvidenciaCatalogo)
    (catAlvo : EvidenciaCatalogo)
    (opAEsperada opBEsperada : BrLaw.Regras.OpNormativa)
    (dispositivoEsperado : String)
    (dataVigenciaEsperada : Dia) : Prop :=
  checkColisaoMesmaData evAcaoA evVigA catA evAcaoB evVigB catB catAlvo
    opAEsperada opBEsperada dispositivoEsperado dataVigenciaEsperada = true

instance (evAcaoA evVigA : FonteTrecho) (catA : EvidenciaCatalogo)
    (evAcaoB evVigB : FonteTrecho) (catB : EvidenciaCatalogo)
    (catAlvo : EvidenciaCatalogo)
    (opAEsperada opBEsperada : BrLaw.Regras.OpNormativa)
    (dispositivoEsperado : String)
    (dataVigenciaEsperada : Dia) :
    Decidable (ColisaoMesmaDataConfere evAcaoA evVigA catA evAcaoB evVigB catB catAlvo
      opAEsperada opBEsperada dispositivoEsperado dataVigenciaEsperada) :=
  inferInstanceAs (Decidable (_ = true))

/-- Verifica `colisao_normativa_simultanea` no modo `mesmo_ato` diretamente no kernel:
    dois trechos não sobrepostos do mesmo ato (`catOrigem`, distinto da norma-alvo `catAlvo`)
    em que um altera e o outro revoga o mesmo dispositivo canônico da mesma norma-alvo. -/
def checkAutocontradicaoMesmoAto
    (evAltera evRevoga : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (dispositivoEsperado : String) : Bool :=
  if dispositivoEsperado.isEmpty then false
  else
    match decodificarRegistroCatalogo catOrigem,
          decodificarRegistroCatalogo catAlvo with
    | some regOrig, some regAlvo =>
      if regOrig.urn == regAlvo.urn || regOrig.sourceId == regAlvo.sourceId then false
      else if !mesmoTexto evAltera evRevoga then false
      else if !(evAltera.fim ≤ evRevoga.inicio || evRevoga.fim ≤ evAltera.inicio) then false
      else
        match trechoTextoEstritoPertenceAoRegistro evAltera regOrig,
              trechoTextoEstritoPertenceAoRegistro evRevoga regOrig with
        | some txtAltera, some txtRevoga =>
          match decodificarClausulaAcaoDispositivo txtAltera,
                decodificarClausulaAcaoDispositivo txtRevoga with
          | some clAlt, some clRev =>
            if clAlt.operacao != .altera || clRev.operacao != .revoga then false
            else if clAlt.alvo != regAlvo.chave || clRev.alvo != regAlvo.chave then false
            else if !dataEscritaConfereComCatalogo clAlt.dataEscrita regAlvo ||
                    !dataEscritaConfereComCatalogo clRev.dataEscrita regAlvo then false
            else if clAlt.dispositivo != dispositivoEsperado || clRev.dispositivo != dispositivoEsperado then false
            else
              let acaoAlt : BrLaw.Regras.AcaoDispositivo := {
                normaId := regOrig.sourceId
                dataVigencia := 0
                alvoId := regAlvo.sourceId
                dispositivo := clAlt.dispositivo
                op := clAlt.operacao
                revogaOutra := false
              }
              let acaoRev : BrLaw.Regras.AcaoDispositivo := {
                normaId := regOrig.sourceId
                dataVigencia := 0
                alvoId := regAlvo.sourceId
                dispositivo := clRev.dispositivo
                op := clRev.operacao
                revogaOutra := false
              }
              BrLaw.Regras.autocontradicaoMesmoAto acaoAlt acaoRev
          | _, _ => false
        | _, _ => false
    | _, _ => false

def AutocontradicaoMesmoAtoConfere
    (evAltera evRevoga : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (dispositivoEsperado : String) : Prop :=
  checkAutocontradicaoMesmoAto evAltera evRevoga catOrigem catAlvo dispositivoEsperado = true

instance (evAltera evRevoga : FonteTrecho) (catOrigem catAlvo : EvidenciaCatalogo)
    (dispositivoEsperado : String) :
    Decidable (AutocontradicaoMesmoAtoConfere evAltera evRevoga catOrigem catAlvo dispositivoEsperado) :=
  inferInstanceAs (Decidable (_ = true))

/-! ## Remissão a artigo inexistente sobre varredura integral da norma-alvo -/

private def ehEspacoHAlvo (c : Char) : Bool :=
  c == ' ' || c == '\t' || c == Char.ofNat 0xA0

private def pularEspacosHAlvo : List Char → List Char
  | c :: rest => if ehEspacoHAlvo c then pularEspacosHAlvo rest else c :: rest
  | [] => []

private def apararDireitaAlvo (cs : List Char) : List Char :=
  let rec dropTrail : List Char → List Char
    | c :: rest => if ehEspacoHAlvo c || c == '\r' then dropTrail rest else c :: rest
    | [] => []
  (dropTrail cs.reverse).reverse

private def ehLetraMaiusculaAsciiAlvo (c : Char) : Bool :=
  'A' ≤ c && c ≤ 'Z'

private def ehLetraAsciiAlvo (c : Char) : Bool :=
  ('A' ≤ c && c ≤ 'Z') || ('a' ≤ c && c ≤ 'z')

private def consumirPrefixoExatoAlvo : List Char → List Char → Option (List Char)
  | [], cs => some cs
  | p :: ps, c :: cs => if p == c then consumirPrefixoExatoAlvo ps cs else none
  | _ :: _, [] => none

private def consumirPrefixoSemAcentoAlvo : List Char → List Char → Option (List Char)
  | [], cs => some cs
  | p :: ps, c :: cs =>
    if BrLaw.Texto.minusculaSemAcento c == p then consumirPrefixoSemAcentoAlvo ps cs else none
  | _ :: _, [] => none

private def lerDigitosAlvo (cs : List Char) (maxDigits : Nat) : Option (Nat × List Char) :=
  let rec go (rest : List Char) (acc count : Nat) : Option (Nat × List Char) :=
    match rest with
    | c :: tail =>
      match BrLaw.Texto.digitoNat c with
      | some d =>
        if count ≥ maxDigits then none
        else go tail (acc * 10 + d) (count + 1)
      | none =>
        if count == 0 then none else some (acc, c :: tail)
    | [] =>
      if count == 0 then none else some (acc, [])
  go cs 0 0

private def temOcrOComPontoAlvo : List Char → Bool
  | c :: rest =>
    if ehEspacoHAlvo c then
      match pularEspacosHAlvo rest with
      | 'O' :: '.' :: _ => true
      | _ => false
    else false
  | [] => false

private def lerSufixoAcopladoAlvo : List Char → Option (Nat × List Char)
  | '-' :: c :: rest =>
    if ehLetraMaiusculaAsciiAlvo c then
      match rest with
      | nxt :: _ =>
        if BrLaw.Texto.ehLetraLatina nxt then none
        else some (c.toNat - 'A'.toNat + 1, rest)
      | [] => some (c.toNat - 'A'.toNat + 1, [])
    else if BrLaw.Texto.ehLetraLatina c then
      none
    else
      some (0, '-' :: c :: rest)
  | cs => some (0, cs)

private def ehDelimitadorPosCabecalhoAlvo : List Char → Bool
  | [] => true
  | c :: _ =>
    c == '.' || c == ',' || c == '-' || c == '–' || c == '—' ||
    c == '\r' || ehEspacoHAlvo c

private def palavraInicialSemAcentoAlvo (cs : List Char) : List Char :=
  let rec go : List Char → List Char → List Char
    | c :: rest, acc =>
      if BrLaw.Texto.ehLetraLatina c then go rest (BrLaw.Texto.minusculaSemAcento c :: acc)
      else acc.reverse
    | [], acc => acc.reverse
  go cs []

private def ehCitacaoArtigoAposVirgulaAlvo (cs : List Char) : Bool :=
  match pularEspacosHAlvo cs with
  | ',' :: rest =>
    let r := pularEspacosHAlvo rest
    match r with
    | '§' :: _ => true
    | _ =>
      let w := palavraInicialSemAcentoAlvo r
      w == ['p', 'a', 'r'] || w == ['i', 'n', 'c', 'i', 's', 'o'] || w == ['a', 'l', 'i', 'n', 'e', 'a']
  | _ => false

/-- Decodifica estritamente um cabeçalho de artigo canônico e retorna `(desig, resto)` para
    verificações adicionais de ambiguidade na norma-alvo. -/
private def decodificarCabecalhoArtigoAlvoChars (cs : List Char) : Option (Desig × List Char) :=
  let trimmed := pularEspacosHAlvo cs
  let afterPrefix : Option (List Char) :=
    match consumirPrefixoExatoAlvo ['A', 'r', 't', 'i', 'g', 'o'] trimmed with
    | some ('.' :: r) => some (pularEspacosHAlvo r)
    | some (c :: r) => if ehEspacoHAlvo c then some (pularEspacosHAlvo r) else none
    | _ =>
      match consumirPrefixoExatoAlvo ['A', 'r', 't'] trimmed with
      | some ('.' :: r) => some (pularEspacosHAlvo r)
      | some (c :: r) => if ehEspacoHAlvo c then some (pularEspacosHAlvo r) else none
      | _ => none
  match afterPrefix with
  | none => none
  | some rDigits =>
    match lerDigitosAlvo rDigits 4 with
    | none => none
    | some (num, rAfterNum) =>
      if num == 0 then none
      else if temOcrOComPontoAlvo rAfterNum then none
      else
        let rAfterOrd :=
          match pularEspacosHAlvo rAfterNum with
          | 'º' :: t => t
          | '°' :: t => t
          | _ => rAfterNum
        match lerSufixoAcopladoAlvo rAfterOrd with
        | none => none
        | some (suf, rAfterSuf) =>
          if !ehDelimitadorPosCabecalhoAlvo rAfterSuf then none
          else if ehCitacaoArtigoAposVirgulaAlvo rAfterSuf then none
          else some (num * 100 + suf, rAfterSuf)

private def ehTracoAlvo (c : Char) : Bool :=
  c == '-' || c == '–' || c == '—'

private def iniciaMarcadorArtigoSemAcentoAlvo (cs : List Char) : Bool :=
  let checkWord (w : List Char) (allowGluedDigit : Bool) : Bool :=
    match consumirPrefixoSemAcentoAlvo w cs with
    | some ('.' :: _) => true
    | some (c :: rest) =>
      if allowGluedDigit && BrLaw.Texto.ehDigitoAscii c then true
      else if ehEspacoHAlvo c then
        let afterSp := pularEspacosHAlvo rest
        match afterSp with
        | d :: _ =>
          if BrLaw.Texto.ehDigitoAscii d then true
          else
            match consumirPrefixoSemAcentoAlvo ['u', 'n', 'i', 'c', 'o'] afterSp with
            | some (nxt :: _) => !BrLaw.Texto.ehLetraLatina nxt
            | some [] => true
            | none => false
        | [] => false
      else false
    | _ => false
  checkWord ['a', 'r', 't', 'i', 'g', 'o', 's'] false ||
  checkWord ['a', 'r', 't', 'i', 'g', 'o'] false ||
  checkWord ['a', 'r', 't', 's'] false ||
  checkWord ['a', 'r', 't'] true

private def ehRestoArtigoAmbiguoAlvo (rAfterSuf : List Char) : Bool :=
  let r0 := pularEspacosHAlvo rAfterSuf
  let spacedSuffix :=
    match r0 with
    | d :: tail =>
      if ehTracoAlvo d then
        match pularEspacosHAlvo tail with
        | l :: afterL =>
          if ehLetraAsciiAlvo l then
            match afterL with
            | nxt :: _ => !BrLaw.Texto.ehLetraLatina nxt
            | [] => true
          else false
        | [] => false
      else false
    | [] => false
  if spacedSuffix then true
  else
    let r1 :=
      match r0 with
      | '.' :: tail => pularEspacosHAlvo tail
      | _ => r0
    match r1 with
    | sep :: tail =>
      if sep == ',' || sep == '/' || ehTracoAlvo sep then
        let afterSep := pularEspacosHAlvo tail
        match afterSep with
        | d :: _ =>
          BrLaw.Texto.ehDigitoAscii d || iniciaMarcadorArtigoSemAcentoAlvo afterSep
        | [] => false
      else
        let checkRangeWord (w : List Char) : Bool :=
          match consumirPrefixoSemAcentoAlvo w r1 with
          | some (sp :: afterSp) =>
            if ehEspacoHAlvo sp then
              let afterSpTrim := pularEspacosHAlvo afterSp
              match afterSpTrim with
              | d :: _ =>
                BrLaw.Texto.ehDigitoAscii d ||
                iniciaMarcadorArtigoSemAcentoAlvo afterSpTrim ||
                (match consumirPrefixoSemAcentoAlvo ['o'] afterSpTrim with
                 | some (sp2 :: afterO) =>
                   ehEspacoHAlvo sp2 &&
                   iniciaMarcadorArtigoSemAcentoAlvo (pularEspacosHAlvo afterO)
                 | _ => false)
              | [] => false
            else false
          | _ => false
        checkRangeWord ['a'] || checkRangeWord ['a', 'o'] ||
        checkRangeWord ['a', 't', 'e'] || checkRangeWord ['e'] ||
        checkRangeWord ['o', 'u']
    | [] => false

private def ehCabecalhoSuspeitoAlvo (cs : List Char) : Bool :=
  let semPrefixoSimbolo := cs.dropWhile (fun c =>
    !(BrLaw.Texto.ehLetraLatina c || BrLaw.Texto.ehDigitoAscii c))
  iniciaMarcadorArtigoSemAcentoAlvo semPrefixoSimbolo

private def contemCabecalhoArtigoEmbutidoAlvo (cs : List Char) : Bool :=
  let rec go : List Char → Bool
    | [] => false
    | c :: rest =>
      if c == '.' || c == ';' || c == ':' || c == '!' || c == '?' then
        if ehCabecalhoSuspeitoAlvo rest then true
        else go rest
      else
        go rest
  go cs

private def contemReticenciasAlvo : List Char → Bool
  | '.' :: '.' :: '.' :: _ => true
  | '…' :: _ => true
  | _ :: rest => contemReticenciasAlvo rest
  | [] => false

private def contemCaracterOcrAlvo : List Char → Bool
  | c :: rest => if c == '¢' || c == '\ufffd' then true else contemCaracterOcrAlvo rest
  | [] => false

private def contemMarcadorRevogadoAlvo (cs : List Char) : Bool :=
  let rec go : List Char → Bool
    | [] => false
    | '(' :: rest =>
      let w := palavraInicialSemAcentoAlvo (pularEspacosHAlvo rest)
      if w == ['r', 'e', 'v', 'o', 'g', 'a', 'd', 'o'] ||
         w == ['r', 'e', 'v', 'o', 'g', 'a', 'd', 'a'] ||
         w == ['v', 'e', 't', 'a', 'd', 'o'] ||
         w == ['v', 'e', 't', 'a', 'd', 'a'] ||
         w == ['s', 'u', 'p', 'r', 'i', 'm', 'i', 'd', 'o'] ||
         w == ['s', 'u', 'p', 'r', 'i', 'm', 'i', 'd', 'a'] then
        true
      else
        go rest
    | _ :: rest => go rest
  go cs

private def ehPontuacaoAssinaturaAlvo (c : Char) : Bool :=
  ehEspacoHAlvo c || c == '\'' || c == '"' || c == '.' || c == ',' ||
  c == ';' || c == ':' || c == '|' || c == '-' || c == '`'

private def pularPontuacaoAssinaturaAlvo : List Char → List Char
  | c :: rest => if ehPontuacaoAssinaturaAlvo c then pularPontuacaoAssinaturaAlvo rest else c :: rest
  | [] => []

private def iniciaFraseAssinaturaAlvo (alvo : List Char) (cs : List Char) : Bool :=
  match consumirPrefixoSemAcentoAlvo alvo cs with
  | some (nxt :: _) => !BrLaw.Texto.ehLetraLatina nxt
  | some [] => true
  | none => false

private def ehLinhaAssinaturaAlvo (cs : List Char) : Bool :=
  let sig := pularPontuacaoAssinaturaAlvo (pularEspacosHAlvo cs)
  iniciaFraseAssinaturaAlvo ['g', 'a', 'b', 'i', 'n', 'e', 't', 'e', ' ', 'd', 'o', ' ', 'p', 'r', 'e', 'f', 'e', 'i', 't', 'o'] sig ||
  iniciaFraseAssinaturaAlvo ['p', 'a', 'c', 'o', ' ', 'm', 'u', 'n', 'i', 'c', 'i', 'p', 'a', 'l'] sig ||
  iniciaFraseAssinaturaAlvo ['s', 'a', 'l', 'a', ' ', 'd', 'a', 's', ' ', 's', 'e', 's', 's', 'o', 'e', 's'] sig

private def ultimaPalavraSemAcentoAlvo (cs : List Char) : List Char :=
  let rev := (apararDireitaAlvo cs).reverse
  let rec go : List Char → List Char → List Char
    | c :: rest, acc =>
      if BrLaw.Texto.ehLetraLatina c then go rest (BrLaw.Texto.minusculaSemAcento c :: acc)
      else acc
    | [], acc => acc
  go rev []

private def linhaAnteriorIndicaRefArtAlvo (prev : List Char) : Bool :=
  let trimmed := apararDireitaAlvo prev
  match trimmed.reverse with
  | [] => false
  | ',' :: _ => true
  | _ =>
    let w := ultimaPalavraSemAcentoAlvo trimmed
    w == ['d', 'o'] || w == ['d', 'a'] || w == ['n', 'o'] || w == ['n', 'a'] ||
    w == ['a', 'o'] || w == ['p', 'e', 'l', 'o'] || w == ['p', 'e', 'l', 'a'] ||
    w == ['o'] || w == ['a'] || w == ['e']

private def extrairPalavrasLinhaAlvo (cs : List Char) : List String :=
  let flush (curRev : List Char) (acc : List String) : List String :=
    if curRev.isEmpty then acc else String.ofList curRev.reverse :: acc
  let rec go (rest curRev : List Char) (acc : List String) : List String :=
    match rest with
    | [] => (flush curRev acc).reverse
    | c :: tail =>
      if BrLaw.Texto.ehLetraLatina c || BrLaw.Texto.ehDigitoAscii c then
        go tail (BrLaw.Texto.minusculaSemAcento c :: curRev) acc
      else if c == ':' then
        go tail [] (":" :: flush curRev acc)
      else if c == '.' then
        go tail [] ("." :: flush curRev acc)
      else if c == ';' then
        go tail [] (";" :: flush curRev acc)
      else if c == '?' then
        go tail [] ("?" :: flush curRev acc)
      else if c == '!' then
        go tail [] ("!" :: flush curRev acc)
      else
        go tail [] (flush curRev acc)
  go cs [] []

private def prefixoListaStr : List String → List String → Bool
  | [], _ => true
  | p :: ps, x :: xs => if p == x then prefixoListaStr ps xs else false
  | _ :: _, [] => false

private def contemSequenciaPalavras (alvo : List String) (ws : List String) : Bool :=
  let rec go : List String → Bool
    | [] => alvo.isEmpty
    | x :: xs => if prefixoListaStr alvo (x :: xs) then true else go xs
  go ws

private def ultimasNPalavras (n : Nat) (ws : List String) : List String :=
  let len := ws.length
  if len ≤ n then ws else ws.drop (len - n)

private def terminaComListaStr (suf ws : List String) : Bool :=
  let ls := suf.length
  let lw := ws.length
  if lw < ls then false
  else prefixoListaStr suf (ws.drop (lw - ls))

private def linhaInvalidaPalavrasAlvo (words crossWindow : List String) : Bool :=
  words.any (fun w => w == "omissis" || w == "ilegivel" || w == "anexo" || w == "anexos") ||
  contemSequenciaPalavras ["seguinte", "redacao", ":"] crossWindow ||
  contemSequenciaPalavras ["revogada", "pela", "lei"] crossWindow ||
  contemSequenciaPalavras ["revogado", "pela", "lei"] crossWindow ||
  contemSequenciaPalavras ["revogada", "pelo", "decreto"] crossWindow ||
  contemSequenciaPalavras ["revogado", "pelo", "decreto"] crossWindow ||
  contemSequenciaPalavras ["segue", "fls"] crossWindow ||
  contemSequenciaPalavras ["segue", "fis"] crossWindow ||
  contemSequenciaPalavras ["segue", "fl"] crossWindow

private def terminaInicioVigenciaAlvo (window : List String) : Bool :=
  let check (sv : List String) : Bool :=
    terminaComListaStr ("^" :: sv) window ||
    terminaComListaStr ("." :: sv) window ||
    terminaComListaStr (";" :: sv) window
  check ["esta", "lei", "entra", "em", "vigor"] ||
  check ["esta", "lei", "entrara", "em", "vigor"] ||
  check ["esta", "lei", "vigora", "a", "partir"] ||
  check ["esta", "lei", "complementar", "entra", "em", "vigor"] ||
  check ["esta", "lei", "complementar", "entrara", "em", "vigor"] ||
  check ["esta", "lei", "complementar", "vigora", "a", "partir"] ||
  check ["este", "decreto", "entra", "em", "vigor"] ||
  check ["este", "decreto", "entrara", "em", "vigor"] ||
  check ["esta", "resolucao", "entra", "em", "vigor"] ||
  check ["esta", "resolucao", "entrara", "em", "vigor"] ||
  check ["esta", "emenda", "entra", "em", "vigor"] ||
  check ["esta", "emenda", "entrara", "em", "vigor"] ||
  check ["a", "presente", "lei", "entra", "em", "vigor"] ||
  check ["a", "presente", "lei", "entrara", "em", "vigor"] ||
  check ["a", "presente", "lei", "complementar", "entra", "em", "vigor"] ||
  check ["a", "presente", "lei", "complementar", "entrara", "em", "vigor"]

private def ehAno4DigitosAlvo (s : String) : Bool :=
  match s.toList with
  | [d1, d2, d3, d4] =>
    BrLaw.Texto.ehDigitoAscii d1 && BrLaw.Texto.ehDigitoAscii d2 &&
    BrLaw.Texto.ehDigitoAscii d3 && BrLaw.Texto.ehDigitoAscii d4 &&
    (d1 == '1' || d1 == '2')
  | _ => false

private def ehAncoraVigenciaAlvo (w : String) : Bool :=
  w == "publicacao" || w == "efeitos" || w == "exercicio" ||
  w == "dias" || w == "meses" || ehAno4DigitosAlvo w

private def ehPalavraIncompletaVigenciaAlvo (w : String) : Bool :=
  w == "de" || w == "da" || w == "do" || w == "das" || w == "dos" ||
  w == "em" || w == "na" || w == "no" || w == "nas" || w == "nos" ||
  w == "a" || w == "ao" || w == "aos" || w == "as" || w == "o" || w == "os" ||
  w == "e" || w == "ou" || w == "para" || w == "por" || w == "com" ||
  w == "que" || w == "sua" || w == "seu" || w == "suas" || w == "seus" ||
  w == "partir" || w == "data" || w == "apos" || w == "dia"

private def processarVigenciaTokens
    (prevTail : List String)
    (vigAg vigAnc vigDang : Bool)
    (toks : List String) :
    Option (List String × Bool × Bool × Bool × Nat) :=
  let rec go
      (win : List String)
      (ag anc dang : Bool)
      (cnt : Nat)
      (rest : List String) :
      Option (List String × Bool × Bool × Bool × Nat) :=
    match rest with
    | [] => some (win, ag, anc, dang, cnt)
    | tok :: tail =>
      let win' := ultimasNPalavras 8 (win ++ [tok])
      if ag then
        if tok == "." || tok == ";" then
          if anc && !dang then
            go win' false false true (cnt + 1) tail
          else
            none
        else if tok == "?" || tok == "!" then
          none
        else if tok == ":" then
          go win' true anc true cnt tail
        else
          go win' true (anc || ehAncoraVigenciaAlvo tok) (ehPalavraIncompletaVigenciaAlvo tok) cnt tail
      else
        if terminaInicioVigenciaAlvo win' then
          go win' true false true cnt tail
        else
          go win' false false true cnt tail
  go (ultimasNPalavras 8 prevTail) vigAg vigAnc vigDang 0 toks

private def temClausulaRevogacaoFinalAlvo (ws : List String) : Bool :=
  contemSequenciaPalavras ["revogam", "se", "as", "disposicoes"] ws ||
  contemSequenciaPalavras ["revogadas", "as", "disposicoes"] ws ||
  contemSequenciaPalavras ["ficam", "revogadas", "as", "disposicoes"] ws

private def comprimentoFormulaPromulgacaoAlvo (ws : List String) : Nat :=
  if prefixoListaStr ["sanciono", "e", "promulgo", "a", "seguinte", "lei"] ws then 6
  else if prefixoListaStr ["sanciono", "a", "seguinte", "lei"] ws then 4
  else if prefixoListaStr ["promulgo", "a", "seguinte", "lei"] ws then 4
  else if prefixoListaStr ["decreta", "e", "eu", "sanciono"] ws then 4
  else 0

private def contarFormulasPromulgacaoAlvo (prefixLen : Nat) (ws : List String) : Nat :=
  let rec go (fuel idx acc : Nat) (rest : List String) : Nat :=
    match fuel, rest with
    | 0, _ => acc
    | _, [] => acc
    | fuel + 1, _ :: tail =>
      let m := comprimentoFormulaPromulgacaoAlvo rest
      if m > 0 then
        let nextAcc := if idx + m > prefixLen then acc + 1 else acc
        go fuel (idx + m) nextAcc (rest.drop m)
      else
        go fuel (idx + 1) acc tail
  go ws.length 0 0 ws

private def pularSeparadoresCorpoArtigoAlvo : List Char → List Char
  | c :: rest =>
    if ehEspacoHAlvo c || c == '.' || ehTracoAlvo c || c == ':' then
      pularSeparadoresCorpoArtigoAlvo rest
    else
      c :: rest
  | [] => []

/-- Linha classificada na varredura integral da norma-alvo para `remissao_artigo_inexistente`. -/
inductive LinhaNormaAlvo where
  | artigo (desig : Desig) (revogado : Bool) (vigCount : Nat) (temFechoRevogacao : Bool) (promulgacoes : Nat)
  | assinatura
  | texto (vigCount : Nat) (temFechoRevogacao : Bool) (temMarcadorRevogado : Bool) (promulgacoes : Nat)
  | invalida
deriving Repr, DecidableEq

/-- Estado compacto propagado entre partes UTF-8 contíguas da norma-alvo. -/
structure CursorNormaAlvo where
  curFragsRev : List (List Char)
  charCount : Nat
  lineCount : Nat
  prevRefArt : Bool
  prevTailWords : List String
  vigAguardando : Bool
  vigTemAncora : Bool
  vigUltimaDangling : Bool
deriving Repr, DecidableEq

/-- Estado inicial da varredura integral da norma-alvo. -/
def cursorNormaAlvoInicial : CursorNormaAlvo :=
  { curFragsRev := [], charCount := 0, lineCount := 0, prevRefArt := false,
    prevTailWords := ["^"], vigAguardando := false, vigTemAncora := false,
    vigUltimaDangling := true }

private def classificarLinhaNormaAlvo
    (prevRefArt : Bool)
    (prevTailWords : List String)
    (vigAg vigAnc vigDang : Bool)
    (cs : List Char) :
    LinhaNormaAlvo × List String × Bool × Bool × Bool :=
  if contemReticenciasAlvo cs || contemCaracterOcrAlvo cs then
    (.invalida, [], false, false, true)
  else
    let words := extrairPalavrasLinhaAlvo cs
    let crossWindow := prevTailWords ++ words
    if linhaInvalidaPalavrasAlvo words crossWindow then
      (.invalida, [], false, false, true)
    else if ehLinhaAssinaturaAlvo cs then
      if vigAg || contemCabecalhoArtigoEmbutidoAlvo cs ||
         contarFormulasPromulgacaoAlvo prevTailWords.length crossWindow > 0 ||
         words.any (fun w => w == "art" || w == "artigo" || w == "arts" || w == "artigos") then
        (.invalida, [], false, false, true)
      else
        (.assinatura, ultimasNPalavras 8 crossWindow, false, false, true)
    else
      match decodificarCabecalhoArtigoAlvoChars cs with
      | some (d, rAfterSuf) =>
        if vigAg || prevRefArt || ehRestoArtigoAmbiguoAlvo rAfterSuf ||
           contemCabecalhoArtigoEmbutidoAlvo rAfterSuf then
          (.invalida, [], false, false, true)
        else
          let bodyWords := extrairPalavrasLinhaAlvo (pularSeparadoresCorpoArtigoAlvo rAfterSuf)
          match processarVigenciaTokens ["^"] false false true bodyWords with
          | none => (.invalida, [], false, false, true)
          | some (nextTail, nAg, nAnc, nDang, vigCnt) =>
            let item := LinhaNormaAlvo.artigo
              d
              (contemMarcadorRevogadoAlvo cs)
              vigCnt
              (temClausulaRevogacaoFinalAlvo bodyWords)
              (contarFormulasPromulgacaoAlvo 0 bodyWords)
            (item, nextTail, nAg, nAnc, nDang)
      | none =>
        if ehCabecalhoSuspeitoAlvo cs || contemCabecalhoArtigoEmbutidoAlvo cs then
          (.invalida, [], false, false, true)
        else if words.isEmpty then
          let item := LinhaNormaAlvo.texto 0 false (contemMarcadorRevogadoAlvo cs) 0
          (item, prevTailWords, vigAg, vigAnc, vigDang)
        else
          match processarVigenciaTokens prevTailWords vigAg vigAnc vigDang words with
          | none => (.invalida, [], false, false, true)
          | some (nextTail, nAg, nAnc, nDang, vigCnt) =>
            let item := LinhaNormaAlvo.texto
              vigCnt
              (temClausulaRevogacaoFinalAlvo crossWindow)
              (contemMarcadorRevogadoAlvo cs)
              (contarFormulasPromulgacaoAlvo prevTailWords.length crossWindow)
            (item, nextTail, nAg, nAnc, nDang)

private def removerCRFinalFragsAlvo : List (List Char) → List (List Char)
  | [] => []
  | [] :: rest => removerCRFinalFragsAlvo rest
  | ('\r' :: cs) :: rest => cs :: rest
  | frags => frags

private def achatarLinhaFragsAlvo (fragsRev : List (List Char)) : List Char :=
  fragsRev.foldl (fun acc frag => frag.reverseAux acc) []

private def finalizarLinhaNormaAlvo
    (curFragsRev : List (List Char))
    (prevRefArt : Bool)
    (prevTailWords : List String)
    (vigAg vigAnc vigDang : Bool)
    (lineCount : Nat)
    (acc : List LinhaNormaAlvo) :
    Option (Bool × List String × Bool × Bool × Bool × Nat × List LinhaNormaAlvo) :=
  let nextLineCount := lineCount + 1
  if nextLineCount > maxLinhasRecorte then none
  else
    let ln := achatarLinhaFragsAlvo (removerCRFinalFragsAlvo curFragsRev)
    match classificarLinhaNormaAlvo prevRefArt prevTailWords vigAg vigAnc vigDang ln with
    | (.invalida, _, _, _, _) => none
    | (item, nextTail, nAg, nAnc, nDang) =>
      let nextRefArt :=
        if (pularEspacosHAlvo ln).isEmpty then prevRefArt
        else linhaAnteriorIndicaRefArtAlvo ln
      some (nextRefArt, nextTail, nAg, nAnc, nDang, nextLineCount, item :: acc)

private def avancarCharNormaAlvo
    (acc : Option (CursorNormaAlvo × List Char × List LinhaNormaAlvo))
    (c : Char) :
    Option (CursorNormaAlvo × List Char × List LinhaNormaAlvo) :=
  match acc with
  | none => none
  | some (st, curRev, emitRev) =>
    let nextCharCount := st.charCount + 1
    if nextCharCount > maxCodepointsRecorte then none
    else if c == '\n' then
      let frags := if curRev.isEmpty then st.curFragsRev else curRev :: st.curFragsRev
      match finalizarLinhaNormaAlvo frags st.prevRefArt st.prevTailWords
              st.vigAguardando st.vigTemAncora st.vigUltimaDangling st.lineCount emitRev with
      | none => none
      | some (nRefArt, nTail, nAg, nAnc, nDang, nLines, nEmitRev) =>
        some ({ curFragsRev := [], charCount := nextCharCount, lineCount := nLines,
                prevRefArt := nRefArt, prevTailWords := nTail,
                vigAguardando := nAg, vigTemAncora := nAnc, vigUltimaDangling := nDang }, [], nEmitRev)
    else
      some ({ st with charCount := nextCharCount }, c :: curRev, emitRev)

/-- Processa uma parte UTF-8 contígua da norma-alvo a partir de `st`. -/
def escanearParteNormaAlvo
    (st : CursorNormaAlvo) (p : String) :
    Option (CursorNormaAlvo × List LinhaNormaAlvo) :=
  match parteSemQuebra p with
  | some (frag, n) =>
    let nextCharCount := st.charCount + n
    if nextCharCount > maxCodepointsRecorte then none
    else
      let nextFrags := if frag.isEmpty then st.curFragsRev else frag :: st.curFragsRev
      some ({ st with curFragsRev := nextFrags, charCount := nextCharCount }, [])
  | none =>
    match (BrLaw.Texto.stringToChars p).foldl avancarCharNormaAlvo (some (st, [], [])) with
    | none => none
    | some (st', curRev, emitRev) =>
      let nextFrags := if curRev.isEmpty then st'.curFragsRev else curRev :: st'.curFragsRev
      some ({ st' with curFragsRev := nextFrags }, emitRev.reverse)

/-- Compõe `escanearParteNormaAlvo` sobre partes UTF-8 contíguas da norma-alvo. -/
def escanearPartesNormaAlvo
    (st : CursorNormaAlvo) :
    List String → Option (CursorNormaAlvo × List LinhaNormaAlvo)
  | [] => some (st, [])
  | p :: ps =>
    match escanearParteNormaAlvo st p with
    | none => none
    | some (st', emitidas) =>
      match escanearPartesNormaAlvo st' ps with
      | none => none
      | some (stFinal, resto) => some (stFinal, emitidas ++ resto)

/-- Finaliza eventual linha pendente ao término do texto completo da norma-alvo. -/
def finalizarScanNormaAlvo (st : CursorNormaAlvo) : Option (Option LinhaNormaAlvo) :=
  if st.charCount == 0 then none
  else if st.curFragsRev.isEmpty then
    if st.vigAguardando then none else some none
  else
    match finalizarLinhaNormaAlvo st.curFragsRev st.prevRefArt st.prevTailWords
            st.vigAguardando st.vigTemAncora st.vigUltimaDangling st.lineCount [] with
    | none => none
    | some (_, _, nAg, _, _, _, [ultima]) =>
      if nAg then none else some (some ultima)
    | some _ => none

/-- Escaneia integralmente o snapshot textual da norma-alvo. -/
def escanearTextoCompletoAlvo (ev : FonteTrecho) : Option (CursorNormaAlvo × List LinhaNormaAlvo) :=
  match ev.partesTexto with
  | none => none
  | some partes =>
    match escanearPartesNormaAlvo cursorNormaAlvoInicial partes with
    | none => none
    | some (stFinal, emitidas) =>
      match finalizarScanNormaAlvo stFinal with
      | none => none
      | some none => some (stFinal, emitidas)
      | some (some ultima) => some (stFinal, emitidas ++ [ultima])

theorem escanearParteNormaAlvo_sem_quebra
    {st : CursorNormaAlvo} {p : String} {frag : List Char} {n : Nat}
    (hParte : parteSemQuebra p = some (frag, n))
    (hNonEmpty : frag.isEmpty = false)
    (hLim : (st.charCount + n > maxCodepointsRecorte) = false) :
    escanearParteNormaAlvo st p =
      some ({ st with curFragsRev := frag :: st.curFragsRev, charCount := st.charCount + n }, []) := by
  simp [escanearParteNormaAlvo, hParte, hNonEmpty, hLim]

theorem escanearParteNormaAlvo_nonempty
    {st st' : CursorNormaAlvo} {p : String} {emitidas : List LinhaNormaAlvo}
    (hScan : escanearParteNormaAlvo st p = some (st', emitidas))
    (hChar : st.charCount ≠ st'.charCount) :
    (!p.isEmpty) = true := by
  cases hp : p.isEmpty with
  | false => rfl
  | true =>
    have hEmpty : p = "" := String.isEmpty_iff.mp hp
    subst hEmpty
    simp [escanearParteNormaAlvo, parteSemQuebra, parteSemQuebra.go,
          BrLaw.Texto.stringToChars, BrLaw.Texto.stringToChars.go] at hScan
    exact absurd (congrArg CursorNormaAlvo.charCount hScan.2.1) hChar

theorem escanearPartesNormaAlvo_nil_nonempty (st : CursorNormaAlvo) :
    escanearPartesNormaAlvo st [] = some (st, []) ∧
    ([] : List String).all (fun p => !p.isEmpty) = true :=
  ⟨rfl, rfl⟩

theorem escanearPartesNormaAlvo_cons_nonempty
    {st st1 stFinal : CursorNormaAlvo} {p : String} {ps : List String}
    {emitidas resto : List LinhaNormaAlvo}
    (hHead : escanearParteNormaAlvo st p = some (st1, emitidas))
    (hChar : st.charCount ≠ st1.charCount)
    (hTail : escanearPartesNormaAlvo st1 ps = some (stFinal, resto) ∧
             ps.all (fun q => !q.isEmpty) = true) :
    escanearPartesNormaAlvo st (p :: ps) = some (stFinal, emitidas ++ resto) ∧
    (p :: ps).all (fun q => !q.isEmpty) = true := by
  refine ⟨?_, ?_⟩
  · simp [escanearPartesNormaAlvo, hHead, hTail.1]
  · simp [List.all, escanearParteNormaAlvo_nonempty hHead hChar, hTail.2]

private def estritamenteCrescenteDesig : List (Desig × Bool × Nat × Bool) → Bool
  | [] => true
  | [_] => true
  | (d1, _, _, _) :: (d2, r2, v2, rv2) :: rest =>
    d1 < d2 && estritamenteCrescenteDesig ((d2, r2, v2, rv2) :: rest)

private def atreeDeArtigosOrdenados (xs : List (Desig × Bool)) : BrLaw.ATree :=
  let rec go (fuel : Nat) (ys : List (Desig × Bool)) : BrLaw.ATree :=
    match fuel, ys with
    | _, [] => .leaf
    | 0, _ => .leaf
    | fuel + 1, _ =>
      let mid := ys.length / 2
      let esq := ys.take mid
      match ys.drop mid with
      | [] => .leaf
      | (d, rev) :: dir =>
        let art : BrLaw.Artigo := {
          num := d
          revogado := rev
          paragrafosEnumerados := false
          paragrafos := .leaf
          paragrafosRevogados := .leaf
          incisosEnumerados := false
          incisos := .leaf
          incisosRevogados := .leaf
        }
        .node (go fuel esq) art (go fuel dir)
  go (xs.length + 1) xs

private def agregarArtigosNormaAlvo (linhas : List LinhaNormaAlvo) :
    Option (List (Desig × Bool × Nat × Bool)) :=
  let rec go
      (rest : List LinhaNormaAlvo)
      (viuAssinatura : Bool)
      (enactingCount : Nat)
      (atual : Option (Desig × Bool × Nat × Bool))
      (accRev : List (Desig × Bool × Nat × Bool)) :
      Option (List (Desig × Bool × Nat × Bool)) :=
    match rest with
    | [] =>
      if enactingCount > 1 then none
      else
        let finalRev := match atual with | some a => a :: accRev | none => accRev
        some finalRev.reverse
    | .invalida :: _ => none
    | .assinatura :: tail =>
      let accNext := match atual with | some a => a :: accRev | none => accRev
      go tail true enactingCount none accNext
    | .artigo d rev vigCnt temRev promCnt :: tail =>
      let nextEnacting := enactingCount + promCnt
      if viuAssinatura || nextEnacting > 1 then none
      else
        let accNext := match atual with | some a => a :: accRev | none => accRev
        go tail false nextEnacting (some (d, rev, vigCnt, temRev)) accNext
    | .texto vigCnt temRev temMarcRev promCnt :: tail =>
      let nextEnacting := enactingCount + promCnt
      if nextEnacting > 1 then none
      else if viuAssinatura then
        if vigCnt > 0 || promCnt > 0 then none
        else go tail true nextEnacting none accRev
      else
        match atual with
        | none =>
          if vigCnt > 0 then none
          else go tail false nextEnacting none accRev
        | some (d, rev, v, rv) =>
          go tail false nextEnacting (some (d, rev || temMarcRev, v + vigCnt, rv || temRev)) accRev
  go linhas false 0 none []

private def fechoTerminalValido (artigos : List (Desig × Bool × Nat × Bool)) : Bool :=
  let vigTotal := artigos.foldl (fun acc (_, _, vc, _) => acc + vc) 0
  if vigTotal != 1 then false
  else
    match artigos.reverse with
    | [] => false
    | (_, _, vLast, rvLast) :: rest =>
      if vLast == 1 then true
      else if rvLast then
        match rest with
        | (_, _, vPrev, _) :: _ => vPrev == 1
        | [] => false
      else false

/-- Verifica cobertura integral, fecho terminal, ordem estrita e ausência do artigo citado
    na norma-alvo por meio de `BrLaw.avaliar ... = .artigoInexistente`. -/
def verificarTextoCompletoAlvoLinhas
    (stFinal : CursorNormaAlvo)
    (linhas : List LinhaNormaAlvo)
    (evTextoAlvo : FonteTrecho)
    (artigoEsperado paragrafoEsperado : Desig) : Bool :=
  if stFinal.charCount == 0 then false
  else
    let expectedLinhaFim :=
      if stFinal.curFragsRev.isEmpty then stFinal.lineCount
      else stFinal.lineCount + 1
    if evTextoAlvo.inicio != 0 || evTextoAlvo.linhaInicio != 1 ||
       evTextoAlvo.fim != stFinal.charCount || evTextoAlvo.linhaFim != expectedLinhaFim then
      false
    else
      match agregarArtigosNormaAlvo linhas with
      | none => false
      | some artigos =>
        if artigos.isEmpty || !estritamenteCrescenteDesig artigos || !fechoTerminalValido artigos then
          false
        else
          let pares := artigos.map (fun (d, rev, _, _) => (d, rev))
          if pares.any (fun (d, _) => d == artigoEsperado) then false
          else
            let norma : BrLaw.Norma := {
              revogada := false
              artigos := atreeDeArtigosOrdenados pares
              somenteOriginal := .leaf
              anexos := .leaf
              verificavel := true
              anexosOpacos := false
            }
            let rem : BrLaw.Remissao := {
              id := 1
              artigo := artigoEsperado
              paragrafo := paragrafoEsperado
              inciso := 0
            }
            BrLaw.avaliar norma rem == .artigoInexistente

/-- Verifica o vínculo de catálogo e a decodificação estrita da citação para
    `remissao_artigo_inexistente`. -/
def verificarCitacaoRemissaoArtigoInexistente
    (evCit evTextoAlvo : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (artigoEsperado paragrafoEsperado : Desig) : Bool :=
  if artigoEsperado == 0 then false
  else
    match decodificarRegistroCatalogo catOrigem,
          decodificarRegistroCatalogo catAlvo with
    | some orig, some alvo =>
      if orig.urn == alvo.urn || orig.sourceId == alvo.sourceId then false
      else if evCit.snapshot != "txt/" ++ toString orig.sourceId ++ ".txt" then false
      else if !trechoPertenceAoRegistro evTextoAlvo alvo || evTextoAlvo.ponteiroJson != "" then false
      else if evTextoAlvo.inicio != 0 || evTextoAlvo.linhaInicio != 1 then false
      else if evTextoAlvo.snapshot != "txt/" ++ toString alvo.sourceId ++ ".txt" then false
      else
        match trechoTextoEstritoPertenceAoRegistro evCit orig with
        | none => false
        | some txtCit =>
          match decodificarCitacao txtCit with
          | some cit =>
            cit.alvo == alvo.chave &&
            cit.artigo == artigoEsperado &&
            cit.paragrafo == paragrafoEsperado &&
            dataEscritaConfereComCatalogo cit.dataEscrita alvo
          | none => false
    | _, _ => false

/-- Verifica `remissao_artigo_inexistente` diretamente no kernel sobre a citação explícita,
    os registros de catálogo de origem/alvo e a varredura integral do snapshot textual da
    norma-alvo (com cobertura estruturada não vazia, fecho terminal e ausência de truncamento,
    anexos ou cabeçalhos ambíguos), avaliando `BrLaw.avaliar ... = .artigoInexistente`. -/
def checkRemissaoArtigoInexistente
    (evCit : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (evTextoAlvo : FonteTrecho)
    (artigoEsperado paragrafoEsperado : Desig) : Bool :=
  if !verificarCitacaoRemissaoArtigoInexistente evCit evTextoAlvo catOrigem catAlvo artigoEsperado paragrafoEsperado then
    false
  else
    match escanearTextoCompletoAlvo evTextoAlvo with
    | none => false
    | some (stFinal, linhas) =>
      verificarTextoCompletoAlvoLinhas stFinal linhas evTextoAlvo artigoEsperado paragrafoEsperado

def RemissaoArtigoInexistenteConfere
    (evCit : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (evTextoAlvo : FonteTrecho)
    (artigoEsperado paragrafoEsperado : Desig) : Prop :=
  checkRemissaoArtigoInexistente evCit catOrigem catAlvo evTextoAlvo artigoEsperado paragrafoEsperado = true

instance (evCit : FonteTrecho) (catOrigem catAlvo : EvidenciaCatalogo)
    (evTextoAlvo : FonteTrecho) (artigoEsperado paragrafoEsperado : Desig) :
    Decidable (RemissaoArtigoInexistenteConfere evCit catOrigem catAlvo evTextoAlvo artigoEsperado paragrafoEsperado) :=
  inferInstanceAs (Decidable (_ = true))

theorem remissaoArtigoInexistenteConfere_of_partes
    {evCit evTextoAlvo : FonteTrecho} {partes : List String}
    {catOrigem catAlvo : EvidenciaCatalogo}
    {stFinal : CursorNormaAlvo}
    {emitidas : List LinhaNormaAlvo}
    {ultima? : Option LinhaNormaAlvo}
    {artigoEsperado paragrafoEsperado : Desig}
    (hPartes : evTextoAlvo.partesTexto = some partes)
    (hScan : escanearPartesNormaAlvo cursorNormaAlvoInicial partes = some (stFinal, emitidas))
    (hFim : finalizarScanNormaAlvo stFinal = some ultima?)
    (hCit : verificarCitacaoRemissaoArtigoInexistente evCit evTextoAlvo catOrigem catAlvo artigoEsperado paragrafoEsperado = true)
    (hAlvo : verificarTextoCompletoAlvoLinhas stFinal
      (match ultima? with | none => emitidas | some u => emitidas ++ [u])
      evTextoAlvo artigoEsperado paragrafoEsperado = true) :
    RemissaoArtigoInexistenteConfere evCit catOrigem catAlvo evTextoAlvo artigoEsperado paragrafoEsperado := by
  cases ultima? with
  | none =>
    simp [RemissaoArtigoInexistenteConfere, checkRemissaoArtigoInexistente,
          escanearTextoCompletoAlvo, hPartes, hScan, hFim, hCit, hAlvo]
  | some u =>
    simp [RemissaoArtigoInexistenteConfere, checkRemissaoArtigoInexistente,
          escanearTextoCompletoAlvo, hPartes, hScan, hFim, hCit, hAlvo]

private def dividirLinhasCabecalho (cs : List Char) : List (List Char) :=
  let rec go (rem cur : List Char) (acc : List (List Char)) : List (List Char) :=
    match rem with
    | [] => (cur.reverse :: acc).reverse
    | '\n' :: rest => go rest [] (cur.reverse :: acc)
    | '\r' :: rest => go rest cur acc
    | c :: rest => go rest (c :: cur) acc
  go cs [] []

private def ehDigitoRomanoMaiusculoCabecalho (c : Char) : Bool :=
  c == 'I' || c == 'V' || c == 'X' || c == 'L' || c == 'C' || c == 'D' || c == 'M'

private def iniciaMarcadorSubdispositivoCabecalho (cs : List Char) : Bool :=
  let semEsp := pularEspacosHAlvo cs
  let bareAlinea :=
    match semEsp with
    | c :: ')' :: _ => 'a' <= c && c <= 'z'
    | _ => false
  let bareRomano :=
    let roms := semEsp.takeWhile ehDigitoRomanoMaiusculoCabecalho
    if roms.isEmpty then false
    else
      match pularEspacosHAlvo (semEsp.drop roms.length) with
      | '-' :: _ | '–' :: _ | '—' :: _ => true
      | _ => false
  if bareAlinea || bareRomano then true
  else
    let semSim := semEsp.dropWhile (fun c =>
      c != '§' && !(BrLaw.Texto.ehLetraLatina c || BrLaw.Texto.ehDigitoAscii c))
    match semSim with
    | '§' :: _ => true
    | _ =>
      match consumirPrefixoSemAcentoAlvo ['p', 'a', 'r', 'a', 'g', 'r', 'a', 'f', 'o'] semSim with
      | some (sp :: rest) =>
        if !ehEspacoHAlvo sp then false
        else
          let r := pularEspacosHAlvo rest
          match r with
          | d :: _ =>
            if BrLaw.Texto.ehDigitoAscii d then true
            else
              match consumirPrefixoSemAcentoAlvo ['u', 'n', 'i', 'c', 'o'] r with
              | some (nxt :: _) => !BrLaw.Texto.ehLetraLatina nxt
              | some [] => true
              | none => false
          | [] => false
      | _ =>
        match consumirPrefixoSemAcentoAlvo ['i', 'n', 'c', 'i', 's', 'o'] semSim with
        | some (sp :: rest) =>
          if !ehEspacoHAlvo sp then false
          else
            match pularEspacosHAlvo rest with
            | c :: _ => BrLaw.Texto.ehDigitoAscii c || BrLaw.Texto.ehLetraLatina c
            | [] => false
        | _ =>
          match consumirPrefixoSemAcentoAlvo ['a', 'l', 'i', 'n', 'e', 'a'] semSim with
          | some (sp :: rest) =>
            if !ehEspacoHAlvo sp then false
            else
              match pularEspacosHAlvo rest with
              | '"' :: _ | '\'' :: _ | '“' :: _ | '‘' :: _ => true
              | c :: _ => BrLaw.Texto.ehLetraLatina c
              | [] => false
          | _ => false

private def cabecalhoEmLinhaPropria (antesCabecalho : List Char) : Bool :=
  match (dividirLinhasCabecalho antesCabecalho).reverse with
  | [] => true
  | ultima :: _ => ultima.all ehEspacoHAlvo

private def contemSubdispositivoEmbutidoCabecalho (cs : List Char) : Bool :=
  let rec go : List Char → Bool
    | [] => false
    | c :: rest =>
      if c == '.' || c == ';' || c == ':' || c == '!' || c == '?' then
        if iniciaMarcadorSubdispositivoCabecalho rest then true
        else go rest
      else
        go rest
  go cs

private def contemClausulaPromulgacaoCabecalho (toks : List Tok) : Bool :=
  match toks with
  | [] => false
  | .word "sanciono" :: .word "a" :: .word "seguinte" :: _ => true
  | .word "sanciono" :: .word "a" :: .word "presente" :: _ => true
  | .word "promulgo" :: .word "a" :: .word "seguinte" :: _ => true
  | .word "promulgo" :: .word "a" :: .word "presente" :: _ => true
  | .word "aprovou" :: .word "a" :: .word "seguinte" :: _ => true
  | .word "faco" :: .word "saber" :: _ => true
  | .word "decreta" :: .sym ':' :: _ => true
  | .word "resolve" :: .sym ':' :: _ => true
  | _ :: rest => contemClausulaPromulgacaoCabecalho rest

private def generoCabecalhoCompativel (tipo : TipoNormaSigla) (s : String) : Bool :=
  match tokenizarTexto s with
  | .sym '(' :: .word rev :: _ =>
    match tipo with
    | .dec | .dl => rev == "revogado"
    | .lo | .lc | .lom | .elo | .res => rev == "revogada"
  | _ => false

private def prefixoAntesCabecalhoSemDispositivo (cs : List Char) : Bool :=
  cabecalhoEmLinhaPropria cs &&
  !contemClausulaPromulgacaoCabecalho (tokenizarTexto (String.ofList cs)) &&
  (dividirLinhasCabecalho cs).all (fun ln =>
    !ehCabecalhoSuspeitoAlvo ln &&
    !contemCabecalhoArtigoEmbutidoAlvo ln &&
    !iniciaMarcadorSubdispositivoCabecalho ln &&
    !contemSubdispositivoEmbutidoCabecalho ln)

/-- Verifica o fato mais estrito de que a norma de origem cita a norma-alvo (com acordo
    estrito de data escrita vs. catálogo) e o prefixo pré-artigo do cabeçalho consolidado
    da norma-alvo informa revogação pela chave `revogadoraEsperada`. Não comprova cláusula
    operativa de revogação, data de revogação nem vigência na data de corte. -/
def checkRemissaoCabecalhoRevogacao
    (evRemissao : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (evPrefixoAlvo evCabecalho : FonteTrecho)
    (artigoEsperado paragrafoEsperado : Desig)
    (revogadoraEsperada : ChaveNorma) : Bool :=
  if revogadoraEsperada.numero == 0 || revogadoraEsperada.ano < 1800 || revogadoraEsperada.ano > 2999 then
    false
  else
    match decodificarRegistroCatalogo catOrigem,
          decodificarRegistroCatalogo catAlvo with
    | some orig, some alvo =>
      if orig.urn == alvo.urn || orig.sourceId == alvo.sourceId || orig.chave == alvo.chave then false
      else if evRemissao.snapshot != "txt/" ++ toString orig.sourceId ++ ".txt" then false
      else if evCabecalho.snapshot != "txt/" ++ toString alvo.sourceId ++ ".txt" then false
      else if !mesmoTexto evPrefixoAlvo evCabecalho then false
      else if evPrefixoAlvo.inicio != 0 || evPrefixoAlvo.linhaInicio != 1 then false
      else if evPrefixoAlvo.fim != evCabecalho.fim || evCabecalho.fim > 800 then false
      else
        match trechoTextoEstritoPertenceAoRegistro evRemissao orig,
              trechoTextoEstritoPertenceAoRegistro evPrefixoAlvo alvo,
              trechoTextoEstritoPertenceAoRegistro evCabecalho alvo with
        | some txtCit, some txtPref, some txtCab =>
          let prefChars := BrLaw.Texto.stringToChars txtPref
          let cabChars := BrLaw.Texto.stringToChars txtCab
          if prefChars.drop evCabecalho.inicio != cabChars then false
          else if !prefixoAntesCabecalhoSemDispositivo (prefChars.take evCabecalho.inicio) then false
          else if !generoCabecalhoCompativel alvo.chave.tipo txtCab then false
          else
            match decodificarCitacao txtCit, decodificarCabecalhoRevogacao txtCab with
            | some cit, some evCab =>
              cit.alvo == alvo.chave &&
              cit.artigo == artigoEsperado &&
              cit.paragrafo == paragrafoEsperado &&
              dataEscritaConfereComCatalogo cit.dataEscrita alvo &&
              evCab.origem == .cabecalhoConsolidado &&
              evCab.artigo == 0 &&
              evCab.dataEscrita == none &&
              evCab.alvo == revogadoraEsperada &&
              evCab.alvo != alvo.chave &&
              evCab.alvo != orig.chave
            | _, _ => false
        | _, _, _ => false
    | _, _ => false

def RemissaoCabecalhoRevogacaoConfere
    (evRemissao : FonteTrecho)
    (catOrigem catAlvo : EvidenciaCatalogo)
    (evPrefixoAlvo evCabecalho : FonteTrecho)
    (artigoEsperado paragrafoEsperado : Desig)
    (revogadoraEsperada : ChaveNorma) : Prop :=
  checkRemissaoCabecalhoRevogacao evRemissao catOrigem catAlvo evPrefixoAlvo evCabecalho
    artigoEsperado paragrafoEsperado revogadoraEsperada = true

instance (evRemissao : FonteTrecho) (catOrigem catAlvo : EvidenciaCatalogo)
    (evPrefixoAlvo evCabecalho : FonteTrecho)
    (artigoEsperado paragrafoEsperado : Desig) (revogadoraEsperada : ChaveNorma) :
    Decidable (RemissaoCabecalhoRevogacaoConfere evRemissao catOrigem catAlvo
      evPrefixoAlvo evCabecalho artigoEsperado paragrafoEsperado revogadoraEsperada) :=
  inferInstanceAs (Decidable (_ = true))

end BrLaw.Evidencia
