import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Remissoes
import BrLaw.Regras.Valores

namespace BrLaw.Evidencia

/-- Evidência verificada pelo kernel: o trecho citado decodifica exatamente para
    `(dia, mes, ano)` na gramática estrita e a data não existe no calendário. -/
def DataExtraidaConfere (ev : FonteTrecho) (dia mes ano : Nat) : Prop :=
  ev.papel = "data_citada" ∧
  ev.tipoFonte = .textoExtraido ∧
  ev.ponteiroJson = "" ∧
  BrLaw.Texto.decodificarDataExtenso ev.trechoExato = some (dia, mes, ano) ∧
  BrLaw.Texto.dataValida dia mes ano = false

instance (ev : FonteTrecho) (dia mes ano : Nat) :
    Decidable (DataExtraidaConfere ev dia mes ano) :=
  inferInstanceAs
    (Decidable (ev.papel = "data_citada" ∧
      ev.tipoFonte = .textoExtraido ∧
      ev.ponteiroJson = "" ∧
      BrLaw.Texto.decodificarDataExtenso ev.trechoExato = some (dia, mes, ano) ∧
      BrLaw.Texto.dataValida dia mes ano = false))

/-- Evidência verificada pelo kernel: o trecho citado decodifica exatamente para o par `(p1, p2)`
    na gramática estrita de palavras latinas e `palavrasRepetidas [p1, p2] = [0]`. -/
def PalavraRepetidaExtraidaConfere (ev : FonteTrecho) (p1 p2 : String) : Prop :=
  BrLaw.Texto.decodificarParPalavras ev.trechoExato = some (p1, p2) ∧
  BrLaw.Texto.palavrasRepetidas [p1, p2] = [0]

instance (ev : FonteTrecho) (p1 p2 : String) :
    Decidable (PalavraRepetidaExtraidaConfere ev p1 p2) :=
  inferInstanceAs
    (Decidable (BrLaw.Texto.decodificarParPalavras ev.trechoExato = some (p1, p2) ∧
      BrLaw.Texto.palavrasRepetidas [p1, p2] = [0]))

/-- Evidência verificada pelo kernel: campos canônicos `/data` e `/data_publicacao` do mesmo
    registro de catálogo decodificam para `(dataSancao, dataPublicacao)` e publicação < sanção. -/
def PublicacaoAnteriorSancaoExtraidaConfere
    (evSancao evPublicacao : FonteTrecho) (dataSancao dataPublicacao : Nat) : Prop :=
  evSancao.papel = "metadado_sancao" ∧
  evSancao.ponteiroJson = "/data" ∧
  evPublicacao.papel = "metadado_publicacao" ∧
  evPublicacao.ponteiroJson = "/data_publicacao" ∧
  mesmoCatalogo evSancao evPublicacao = true ∧
  BrLaw.Texto.decodificarCampoDataCatalogo "data" evSancao.trechoExato = some dataSancao ∧
  BrLaw.Texto.decodificarCampoDataCatalogo "data_publicacao" evPublicacao.trechoExato = some dataPublicacao ∧
  BrLaw.Regras.publicacaoAnteriorSancao dataSancao dataPublicacao = true

instance (evSancao evPublicacao : FonteTrecho) (dataSancao dataPublicacao : Nat) :
    Decidable (PublicacaoAnteriorSancaoExtraidaConfere evSancao evPublicacao dataSancao dataPublicacao) :=
  inferInstanceAs
    (Decidable (evSancao.papel = "metadado_sancao" ∧
      evSancao.ponteiroJson = "/data" ∧
      evPublicacao.papel = "metadado_publicacao" ∧
      evPublicacao.ponteiroJson = "/data_publicacao" ∧
      mesmoCatalogo evSancao evPublicacao = true ∧
      BrLaw.Texto.decodificarCampoDataCatalogo "data" evSancao.trechoExato = some dataSancao ∧
      BrLaw.Texto.decodificarCampoDataCatalogo "data_publicacao" evPublicacao.trechoExato = some dataPublicacao ∧
      BrLaw.Regras.publicacaoAnteriorSancao dataSancao dataPublicacao = true))

/-- Evidência verificada pelo kernel: trecho de prazo com verbo gatilho + campo `/data_publicacao`
    da mesma norma decodificam para `(prazo, publicacao)` e o prazo já estava vencido. -/
def PrazoVencidoExtraidoConfere
    (evPrazo evPublicacao : FonteTrecho) (prazo publicacao : Nat) : Prop :=
  evPrazo.papel = "prazo_citado" ∧
  evPrazo.tipoFonte = .textoExtraido ∧
  evPrazo.ponteiroJson = "" ∧
  evPublicacao.papel = "data_publicacao" ∧
  evPublicacao.tipoFonte = .catalogoSapl ∧
  evPublicacao.ponteiroJson = "/data_publicacao" ∧
  mesmaFonteTextoCatalogo evPrazo evPublicacao = true ∧
  BrLaw.Texto.decodificarPrazoExtenso evPrazo.trechoExato = some prazo ∧
  BrLaw.Texto.decodificarCampoDataCatalogo "data_publicacao" evPublicacao.trechoExato = some publicacao ∧
  BrLaw.Texto.prazoVencidoNaPublicacao prazo publicacao = true

instance (evPrazo evPublicacao : FonteTrecho) (prazo publicacao : Nat) :
    Decidable (PrazoVencidoExtraidoConfere evPrazo evPublicacao prazo publicacao) :=
  inferInstanceAs
    (Decidable (evPrazo.papel = "prazo_citado" ∧
      evPrazo.tipoFonte = .textoExtraido ∧
      evPrazo.ponteiroJson = "" ∧
      evPublicacao.papel = "data_publicacao" ∧
      evPublicacao.tipoFonte = .catalogoSapl ∧
      evPublicacao.ponteiroJson = "/data_publicacao" ∧
      mesmaFonteTextoCatalogo evPrazo evPublicacao = true ∧
      BrLaw.Texto.decodificarPrazoExtenso evPrazo.trechoExato = some prazo ∧
      BrLaw.Texto.decodificarCampoDataCatalogo "data_publicacao" evPublicacao.trechoExato = some publicacao ∧
      BrLaw.Texto.prazoVencidoNaPublicacao prazo publicacao = true))

/-- Evidência verificada pelo kernel para `vigencia_anterior_sancao`:
    a cláusula de vigência no texto extraído decodifica para `(v.dataVigencia, v.declaraRetroatividade)`,
    a data de assinatura interna no mesmo texto decodifica para `v.dataAssinaturaTexto`,
    o campo canônico `/data` do catálogo SAPL da mesma norma decodifica para `v.dataSancaoCatalogo`,
    e `BrLaw.Regras.vigenciaAnteriorSancao v = true`. -/
def VigenciaAnteriorSancaoExtraidaConfere
    (evVigencia evAssinatura evSancao : FonteTrecho)
    (v : BrLaw.Regras.ClausulaVigenciaFixa) : Prop :=
  evVigencia.papel = "clausula_vigencia" ∧
  evVigencia.tipoFonte = .textoExtraido ∧
  evVigencia.ponteiroJson = "" ∧
  evAssinatura.papel = "data_assinatura_texto" ∧
  evAssinatura.tipoFonte = .textoExtraido ∧
  evAssinatura.ponteiroJson = "" ∧
  evSancao.papel = "data_sancao_catalogo" ∧
  evSancao.tipoFonte = .catalogoSapl ∧
  evSancao.ponteiroJson = "/data" ∧
  mesmoTexto evVigencia evAssinatura = true ∧
  mesmaFonteTextoCatalogo evVigencia evSancao = true ∧
  BrLaw.Texto.decodificarClausulaVigenciaFixa evVigencia.trechoExato =
    some (v.dataVigencia, v.declaraRetroatividade) ∧
  BrLaw.Texto.decodificarDataAssinaturaTexto evAssinatura.trechoExato =
    some v.dataAssinaturaTexto ∧
  BrLaw.Texto.decodificarCampoDataCatalogo "data" evSancao.trechoExato =
    some v.dataSancaoCatalogo ∧
  BrLaw.Regras.vigenciaAnteriorSancao v = true

instance (evVigencia evAssinatura evSancao : FonteTrecho)
    (v : BrLaw.Regras.ClausulaVigenciaFixa) :
    Decidable (VigenciaAnteriorSancaoExtraidaConfere evVigencia evAssinatura evSancao v) := by
  unfold VigenciaAnteriorSancaoExtraidaConfere
  infer_instance

/-- Decodifica par numeral/extenso com evidência opcional de `/data` da mesma norma. -/
def decodificarParNumeralEvidencia
    (evNumeral : FonteTrecho) (evDataNorma : Option FonteTrecho) :
    Option (BrLaw.Texto.UnidadeNumeral × Nat × Nat) :=
  if evNumeral.papel != "numeral_extenso" ||
     evNumeral.tipoFonte != .textoExtraido ||
     evNumeral.ponteiroJson != "" then
    none
  else
    match evDataNorma with
    | none => BrLaw.Texto.decodificarParNumeral evNumeral.trechoExato none
    | some evData =>
      if evData.papel != "data_norma" ||
         evData.tipoFonte != .catalogoSapl ||
         evData.ponteiroJson != "/data" ||
         !mesmaFonteTextoCatalogo evNumeral evData then
        none
      else
        match BrLaw.Texto.decodificarCampoDataCatalogo "data" evData.trechoExato with
        | some d => BrLaw.Texto.decodificarParNumeral evNumeral.trechoExato (some d)
        | none => none

/-- Evidência verificada pelo kernel: par numeral/extenso decodifica para `(unidade, numerico, porExtenso)`
    (usando `/data` da mesma norma quando exigido pela moeda histórica) e os valores divergem. -/
def NumeralExtensoDivergenteExtraidoConfere
    (evNumeral : FonteTrecho) (evDataNorma : Option FonteTrecho)
    (unidade : BrLaw.Texto.UnidadeNumeral) (numerico porExtenso : Nat) : Prop :=
  decodificarParNumeralEvidencia evNumeral evDataNorma = some (unidade, numerico, porExtenso) ∧
  numerico ≠ porExtenso

instance (evNumeral : FonteTrecho) (evDataNorma : Option FonteTrecho)
    (unidade : BrLaw.Texto.UnidadeNumeral) (numerico porExtenso : Nat) :
    Decidable (NumeralExtensoDivergenteExtraidoConfere evNumeral evDataNorma unidade numerico porExtenso) :=
  inferInstanceAs
    (Decidable (decodificarParNumeralEvidencia evNumeral evDataNorma = some (unidade, numerico, porExtenso) ∧
      numerico ≠ porExtenso))

/-- Decodifica bloco contíguo de crédito adicional a partir de `FonteTrecho`
    (suportando `trechoExato` ou `trechoPartes`). -/
def decodificarBlocoCreditoEvidencia (evBloco : FonteTrecho) : Option (Nat × List Nat) :=
  match evBloco.partesTexto with
  | none => none
  | some partes => BrLaw.Texto.decodificarBlocoCreditoPartes partes

/-- Evidência verificada pelo kernel: bloco contíguo de crédito adicional decodifica para
    `(declarado, parcelas)` com fechamento TOTAL = declarado e `somaConfere = false`. -/
def CreditoAdicionalSomaIncorretaExtraidaConfere
    (evBloco : FonteTrecho) (declarado : Nat) (parcelas : List Nat) : Prop :=
  evBloco.papel = "bloco_credito" ∧
  evBloco.tipoFonte = .textoExtraido ∧
  evBloco.ponteiroJson = "" ∧
  decodificarBlocoCreditoEvidencia evBloco = some (declarado, parcelas) ∧
  BrLaw.Regras.somaConfere declarado parcelas = false

instance (evBloco : FonteTrecho) (declarado : Nat) (parcelas : List Nat) :
    Decidable (CreditoAdicionalSomaIncorretaExtraidaConfere evBloco declarado parcelas) :=
  inferInstanceAs
    (Decidable (evBloco.papel = "bloco_credito" ∧
      evBloco.tipoFonte = .textoExtraido ∧
      evBloco.ponteiroJson = "" ∧
      decodificarBlocoCreditoEvidencia evBloco = some (declarado, parcelas) ∧
      BrLaw.Regras.somaConfere declarado parcelas = false))

/-- Evidência verificada pelo kernel: trecho de faixa de multa ancorado decodifica para
    `(minVal, maxVal, unidade)` e a faixa está invertida (`faixaOrdenada = false`). -/
def FaixaMultaInvertidaExtraidaConfere
    (evFaixa : FonteTrecho) (minVal maxVal : Nat) (unidade : BrLaw.Texto.UnidadeMulta) : Prop :=
  evFaixa.papel = "faixa_multa" ∧
  evFaixa.tipoFonte = .textoExtraido ∧
  evFaixa.ponteiroJson = "" ∧
  BrLaw.Texto.decodificarFaixaMulta evFaixa.trechoExato = some (minVal, maxVal, unidade) ∧
  BrLaw.Regras.faixaOrdenada minVal maxVal = false

instance (evFaixa : FonteTrecho) (minVal maxVal : Nat) (unidade : BrLaw.Texto.UnidadeMulta) :
    Decidable (FaixaMultaInvertidaExtraidaConfere evFaixa minVal maxVal unidade) :=
  inferInstanceAs
    (Decidable (evFaixa.papel = "faixa_multa" ∧
      evFaixa.tipoFonte = .textoExtraido ∧
      evFaixa.ponteiroJson = "" ∧
      BrLaw.Texto.decodificarFaixaMulta evFaixa.trechoExato = some (minVal, maxVal, unidade) ∧
      BrLaw.Regras.faixaOrdenada minVal maxVal = false))

/-! ## Faixas de multa incompatíveis (`multa_faixas_incompativeis`) -/

/-- Chave canônica de uma infração referenciada em cláusula de multa:
    norma alvo (`ChaveNorma`) e caminho do dispositivo (`artigo`, `paragrafo`, `inciso`). -/
structure ChaveOfensaMulta where
  norma : ChaveNorma
  artigo : Desig
  paragrafo : Desig
  inciso : Desig
deriving Repr, DecidableEq

/-- Sujeito passivo explícito decodificado de uma cláusula de multa. -/
inductive SujeitoMulta where
  | pessoaFisicaOuJuridica
  | pessoaFisica
  | pessoaJuridica
  | responsavelTecnico
  | prestadorServicos
  | estabelecimento
  | proprietario
  | contribuinte
  | infrator
  | empregador
  | fornecedor
  | comerciante
  | concessionaria
  | permissionaria
  | condutor
  | transportador
  | construtor
  | loteador
  | organizador
  | responsavel
deriving Repr, DecidableEq

/-- Qualificador contextual explícito decodificado de uma cláusula de multa
    (em ordem canônica alfabética dos rótulos). -/
inductive QualificadorMulta where
  | diaria
  | diurno
  | grandePorte
  | grave
  | gravissima
  | leve
  | media
  | mensal
  | microempresa
  | noturno
  | pequenoPorte
  | porAnimal
  | porArvore
  | porEvento
  | porExemplar
  | porItem
  | porM2
  | porUnidade
  | porVeiculo
  | primaria
  | reincidencia
  | zonaRural
  | zonaUrbana
deriving Repr, DecidableEq

/-- Descritor completo decodificado de uma cláusula de faixa de multa no kernel. -/
structure ClausulaMultaDecodificada where
  minVal : Nat
  maxVal : Nat
  unidade : BrLaw.Texto.UnidadeMulta
  ofensa : ChaveOfensaMulta
  sujeito : SujeitoMulta
  qualificadores : List QualificadorMulta
deriving Repr, DecidableEq

private def ehLetraMulta (c : Char) : Bool :=
  let a := charAsciiMinuscula c
  'a' ≤ a && a ≤ 'z'

private def ehAlnumMulta (c : Char) : Bool :=
  ehLetraMulta c || ehDigitoAscii c

private def ehSuperscriptDois (c : Char) : Bool :=
  c.toNat == 0xB2

private inductive TokModeMulta where
  | idle
  | inWord (cur : List Char)
  | inNum (cur : List Char)
  | inNumDot (cur : List Char)

private def flushTokMulta (mode : TokModeMulta) (acc : List Tok) : List Tok :=
  match mode with
  | .idle => acc
  | .inWord cur => .word (String.ofList cur.reverse) :: acc
  | .inNum cur => .num (String.ofList cur.reverse) :: acc
  | .inNumDot cur => .sym '.' :: .num (String.ofList cur.reverse) :: acc

private def tokenizarCharsMulta (cs : List Char) : List Tok :=
  let rec go (rest : List Char) (mode : TokModeMulta) (acc : List Tok) : List Tok :=
    match rest with
    | [] => (flushTokMulta mode acc).reverse
    | c :: tl =>
      let cNorm := if ehSuperscriptDois c then '2' else c
      match mode with
      | .inNumDot cur =>
        if ehDigitoAscii cNorm then
          go tl (.inNum (cNorm :: '.' :: cur)) acc
        else
          let acc1 := .sym '.' :: .num (String.ofList cur.reverse) :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .inNum cur =>
        if ehDigitoAscii cNorm then
          go tl (.inNum (cNorm :: cur)) acc
        else if cNorm == '.' then
          go tl (.inNumDot cur) acc
        else
          let acc1 := .num (String.ofList cur.reverse) :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .inWord cur =>
        if ehLetraMulta cNorm then
          go tl (.inWord (charAsciiMinuscula cNorm :: cur)) acc
        else
          let acc1 := .word (String.ofList cur.reverse) :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehDigitoAscii cNorm then go tl (.inNum [cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .idle =>
        if ehEspaco cNorm then go tl .idle acc
        else if ehDigitoAscii cNorm then go tl (.inNum [cNorm]) acc
        else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc
        else go tl .idle (.sym cNorm :: acc)
  go cs .idle []

private def clausulaTemParcelamento (ts : List Tok) : Bool :=
  ts.any fun
    | .word "parcela" | .word "parcelas" | .word "parcelamento"
    | .word "prestacao" | .word "prestacoes" | .word "vezes" => true
    | _ => false

private def clausulaTemMarcadorInativo : List Tok → Bool
  | [] => false
  | .sym '(' :: .word w :: rest =>
    match w, rest with
    | "revogado", _ | "revogada", _ | "vetado", _ | "vetada", _
    | "suprimido", _ | "suprimida", _ => true
    | "redacao", .word "anterior" :: _ => true
    | "texto", .word "anterior" :: _ => true
    | "vigencia", .word "encerrada" :: _ => true
    | _, _ => clausulaTemMarcadorInativo (.word w :: rest)
  | _ :: rest => clausulaTemMarcadorInativo rest

private def caudaFaixaProibida (tail : List Char) : Bool :=
  match tail with
  | c :: _ =>
    if ehAlnumMulta c || ehSuperscriptDois c then true
    else
      match tokenizarCharsMulta (tail.take 40) with
      | .sym '%' :: _ => true
      | .word "por" :: .word "cento" :: _ => true
      | .word "salario" :: .word "minimo" :: _
      | .word "salario" :: .word "minimos" :: _
      | .word "salarios" :: .word "minimo" :: _
      | .word "salarios" :: .word "minimos" :: _ => true
      | .word w :: _ =>
        match w with
        | "mil" | "milhao" | "milhoes" | "bilhao" | "bilhoes"
        | "ufir" | "btn" | "sm"
        | "parcela" | "parcelas" | "vezes" | "prestacao" | "prestacoes"
        | "dia" | "dias" | "mes" | "meses" | "ano" | "anos"
        | "ponto" | "pontos" => true
        | _ => false
      | _ => false
  | [] => false

private def pularPontoMulta : List Tok → List Tok
  | .sym '.' :: rest => rest
  | ts => ts

private def pularOrdinalMulta : List Tok → List Tok
  | .sym 'º' :: rest => rest
  | .sym '°' :: rest => rest
  | .word "o" :: rest => rest
  | ts => ts

private def sufixoLetraMulta (c : Char) : Option Nat :=
  let a := charAsciiMinuscula c
  if 'a' ≤ a && a ≤ 'z' then some (a.toNat - 'a'.toNat + 1) else none

private def consumirSufixoLetraMulta : List Tok → Nat × List Tok
  | .sym '-' :: .word s :: rest =>
    match BrLaw.Texto.stringToChars s with
    | [c] =>
      match sufixoLetraMulta c with
      | some k => (k, rest)
      | none => (0, .sym '-' :: .word s :: rest)
    | _ => (0, .sym '-' :: .word s :: rest)
  | ts => (0, ts)

private def maiusculaAsciiMulta (c : Char) : Char :=
  if 'a' ≤ c && c ≤ 'z' then Char.ofNat (c.toNat - 32) else c

private def consumirTriggerOfensa : List Tok → Option (List Tok)
  | .word "nao" :: .word "cumprimento" :: rest => some rest
  | .word "infracao" :: rest
  | .word "infringir" :: rest
  | .word "descumprimento" :: rest
  | .word "descumprir" :: rest
  | .word "inobservancia" :: rest
  | .word "inobservar" :: rest
  | .word "violacao" :: rest
  | .word "violar" :: rest
  | .word "transgressao" :: rest
  | .word "desrespeito" :: rest => some rest
  | _ => none

private def pularPrepOfensa : List Tok → List Tok
  | .word "ao" :: rest | .word "a" :: rest
  | .word "do" :: rest | .word "da" :: rest
  | .word "no" :: rest | .word "na" :: rest
  | .word "de" :: rest | .word "o" :: rest
  | .word "os" :: rest | .word "as" :: rest => rest
  | ts => ts

private def pularDispostoPrevisto : List Tok → List Tok
  | .word "disposto" :: .word "no" :: rest
  | .word "disposto" :: .word "na" :: rest
  | .word "disposto" :: .word "nos" :: rest
  | .word "disposto" :: .word "nas" :: rest
  | .word "previsto" :: .word "no" :: rest
  | .word "previsto" :: .word "na" :: rest
  | .word "previsto" :: .word "nos" :: rest
  | .word "previsto" :: .word "nas" :: rest => rest
  | ts => ts

private def consumirAposTriggerOfensa (ts : List Tok) : Option (List Tok) :=
  match consumirTriggerOfensa ts with
  | none => none
  | some r1 => some (pularDispostoPrevisto (pularPrepOfensa r1))

private def consumirArtigoOfensa : List Tok → Option (Desig × List Tok)
  | .word "art" :: rest | .word "artigo" :: rest =>
    match pularPontoMulta rest with
    | .num nStr :: r1 =>
      match decodificarNatDigitos nStr 1 4 with
      | some n =>
        if 1 ≤ n && n ≤ 9999 then
          let (suf, r2) := consumirSufixoLetraMulta (pularOrdinalMulta r1)
          some (n * 100 + suf, r2)
        else
          none
      | none => none
    | _ => none
  | _ => none

private def consumirParagrafoOfensa : List Tok → Desig × List Tok
  | .sym ',' :: .word "paragrafo" :: .word "unico" :: rest => (1, rest)
  | .sym ',' :: .sym '§' :: .num nStr :: rest =>
    match decodificarNatDigitos nStr 1 3 with
    | some n =>
      if 1 ≤ n && n ≤ 999 then
        let (suf, r2) := consumirSufixoLetraMulta (pularOrdinalMulta rest)
        (n * 100 + suf, r2)
      else
        (0, .sym ',' :: .sym '§' :: .num nStr :: rest)
    | none => (0, .sym ',' :: .sym '§' :: .num nStr :: rest)
  | ts => (0, ts)

private def consumirIncisoOfensa : List Tok → Option (Desig × List Tok)
  | .sym ',' :: .word "inciso" :: .word rom :: rest =>
    let romUpper := String.ofList ((BrLaw.Texto.stringToChars rom).map maiusculaAsciiMulta)
    match decodificarRomanoCanonico romUpper with
    | some n =>
      if n > 0 then
        let (suf, r2) := consumirSufixoLetraMulta rest
        some (n * 100 + suf, r2)
      else
        none
    | none => none
  | ts => some (0, ts)

private def pularPrefixoNumeroMulta : List Tok → List Tok
  | .word "n" :: .sym 'º' :: rest => rest
  | .word "n" :: .sym '°' :: rest => rest
  | .word "n" :: .sym '.' :: rest => rest
  | .word "no" :: .sym '.' :: rest => rest
  | .word "no" :: rest => rest
  | .word "n" :: rest => rest
  | ts => ts

private def consumirTipoLeiOfensa : List Tok → Option (TipoNormaSigla × List Tok)
  | .word "lei" :: .word "complementar" :: rest => some (.lc, rest)
  | .word "lei" :: .word "municipal" :: rest => some (.lo, rest)
  | .word "lei" :: .word "ordinaria" :: rest => some (.lo, rest)
  | .word "lei" :: rest => some (.lo, rest)
  | _ => none

private def consumirAnoOuDataOfensa : List Tok → Option (Nat × List Tok)
  | .sym '/' :: .num anoStr :: rest =>
    match normalizarAnoCurto anoStr with
    | some ano => some (ano, rest)
    | none => none
  | ts =>
    let ts1 := match ts with | .sym ',' :: r => r | _ => ts
    match ts1 with
    | .word "de" :: .num diaStr :: rest =>
      match decodificarNatDigitos diaStr 1 2 with
      | some dia =>
        match pularOrdinalMulta rest with
        | .word "de" :: .word mesStr :: .word "de" :: .num anoStr :: r2 =>
          match decodificarMesPt mesStr, decodificarNatDigitos anoStr 4 4 with
          | some mes, some ano =>
            if 1800 ≤ ano && ano ≤ 2100 && BrLaw.Texto.dataValida dia mes ano then
              some (ano, r2)
            else
              none
          | _, _ => none
        | _ => none
      | none => none
    | _ => none

private def ehFederalOuEstadual (t : Tok) : Bool :=
  match t with
  | .word "federal" | .word "estadual" => true
  | _ => false

private def temMultiArtigoApos : List Tok → Bool
  | .word "arts" :: _ | .word "artigos" :: _ => true
  | ts =>
    match consumirArtigoOfensa ts with
    | none => false
    | some (_, r1) =>
      match r1 with
      | .sym ',' :: r2 | .word "e" :: r2 | .word "ou" :: r2 =>
        let r3 := match r2 with | .word "o" :: r => r | _ => r2
        let r4 :=
          match r3 with
          | .word "art" :: r | .word "artigo" :: r => pularPontoMulta r
          | _ => r3
        match r4 with
        | .num _ :: _ => true
        | _ => false
      | _ => false

private def temOfensaMultipla : List Tok → Bool
  | [] => false
  | ts@(_ :: rest) =>
    match consumirAposTriggerOfensa ts with
    | some apos =>
      if temMultiArtigoApos apos then true else temOfensaMultipla rest
    | none => temOfensaMultipla rest

private def consumirRefOfensaAposTrigger
    (prevRev : List Tok) (apos : List Tok) (chavePropria : ChaveNorma) :
    Option ChaveOfensaMulta :=
  match consumirArtigoOfensa apos with
  | none => none
  | some (art, r1) =>
    let (par, r2) := consumirParagrafoOfensa r1
    match consumirIncisoOfensa r2 with
    | none => none
    | some (inc, r3) =>
      let r4 := match r3 with | .sym ',' :: r => r | _ => r3
      match r4 with
      | .word "da" :: r5 | .word "do" :: r5 =>
        match consumirTipoLeiOfensa r5 with
        | none => none
        | some (tipo, r6) =>
          match pularPrefixoNumeroMulta r6 with
          | .num numStr :: r7 =>
            match decodificarNumeroNorma numStr, consumirAnoOuDataOfensa r7 with
            | some num, some (ano, tail) =>
              if (prevRev.take 8).any ehFederalOuEstadual ||
                 (tail.take 8).any ehFederalOuEstadual then
                none
              else
                some { norma := { tipo := tipo, numero := num, ano := ano },
                       artigo := art, paragrafo := par, inciso := inc }
            | _, _ => none
          | _ => none
      | .word "desta" :: .word "lei" :: .word "complementar" :: _ =>
        if chavePropria.tipo == .lc then
          some { norma := chavePropria, artigo := art, paragrafo := par, inciso := inc }
        else
          none
      | .word "desta" :: .word "lei" :: .word "municipal" :: _
      | .word "desta" :: .word "lei" :: .word "ordinaria" :: _
      | .word "desta" :: .word "lei" :: _
      | .word "deste" :: .word "codigo" :: _
      | .word "deste" :: .word "diploma" :: _ =>
        some { norma := chavePropria, artigo := art, paragrafo := par, inciso := inc }
      | _ => none

/-- Decodifica a única referência explícita de infração de uma cláusula de multa,
    falhando fechado se houver múltiplos artigos, múltiplas referências distintas ou nenhuma. -/
def decodificarOfensaClausula (ts : List Tok) (chavePropria : ChaveNorma) :
    Option ChaveOfensaMulta :=
  if temOfensaMultipla ts then
    none
  else
    let rec go (prevRev : List Tok) (cur : List Tok) (acc : List ChaveOfensaMulta) :
        List ChaveOfensaMulta :=
      match cur with
      | [] => acc
      | t :: rest =>
        let acc1 :=
          match consumirAposTriggerOfensa cur with
          | some apos =>
            match consumirRefOfensaAposTrigger prevRev apos chavePropria with
            | some ref => if acc.contains ref then acc else ref :: acc
            | none => acc
          | none => acc
        go (t :: prevRev) rest acc1
    match go [] ts [] with
    | [ref] => some ref
    | _ => none

private def existeEmTokens (pred : List Tok → Bool) : List Tok → Bool
  | [] => false
  | ts@(_ :: rest) => if pred ts then true else existeEmTokens pred rest

private def ehPessoa (w : String) : Bool := w == "pessoa" || w == "pessoas"
private def ehFisica (w : String) : Bool := w == "fisica" || w == "fisicas"
private def ehJuridica (w : String) : Bool := w == "juridica" || w == "juridicas"
private def ehResponsavel (w : String) : Bool := w == "responsavel" || w == "responsaveis"
private def ehTecnico (w : String) : Bool :=
  w == "tecnico" || w == "tecnica" || w == "tecnicos" || w == "tecnicas"
private def ehPrestador (w : String) : Bool :=
  w == "prestador" || w == "prestadora" || w == "prestadores" || w == "prestadoras"

private def casaSujeito (s : SujeitoMulta) (ts : List Tok) : Bool :=
  match s with
  | .pessoaFisicaOuJuridica =>
    existeEmTokens (fun
      | .word w1 :: .word w2 :: .word conj :: .word w3 :: .word w4 :: _ =>
        ehPessoa w1 && ehFisica w2 && (conj == "ou" || conj == "e") && ehPessoa w3 && ehJuridica w4
      | .word w1 :: .word w2 :: .word conj :: .word w3 :: _ =>
        ehPessoa w1 && ehFisica w2 && (conj == "ou" || conj == "e") && ehJuridica w3
      | _ => false) ts
  | .pessoaFisica =>
    existeEmTokens (fun
      | .word w1 :: .word w2 :: _ => ehPessoa w1 && ehFisica w2
      | _ => false) ts
  | .pessoaJuridica =>
    existeEmTokens (fun
      | .word w1 :: .word w2 :: _ => ehPessoa w1 && ehJuridica w2
      | _ => false) ts
  | .responsavelTecnico =>
    existeEmTokens (fun
      | .word w1 :: .word w2 :: _ => ehResponsavel w1 && ehTecnico w2
      | _ => false) ts
  | .prestadorServicos =>
    existeEmTokens (fun
      | .word w1 :: .word "de" :: .word w3 :: _ =>
        ehPrestador w1 && (w3 == "servico" || w3 == "servicos")
      | _ => false) ts
  | .estabelecimento =>
    ts.any fun | .word "estabelecimento" | .word "estabelecimentos" => true | _ => false
  | .proprietario =>
    ts.any fun
      | .word "proprietario" | .word "proprietaria"
      | .word "proprietarios" | .word "proprietarias" => true
      | _ => false
  | .contribuinte =>
    ts.any fun | .word "contribuinte" | .word "contribuintes" => true | _ => false
  | .infrator =>
    ts.any fun
      | .word "infrator" | .word "infratora"
      | .word "infratores" | .word "infratoras" => true
      | _ => false
  | .empregador =>
    ts.any fun
      | .word "empregador" | .word "empregadora"
      | .word "empregadores" | .word "empregadoras" => true
      | _ => false
  | .fornecedor =>
    ts.any fun
      | .word "fornecedor" | .word "fornecedora"
      | .word "fornecedores" | .word "fornecedoras" => true
      | _ => false
  | .comerciante =>
    ts.any fun | .word "comerciante" | .word "comerciantes" => true | _ => false
  | .concessionaria =>
    ts.any fun
      | .word "concessionario" | .word "concessionaria"
      | .word "concessionarios" | .word "concessionarias" => true
      | _ => false
  | .permissionaria =>
    ts.any fun
      | .word "permissionario" | .word "permissionaria"
      | .word "permissionarios" | .word "permissionarias" => true
      | _ => false
  | .condutor =>
    ts.any fun
      | .word "condutor" | .word "condutora"
      | .word "condutores" | .word "condutoras" => true
      | _ => false
  | .transportador =>
    ts.any fun
      | .word "transportador" | .word "transportadora"
      | .word "transportadores" | .word "transportadoras" => true
      | _ => false
  | .construtor =>
    ts.any fun
      | .word "construtor" | .word "construtora"
      | .word "construtores" | .word "construtoras" => true
      | _ => false
  | .loteador =>
    ts.any fun
      | .word "loteador" | .word "loteadora"
      | .word "loteadores" | .word "loteadoras" => true
      | _ => false
  | .organizador =>
    ts.any fun
      | .word "organizador" | .word "organizadora"
      | .word "organizadores" | .word "organizadoras" => true
      | _ => false
  | .responsavel =>
    ts.any fun | .word w => ehResponsavel w | _ => false

private def todosSujeitosMulta : List SujeitoMulta :=
  [ .pessoaFisicaOuJuridica, .pessoaFisica, .pessoaJuridica,
    .responsavelTecnico, .prestadorServicos, .estabelecimento,
    .proprietario, .contribuinte, .infrator, .empregador,
    .fornecedor, .comerciante, .concessionaria, .permissionaria,
    .condutor, .transportador, .construtor, .loteador,
    .organizador, .responsavel ]

/-- Decodifica o único sujeito passivo explícito da cláusula de multa,
    aplicando as regras de subsunção (`pessoaFisicaOuJuridica`, `responsavelTecnico`). -/
def decodificarSujeitoClausula (ts : List Tok) : Option SujeitoMulta :=
  let found := todosSujeitosMulta.foldl (fun acc s =>
    if (s == .pessoaFisica || s == .pessoaJuridica) && acc.contains .pessoaFisicaOuJuridica then
      acc
    else if s == .responsavel && acc.contains .responsavelTecnico then
      acc
    else if casaSujeito s ts then
      acc ++ [s]
    else
      acc) []
  match found with
  | [s] => some s
  | _ => none

private def ehPrefixoGrau (w : String) : Bool :=
  w == "infracao" || w == "natureza" || w == "grau"

private def casaQualificador (q : QualificadorMulta) (ts : List Tok) : Bool :=
  match q with
  | .diaria =>
    existeEmTokens (fun
      | .word "multa" :: .word "diaria" :: _ | .word "por" :: .word "dia" :: _ => true
      | _ => false) ts
  | .diurno =>
    existeEmTokens (fun
      | .word "periodo" :: .word "diurno" :: _ | .word "horario" :: .word "diurno" :: _ => true
      | _ => false) ts
  | .grandePorte =>
    existeEmTokens (fun | .word "grande" :: .word "porte" :: _ => true | _ => false) ts
  | .grave =>
    existeEmTokens (fun | .word p :: .word "grave" :: _ => ehPrefixoGrau p | _ => false) ts
  | .gravissima =>
    existeEmTokens (fun
      | .word p :: .word "gravissimo" :: _ | .word p :: .word "gravissima" :: _ => ehPrefixoGrau p
      | _ => false) ts
  | .leve =>
    existeEmTokens (fun | .word p :: .word "leve" :: _ => ehPrefixoGrau p | _ => false) ts
  | .media =>
    existeEmTokens (fun
      | .word p :: .word "medio" :: _ | .word p :: .word "media" :: _ => ehPrefixoGrau p
      | _ => false) ts
  | .mensal =>
    existeEmTokens (fun
      | .word "multa" :: .word "mensal" :: _ | .word "por" :: .word "mes" :: _ => true
      | _ => false) ts
  | .microempresa =>
    ts.any fun | .word "microempresa" | .word "microempresas" => true | _ => false
  | .noturno =>
    existeEmTokens (fun
      | .word "periodo" :: .word "noturno" :: _ | .word "horario" :: .word "noturno" :: _ => true
      | _ => false) ts
  | .pequenoPorte =>
    existeEmTokens (fun | .word "pequeno" :: .word "porte" :: _ => true | _ => false) ts
  | .porAnimal =>
    existeEmTokens (fun | .word "por" :: .word "animal" :: _ => true | _ => false) ts
  | .porArvore =>
    existeEmTokens (fun | .word "por" :: .word "arvore" :: _ => true | _ => false) ts
  | .porEvento =>
    existeEmTokens (fun | .word "por" :: .word "evento" :: _ => true | _ => false) ts
  | .porExemplar =>
    existeEmTokens (fun | .word "por" :: .word "exemplar" :: _ => true | _ => false) ts
  | .porItem =>
    existeEmTokens (fun | .word "por" :: .word "item" :: _ => true | _ => false) ts
  | .porM2 =>
    existeEmTokens (fun
      | .word "por" :: .word "m" :: .num "2" :: _
      | .word "por" :: .word "metro" :: .word "quadrado" :: _ => true
      | _ => false) ts
  | .porUnidade =>
    existeEmTokens (fun | .word "por" :: .word "unidade" :: _ => true | _ => false) ts
  | .porVeiculo =>
    existeEmTokens (fun | .word "por" :: .word "veiculo" :: _ => true | _ => false) ts
  | .primaria =>
    existeEmTokens (fun
      | .word "infracao" :: .word "primaria" :: _
      | .word "primeira" :: .word "infracao" :: _
      | .word "infrator" :: .word "primario" :: _ => true
      | _ => false) ts
  | .reincidencia =>
    ts.any fun
      | .word "reincidencia" | .word "reincidencias"
      | .word "reincidente" | .word "reincidentes" => true
      | _ => false
  | .zonaRural =>
    existeEmTokens (fun | .word "zona" :: .word "rural" :: _ => true | _ => false) ts
  | .zonaUrbana =>
    existeEmTokens (fun | .word "zona" :: .word "urbana" :: _ => true | _ => false) ts

private def todosQualificadoresMulta : List QualificadorMulta :=
  [ .diaria, .diurno, .grandePorte, .grave, .gravissima,
    .leve, .media, .mensal, .microempresa, .noturno,
    .pequenoPorte, .porAnimal, .porArvore, .porEvento, .porExemplar,
    .porItem, .porM2, .porUnidade, .porVeiculo, .primaria,
    .reincidencia, .zonaRural, .zonaUrbana ]

/-- Decodifica o conjunto canônico (ordenado) de qualificadores explícitos de uma cláusula de multa. -/
def decodificarQualificadoresClausula (ts : List Tok) : List QualificadorMulta :=
  todosQualificadoresMulta.filter (fun q => casaQualificador q ts)

/-- Decodifica e valida no kernel uma cláusula de multa ligada ao seu trecho de faixa e registro de catálogo. -/
def decodificarClausulaMultaEvidencia
    (papelFaixa papelClausula : String)
    (evFaixa evClausula : FonteTrecho)
    (cat : EvidenciaCatalogo) : Option ClausulaMultaDecodificada :=
  if evFaixa.papel != papelFaixa ||
     evFaixa.tipoFonte != .textoExtraido ||
     evFaixa.ponteiroJson != "" ||
     !evFaixa.trechoPartes.isEmpty ||
     evClausula.papel != papelClausula ||
     evClausula.tipoFonte != .textoExtraido ||
     evClausula.ponteiroJson != "" ||
     evClausula.sha256.isEmpty ||
     !mesmoTexto evFaixa evClausula then
    none
  else
    match decodificarRegistroCatalogo cat, evClausula.partesTexto with
    | some reg, some partes =>
      if evClausula.urn != reg.urn || evClausula.sourceId != reg.sourceId then
        none
      else
        let clausulaChars := (partes.map BrLaw.Texto.stringToChars).flatten
        let faixaChars := BrLaw.Texto.stringToChars evFaixa.trechoExato
        if !(evClausula.inicio ≤ evFaixa.inicio &&
             evFaixa.inicio < evFaixa.fim &&
             evFaixa.fim ≤ evClausula.fim &&
             clausulaChars.length == evClausula.fim - evClausula.inicio &&
             faixaChars.length == evFaixa.fim - evFaixa.inicio) then
          none
        else
          let relStart := evFaixa.inicio - evClausula.inicio
          let preOk :=
            match relStart with
            | 0 => true
            | k + 1 =>
              match clausulaChars[k]? with
              | some prevCh => !ehAlnumMulta prevCh
              | none => false
          let sliceOk := (clausulaChars.drop relStart).take faixaChars.length == faixaChars
          let tail := clausulaChars.drop (relStart + faixaChars.length)
          if !preOk || !sliceOk || caudaFaixaProibida tail then
            none
          else
            let toks := tokenizarCharsMulta clausulaChars
            if clausulaTemParcelamento toks || clausulaTemMarcadorInativo toks then
              none
            else
              match BrLaw.Texto.decodificarFaixaMulta evFaixa.trechoExato,
                    decodificarOfensaClausula toks reg.chave,
                    decodificarSujeitoClausula toks with
              | some (lo, hi, unidade), some ofensa, some sujeito =>
                some {
                  minVal := lo
                  maxVal := hi
                  unidade := unidade
                  ofensa := ofensa
                  sujeito := sujeito
                  qualificadores := decodificarQualificadoresClausula toks
                }
              | _, _, _ => none
    | _, _ => none

/-- Duas cláusulas de multa têm locators distintos: normas diferentes, ou trechos não sobrepostos na mesma norma. -/
def clausulasMultaDistintas (ev1 ev2 : FonteTrecho) : Bool :=
  if ev1.urn != ev2.urn || ev1.sourceId != ev2.sourceId then
    true
  else
    mesmoTexto ev1 ev2 &&
    ev1.inicio < ev1.fim &&
    ev2.inicio < ev2.fim &&
    (ev1.fim ≤ ev2.inicio || ev2.fim ≤ ev1.inicio)

/-- Verifica no kernel que duas cláusulas distintas de multa decodificam faixas ordenadas
    disjuntas na mesma unidade para os mesmos descritores explícitos (infração, sujeito e
    qualificadores), conforme `BrLaw.Regras.faixasCompativeis`. -/
def checkFaixasMultaIncompativeis
    (evFaixa1 evClausula1 : FonteTrecho) (cat1 : EvidenciaCatalogo)
    (evFaixa2 evClausula2 : FonteTrecho) (cat2 : EvidenciaCatalogo)
    (lo1 hi1 lo2 hi2 : Nat) (unidade : BrLaw.Texto.UnidadeMulta)
    (ofensa : ChaveOfensaMulta) (sujeito : SujeitoMulta)
    (qualificadores : List QualificadorMulta) : Bool :=
  if !clausulasMultaDistintas evClausula1 evClausula2 then false
  else
    match decodificarClausulaMultaEvidencia "faixa_multa_1" "clausula_multa_1" evFaixa1 evClausula1 cat1,
          decodificarClausulaMultaEvidencia "faixa_multa_2" "clausula_multa_2" evFaixa2 evClausula2 cat2 with
    | some d1, some d2 =>
      d1.minVal == lo1 && d1.maxVal == hi1 &&
      d2.minVal == lo2 && d2.maxVal == hi2 &&
      d1.unidade == unidade && d2.unidade == unidade &&
      d1.ofensa == ofensa && d2.ofensa == ofensa &&
      d1.sujeito == sujeito && d2.sujeito == sujeito &&
      d1.qualificadores == qualificadores && d2.qualificadores == qualificadores &&
      BrLaw.Regras.faixaOrdenada lo1 hi1 &&
      BrLaw.Regras.faixaOrdenada lo2 hi2 &&
      !BrLaw.Regras.faixasCompativeis lo1 hi1 lo2 hi2
    | _, _ => false

/-- Evidência verificada pelo kernel para `multa_faixas_incompativeis`:
    duas cláusulas textuais distintas, ligadas aos seus registros de catálogo, decodificam
    faixas de multa ordenadas na mesma unidade e com descritores explícitos coincidentes
    (infração referenciada, sujeito e qualificadores), mas sem sobreposição. -/
def FaixasMultaIncompativeisExtraidasConfere
    (evFaixa1 evClausula1 : FonteTrecho) (cat1 : EvidenciaCatalogo)
    (evFaixa2 evClausula2 : FonteTrecho) (cat2 : EvidenciaCatalogo)
    (lo1 hi1 lo2 hi2 : Nat) (unidade : BrLaw.Texto.UnidadeMulta)
    (ofensa : ChaveOfensaMulta) (sujeito : SujeitoMulta)
    (qualificadores : List QualificadorMulta) : Prop :=
  checkFaixasMultaIncompativeis
    evFaixa1 evClausula1 cat1 evFaixa2 evClausula2 cat2
    lo1 hi1 lo2 hi2 unidade ofensa sujeito qualificadores = true

instance (evFaixa1 evClausula1 : FonteTrecho) (cat1 : EvidenciaCatalogo)
    (evFaixa2 evClausula2 : FonteTrecho) (cat2 : EvidenciaCatalogo)
    (lo1 hi1 lo2 hi2 : Nat) (unidade : BrLaw.Texto.UnidadeMulta)
    (ofensa : ChaveOfensaMulta) (sujeito : SujeitoMulta)
    (qualificadores : List QualificadorMulta) :
    Decidable (FaixasMultaIncompativeisExtraidasConfere
      evFaixa1 evClausula1 cat1 evFaixa2 evClausula2 cat2
      lo1 hi1 lo2 hi2 unidade ofensa sujeito qualificadores) :=
  inferInstanceAs
    (Decidable (checkFaixasMultaIncompativeis
      evFaixa1 evClausula1 cat1 evFaixa2 evClausula2 cat2
      lo1 hi1 lo2 hi2 unidade ofensa sujeito qualificadores = true))

private def exCatLc100 : EvidenciaCatalogo :=
  { evSourceId := { papel := "cat_norma_1_source_id", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:100", sourceId := 100, snapshot := "catalog.json?source_id=100", sha256 := "a", trechoExato := "\"source_id\":100", inicio := 0, fim := 15, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/source_id" },
    evUrn := { papel := "cat_norma_1_urn", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:100", sourceId := 100, snapshot := "catalog.json?source_id=100", sha256 := "a", trechoExato := "\"urn\":\"urn:lex:lc:100\"", inicio := 0, fim := 22, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/urn" },
    evTipoSigla := { papel := "cat_norma_1_tipo_sigla", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:100", sourceId := 100, snapshot := "catalog.json?source_id=100", sha256 := "a", trechoExato := "\"tipo_sigla\":\"LC\"", inicio := 0, fim := 17, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/tipo_sigla" },
    evNumero := { papel := "cat_norma_1_numero", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:100", sourceId := 100, snapshot := "catalog.json?source_id=100", sha256 := "a", trechoExato := "\"numero\":\"100\"", inicio := 0, fim := 14, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/numero" },
    evAno := { papel := "cat_norma_1_ano", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:100", sourceId := 100, snapshot := "catalog.json?source_id=100", sha256 := "a", trechoExato := "\"ano\":2020", inicio := 0, fim := 10, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/ano" },
    evData := { papel := "cat_norma_1_data", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:100", sourceId := 100, snapshot := "catalog.json?source_id=100", sha256 := "a", trechoExato := "\"data\":\"2020-05-10\"", inicio := 0, fim := 19, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" },
    evDataPublicacao := none, evMateriaId := none }

private def exCatLc101 : EvidenciaCatalogo :=
  { evSourceId := { papel := "cat_norma_2_source_id", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:101", sourceId := 101, snapshot := "catalog.json?source_id=101", sha256 := "b", trechoExato := "\"source_id\":101", inicio := 0, fim := 15, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/source_id" },
    evUrn := { papel := "cat_norma_2_urn", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:101", sourceId := 101, snapshot := "catalog.json?source_id=101", sha256 := "b", trechoExato := "\"urn\":\"urn:lex:lc:101\"", inicio := 0, fim := 22, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/urn" },
    evTipoSigla := { papel := "cat_norma_2_tipo_sigla", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:101", sourceId := 101, snapshot := "catalog.json?source_id=101", sha256 := "b", trechoExato := "\"tipo_sigla\":\"LC\"", inicio := 0, fim := 17, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/tipo_sigla" },
    evNumero := { papel := "cat_norma_2_numero", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:101", sourceId := 101, snapshot := "catalog.json?source_id=101", sha256 := "b", trechoExato := "\"numero\":\"101\"", inicio := 0, fim := 14, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/numero" },
    evAno := { papel := "cat_norma_2_ano", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:101", sourceId := 101, snapshot := "catalog.json?source_id=101", sha256 := "b", trechoExato := "\"ano\":2021", inicio := 0, fim := 10, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/ano" },
    evData := { papel := "cat_norma_2_data", tipoFonte := .catalogoSapl, urn := "urn:lex:lc:101", sourceId := 101, snapshot := "catalog.json?source_id=101", sha256 := "b", trechoExato := "\"data\":\"2021-06-15\"", inicio := 0, fim := 19, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" },
    evDataPublicacao := none, evMateriaId := none }

private def exClausula1 : FonteTrecho :=
  { papel := "clausula_multa_1", tipoFonte := .textoExtraido, urn := "urn:lex:lc:100", sourceId := 100,
    snapshot := "txt/100.txt", sha256 := "a",
    trechoExato := "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM.",
    inicio := 0, fim := 84, linhaInicio := 1, linhaFim := 1 }

private def exFaixa1 : FonteTrecho :=
  { papel := "faixa_multa_1", tipoFonte := .textoExtraido, urn := "urn:lex:lc:100", sourceId := 100,
    snapshot := "txt/100.txt", sha256 := "a",
    trechoExato := "multa de 10 a 20 UFM",
    inicio := 63, fim := 83, linhaInicio := 1, linhaFim := 1 }

private def exClausula2 : FonteTrecho :=
  { papel := "clausula_multa_2", tipoFonte := .textoExtraido, urn := "urn:lex:lc:101", sourceId := 101,
    snapshot := "txt/101.txt", sha256 := "b",
    trechoExato := "Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, multa de 30 a 60 UFM.",
    inicio := 0, fim := 106, linhaInicio := 1, linhaFim := 1 }

private def exFaixa2 : FonteTrecho :=
  { papel := "faixa_multa_2", tipoFonte := .textoExtraido, urn := "urn:lex:lc:101", sourceId := 101,
    snapshot := "txt/101.txt", sha256 := "b",
    trechoExato := "multa de 30 a 60 UFM",
    inicio := 85, fim := 105, linhaInicio := 1, linhaFim := 1 }

example : FaixasMultaIncompativeisExtraidasConfere
    exFaixa1 exClausula1 exCatLc100 exFaixa2 exClausula2 exCatLc101
    1000 2000 3000 6000 .ufm
    { norma := { tipo := .lc, numero := 100, ano := 2020 }, artigo := 500, paragrafo := 0, inciso := 0 }
    .proprietario [] := by decide +kernel

-- Contraexemplo: faixa invertida não pode satisfazer `FaixasMultaIncompativeisExtraidasConfere`
example : ¬ FaixasMultaIncompativeisExtraidasConfere
    { exFaixa1 with trechoExato := "multa de 20 a 10 UFM" }
    { exClausula1 with trechoExato := "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 20 a 10 UFM." }
    exCatLc100 exFaixa2 exClausula2 exCatLc101
    2000 1000 3000 6000 .ufm
    { norma := { tipo := .lc, numero := 100, ano := 2020 }, artigo := 500, paragrafo := 0, inciso := 0 }
    .proprietario [] := by decide +kernel

-- Contraexemplo: unidades diferentes (BRL vs UFM)
example : ¬ FaixasMultaIncompativeisExtraidasConfere
    exFaixa1 exClausula1 exCatLc100
    { exFaixa2 with trechoExato := "multa de R$ 30 a R$ 60", fim := 107 }
    { exClausula2 with trechoExato := "Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, multa de R$ 30 a R$ 60.", fim := 108 }
    exCatLc101
    1000 2000 3000 6000 .ufm
    { norma := { tipo := .lc, numero := 100, ano := 2020 }, artigo := 500, paragrafo := 0, inciso := 0 }
    .proprietario [] := by decide +kernel

-- Contraexemplo: extremidades tangentes são compatíveis
example : ¬ FaixasMultaIncompativeisExtraidasConfere
    exFaixa1 exClausula1 exCatLc100
    { exFaixa2 with trechoExato := "multa de 20 a 25 UFM" }
    { exClausula2 with trechoExato := "Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, multa de 20 a 25 UFM." }
    exCatLc101
    1000 2000 2000 2500 .ufm
    { norma := { tipo := .lc, numero := 100, ano := 2020 }, artigo := 500, paragrafo := 0, inciso := 0 }
    .proprietario [] := by decide +kernel

/-! ## Crédito adicional: observações positivas verificadas no kernel (Wave 3 / Issue 6) -/

/-- Tipo explícito de crédito adicional autorizado (exclui créditos extraordinários). -/
inductive TipoCreditoAdicional where
  | suplementar
  | especial
deriving Repr, DecidableEq

/-- Limite monetário decodificado de uma cláusula de autorização de crédito adicional.
    Não usa sentinela zero: referências cruzadas e ausência de teto decodificado têm
    construtores próprios. -/
inductive LimiteCredito where
  | monetario (moeda : BrLaw.Texto.Moeda) (valorCentavos : Nat)
  | referenciaCruzada
  | desconhecido
deriving Repr, DecidableEq

/-- Observação positiva verificada no kernel para `credito_adicional_sem_fonte_ou_ilimitado`
    (Wave 3 / Issue 6). Nunca declara ausência integral de fonte ou de teto na norma
    (reservado à varredura exaustiva da Issue 7). -/
inductive ObservacaoCreditoPositiva where
  | coberturaInsuficiente (moeda : BrLaw.Texto.Moeda) (tetoCentavos coberturaCentavos : Nat)
  | delegacaoDecretoComTeto (moeda : BrLaw.Texto.Moeda) (tetoCentavos : Nat)
  | dotacaoGenericaObservada (tetoOpcional : Option (BrLaw.Texto.Moeda × Nat))
deriving Repr, DecidableEq

/-- Projeta uma observação positiva para `BrLaw.Regras.CreditoAdicionalLegal` sob um teto
    arbitrário no ramo de dotação genérica (evitando projetar "teto não decodificado" como
    "teto ausente"). -/
def ObservacaoCreditoPositiva.paraRegraComTeto
    (obs : ObservacaoCreditoPositiva) (tetoGenerico : Option Nat) :
    BrLaw.Regras.CreditoAdicionalLegal :=
  match obs with
  | .coberturaInsuficiente _ teto cob =>
    { ehLoa := false, ehExtraordinario := false, tetoCentavos := some teto, fonte := .art43Especificada cob }
  | .delegacaoDecretoComTeto _ teto =>
    { ehLoa := false, ehExtraordinario := false, tetoCentavos := some teto, fonte := .delegadaDecreto }
  | .dotacaoGenericaObservada _ =>
    { ehLoa := false, ehExtraordinario := false, tetoCentavos := tetoGenerico, fonte := .dotacaoGenerica }

/-- Dobra linear sobre `partes` em `(comprimentoEmCodepoints, linhas)`, invariante à fronteira
    dos blocos (`trechoPartes`). Remove apenas `\r` final de cada linha para inspeção lexical,
    preservando a contagem exata de codepoints. -/
private def partesParaLinhasEComp (partes : List String) : Nat × List (List Char) :=
  let (len, curRev, linhasRev) :=
    partes.foldl (fun (len, curRev, linhasRev) p =>
      (BrLaw.Texto.stringToChars p).foldl (fun (l, cr, lr) c =>
        if c == '\n' then
          let crClean := match cr with | '\r' :: rest => rest | _ => cr
          (l + 1, [], crClean.reverse :: lr)
        else
          (l + 1, c :: cr, lr)
      ) (len, curRev, linhasRev)
    ) (0, [], [])
  let curClean := match curRev with | '\r' :: rest => rest | _ => curRev
  (len, (curClean.reverse :: linhasRev).reverse)

private def ehEspacoHorizCred (c : Char) : Bool :=
  c == ' ' || c == '\t' || c == Char.ofNat 0xA0

private def apararEspacosHorizCred (cs : List Char) : List Char :=
  let cs1 := cs.dropWhile ehEspacoHorizCred
  (cs1.reverse.dropWhile ehEspacoHorizCred).reverse

private def ehLetraCred (c : Char) : Bool :=
  let a := charAsciiMinuscula c
  'a' ≤ a && a ≤ 'z'

private def ehAlnumCred (c : Char) : Bool :=
  ehLetraCred c || ehDigitoAscii c

/-- Vocabulário fechado de palavras-chave inspecionadas no kernel para Wave 3 / Issue 6.
    Evita `String.ofList` e comparações de `ByteArray` durante `decide +kernel`. -/
private inductive CredKw where
  | a | aberto | abertos | abrir | acima | adicionais | adicional | advindo | advindos
  | alem | anterior | anteriore | anual | anulacao | anexo | apontara | arrecadacao
  | art | arte | artigo | artigos | arts | atendido | atendidos | auto | autorizacao
  | autorizada | autorizado
  | bem | bilhao | bilhoes | btn
  | calamidade | cento | cobertura | coberto | com | como | comocao | complementado
  | conforme | consignadas | constante | constituicao | conta | correra | correrao
  | credito | creditos | cruzado | cruzados | cruzeiro | cruzeiros
  | da | dada | das | de | decreto | definira | definido | definidos | depende
  | despesa | desta | deste | determinara | diretrizes | do | dos | dotacao | dotacoes
  | em | encerrada | eredito | especial | especiais | especificara | estabelecera
  | estima | excesso | extraordinaria | extraordinarias | extraordinario | extraordinarios
  | federal | fica | ficam | financeiro | fixa | fixada | fixara | fontes
  | geral | guerra
  | igual | inciso | indicara | interna
  | ldo | lei | loa
  | mediante | mencionado | mesmo | mil | milhao | milhoes | minimo | minimos
  | nao | nos | nova | novo | novos
  | o | operacao | operacoes | orcamentaria | orcamentarias | orcamento | oredito
  | oriundos | os | outras | outros
  | para | paragrafo | passa | passam | plano | plurianual | podera | poderao | por
  | ppa | previa | proibido | proibida | proibidos | proibidas | propria | proprias
  | proprios | provenientes | publica
  | reais | real | receita | recurso | recursos | redacao | reducao | referido
  | remanescente | revogada | revogado | rizado
  | salario | salarios | sem | ser | serem | servira | servirao | sm | so | somente
  | subtotal | superavit | suplementar | suplementares | suprimida | suprimido
  | tabela | texto | total
  | ufir | ufm | unico
  | valor | vedada | vedadas | vedado | vedados | verba | verbas | vetada | vetado
  | via | vigencia | vigente | vigentes | vigorar
deriving Repr, DecidableEq

private inductive CredTok where
  | kw (k : CredKw)
  | otherWord
  | num (cs : List Char)
  | sym (c : Char)
deriving Repr, DecidableEq

private def classificarPalavraCred : List Char → CredTok
  | ['a'] => .kw .a
  | 'a' :: rest =>
    match rest with
    | ['b', 'e', 'r', 't', 'o'] => .kw .aberto
    | ['b', 'e', 'r', 't', 'o', 's'] => .kw .abertos
    | ['b', 'r', 'i', 'r'] => .kw .abrir
    | ['c', 'i', 'm', 'a'] => .kw .acima
    | ['d', 'i', 'c', 'i', 'o', 'n', 'a', 'i', 's'] => .kw .adicionais
    | ['d', 'i', 'c', 'i', 'o', 'n', 'a', 'l'] => .kw .adicional
    | ['d', 'v', 'i', 'n', 'd', 'o'] => .kw .advindo
    | ['d', 'v', 'i', 'n', 'd', 'o', 's'] => .kw .advindos
    | ['l', 'e', 'm'] => .kw .alem
    | ['n', 'e', 'x', 'o'] => .kw .anexo
    | ['n', 't', 'e', 'r', 'i', 'o', 'r'] => .kw .anterior
    | ['n', 't', 'e', 'r', 'i', 'o', 'r', 'e'] => .kw .anteriore
    | ['n', 'u', 'a', 'l'] => .kw .anual
    | ['n', 'u', 'l', 'a', 'c', 'a', 'o'] => .kw .anulacao
    | ['p', 'o', 'n', 't', 'a', 'r', 'a'] => .kw .apontara
    | ['r', 'r', 'e', 'c', 'a', 'd', 'a', 'c', 'a', 'o'] => .kw .arrecadacao
    | ['r', 't'] => .kw .art
    | ['r', 't', 'e'] => .kw .arte
    | ['r', 't', 'i', 'g', 'o'] => .kw .artigo
    | ['r', 't', 'i', 'g', 'o', 's'] => .kw .artigos
    | ['r', 't', 's'] => .kw .arts
    | ['t', 'e', 'n', 'd', 'i', 'd', 'o'] => .kw .atendido
    | ['t', 'e', 'n', 'd', 'i', 'd', 'o', 's'] => .kw .atendidos
    | ['u', 't', 'o'] => .kw .auto
    | ['u', 't', 'o', 'r', 'i', 'z', 'a', 'c', 'a', 'o'] => .kw .autorizacao
    | ['u', 't', 'o', 'r', 'i', 'z', 'a', 'd', 'a'] => .kw .autorizada
    | ['u', 't', 'o', 'r', 'i', 'z', 'a', 'd', 'o'] => .kw .autorizado
    | _ => .otherWord
  | 'b' :: rest =>
    match rest with
    | ['e', 'm'] => .kw .bem
    | ['i', 'l', 'h', 'a', 'o'] => .kw .bilhao
    | ['i', 'l', 'h', 'o', 'e', 's'] => .kw .bilhoes
    | ['t', 'n'] => .kw .btn
    | _ => .otherWord
  | 'c' :: rest =>
    match rest with
    | ['a', 'l', 'a', 'm', 'i', 'd', 'a', 'd', 'e'] => .kw .calamidade
    | ['e', 'n', 't', 'o'] => .kw .cento
    | ['o', 'b', 'e', 'r', 't', 'o'] => .kw .coberto
    | ['o', 'b', 'e', 'r', 't', 'u', 'r', 'a'] => .kw .cobertura
    | ['o', 'm'] => .kw .com
    | ['o', 'm', 'o'] => .kw .como
    | ['o', 'm', 'o', 'c', 'a', 'o'] => .kw .comocao
    | ['o', 'm', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'd', 'o'] => .kw .complementado
    | ['o', 'n', 'f', 'o', 'r', 'm', 'e'] => .kw .conforme
    | ['o', 'n', 's', 'i', 'g', 'n', 'a', 'd', 'a', 's'] => .kw .consignadas
    | ['o', 'n', 's', 't', 'a', 'n', 't', 'e'] => .kw .constante
    | ['o', 'n', 's', 't', 'i', 't', 'u', 'i', 'c', 'a', 'o'] => .kw .constituicao
    | ['o', 'n', 't', 'a'] => .kw .conta
    | ['o', 'r', 'r', 'e', 'r', 'a'] => .kw .correra
    | ['o', 'r', 'r', 'e', 'r', 'a', 'o'] => .kw .correrao
    | ['r', 'e', 'd', 'i', 't', 'o'] => .kw .credito
    | ['r', 'e', 'd', 'i', 't', 'o', 's'] => .kw .creditos
    | ['r', 'u', 'z', 'a', 'd', 'o'] => .kw .cruzado
    | ['r', 'u', 'z', 'a', 'd', 'o', 's'] => .kw .cruzados
    | ['r', 'u', 'z', 'e', 'i', 'r', 'o'] => .kw .cruzeiro
    | ['r', 'u', 'z', 'e', 'i', 'r', 'o', 's'] => .kw .cruzeiros
    | _ => .otherWord
  | 'd' :: rest =>
    match rest with
    | ['a'] => .kw .da
    | ['a', 'd', 'a'] => .kw .dada
    | ['a', 's'] => .kw .das
    | ['e'] => .kw .de
    | ['e', 'c', 'r', 'e', 't', 'o'] => .kw .decreto
    | ['e', 'f', 'i', 'n', 'i', 'd', 'o'] => .kw .definido
    | ['e', 'f', 'i', 'n', 'i', 'd', 'o', 's'] => .kw .definidos
    | ['e', 'f', 'i', 'n', 'i', 'r', 'a'] => .kw .definira
    | ['e', 'p', 'e', 'n', 'd', 'e'] => .kw .depende
    | ['e', 's', 'p', 'e', 's', 'a'] => .kw .despesa
    | ['e', 's', 't', 'a'] => .kw .desta
    | ['e', 's', 't', 'e'] => .kw .deste
    | ['e', 't', 'e', 'r', 'm', 'i', 'n', 'a', 'r', 'a'] => .kw .determinara
    | ['i', 'r', 'e', 't', 'r', 'i', 'z', 'e', 's'] => .kw .diretrizes
    | ['o'] => .kw .do
    | ['o', 's'] => .kw .dos
    | ['o', 't', 'a', 'c', 'a', 'o'] => .kw .dotacao
    | ['o', 't', 'a', 'c', 'o', 'e', 's'] => .kw .dotacoes
    | _ => .otherWord
  | 'e' :: rest =>
    match rest with
    | ['m'] => .kw .em
    | ['n', 'c', 'e', 'r', 'r', 'a', 'd', 'a'] => .kw .encerrada
    | ['r', 'e', 'd', 'i', 't', 'o'] => .kw .eredito
    | ['s', 'p', 'e', 'c', 'i', 'a', 'i', 's'] => .kw .especiais
    | ['s', 'p', 'e', 'c', 'i', 'a', 'l'] => .kw .especial
    | ['s', 'p', 'e', 'c', 'i', 'f', 'i', 'c', 'a', 'r', 'a'] => .kw .especificara
    | ['s', 't', 'a', 'b', 'e', 'l', 'e', 'c', 'e', 'r', 'a'] => .kw .estabelecera
    | ['s', 't', 'i', 'm', 'a'] => .kw .estima
    | ['x', 'c', 'e', 's', 's', 'o'] => .kw .excesso
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'a'] => .kw .extraordinaria
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'a', 's'] => .kw .extraordinarias
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'o'] => .kw .extraordinario
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'o', 's'] => .kw .extraordinarios
    | _ => .otherWord
  | 'f' :: rest =>
    match rest with
    | ['e', 'd', 'e', 'r', 'a', 'l'] => .kw .federal
    | ['i', 'c', 'a'] => .kw .fica
    | ['i', 'c', 'a', 'm'] => .kw .ficam
    | ['i', 'n', 'a', 'n', 'c', 'e', 'i', 'r', 'o'] => .kw .financeiro
    | ['i', 'x', 'a'] => .kw .fixa
    | ['i', 'x', 'a', 'd', 'a'] => .kw .fixada
    | ['i', 'x', 'a', 'r', 'a'] => .kw .fixara
    | ['o', 'n', 't', 'e', 's'] => .kw .fontes
    | _ => .otherWord
  | 'g' :: rest =>
    match rest with
    | ['e', 'r', 'a', 'l'] => .kw .geral
    | ['u', 'e', 'r', 'r', 'a'] => .kw .guerra
    | _ => .otherWord
  | 'i' :: rest =>
    match rest with
    | ['g', 'u', 'a', 'l'] => .kw .igual
    | ['n', 'c', 'i', 's', 'o'] => .kw .inciso
    | ['n', 'd', 'i', 'c', 'a', 'r', 'a'] => .kw .indicara
    | ['n', 't', 'e', 'r', 'n', 'a'] => .kw .interna
    | _ => .otherWord
  | 'l' :: rest =>
    match rest with
    | ['d', 'o'] => .kw .ldo
    | ['e', 'i'] => .kw .lei
    | ['o', 'a'] => .kw .loa
    | _ => .otherWord
  | 'm' :: rest =>
    match rest with
    | ['e', 'd', 'i', 'a', 'n', 't', 'e'] => .kw .mediante
    | ['e', 'n', 'c', 'i', 'o', 'n', 'a', 'd', 'o'] => .kw .mencionado
    | ['e', 's', 'm', 'o'] => .kw .mesmo
    | ['i', 'l'] => .kw .mil
    | ['i', 'l', 'h', 'a', 'o'] => .kw .milhao
    | ['i', 'l', 'h', 'o', 'e', 's'] => .kw .milhoes
    | ['i', 'n', 'i', 'm', 'o'] => .kw .minimo
    | ['i', 'n', 'i', 'm', 'o', 's'] => .kw .minimos
    | _ => .otherWord
  | 'n' :: rest =>
    match rest with
    | ['a', 'o'] => .kw .nao
    | ['o', 's'] => .kw .nos
    | ['o', 'v', 'a'] => .kw .nova
    | ['o', 'v', 'o'] => .kw .novo
    | ['o', 'v', 'o', 's'] => .kw .novos
    | _ => .otherWord
  | ['o'] => .kw .o
  | 'o' :: rest =>
    match rest with
    | ['p', 'e', 'r', 'a', 'c', 'a', 'o'] => .kw .operacao
    | ['p', 'e', 'r', 'a', 'c', 'o', 'e', 's'] => .kw .operacoes
    | ['r', 'c', 'a', 'm', 'e', 'n', 't', 'a', 'r', 'i', 'a'] => .kw .orcamentaria
    | ['r', 'c', 'a', 'm', 'e', 'n', 't', 'a', 'r', 'i', 'a', 's'] => .kw .orcamentarias
    | ['r', 'c', 'a', 'm', 'e', 'n', 't', 'o'] => .kw .orcamento
    | ['r', 'e', 'd', 'i', 't', 'o'] => .kw .oredito
    | ['r', 'i', 'u', 'n', 'd', 'o', 's'] => .kw .oriundos
    | ['s'] => .kw .os
    | ['u', 't', 'r', 'a', 's'] => .kw .outras
    | ['u', 't', 'r', 'o', 's'] => .kw .outros
    | _ => .otherWord
  | 'p' :: rest =>
    match rest with
    | ['a', 'r', 'a'] => .kw .para
    | ['a', 'r', 'a', 'g', 'r', 'a', 'f', 'o'] => .kw .paragrafo
    | ['a', 's', 's', 'a'] => .kw .passa
    | ['a', 's', 's', 'a', 'm'] => .kw .passam
    | ['l', 'a', 'n', 'o'] => .kw .plano
    | ['l', 'u', 'r', 'i', 'a', 'n', 'u', 'a', 'l'] => .kw .plurianual
    | ['o', 'd', 'e', 'r', 'a'] => .kw .podera
    | ['o', 'd', 'e', 'r', 'a', 'o'] => .kw .poderao
    | ['o', 'r'] => .kw .por
    | ['p', 'a'] => .kw .ppa
    | ['r', 'e', 'v', 'i', 'a'] => .kw .previa
    | ['r', 'o', 'i', 'b', 'i', 'd', 'a'] => .kw .proibida
    | ['r', 'o', 'i', 'b', 'i', 'd', 'a', 's'] => .kw .proibidas
    | ['r', 'o', 'i', 'b', 'i', 'd', 'o'] => .kw .proibido
    | ['r', 'o', 'i', 'b', 'i', 'd', 'o', 's'] => .kw .proibidos
    | ['r', 'o', 'p', 'r', 'i', 'a'] => .kw .propria
    | ['r', 'o', 'p', 'r', 'i', 'a', 's'] => .kw .proprias
    | ['r', 'o', 'p', 'r', 'i', 'o', 's'] => .kw .proprios
    | ['r', 'o', 'v', 'e', 'n', 'i', 'e', 'n', 't', 'e', 's'] => .kw .provenientes
    | ['u', 'b', 'l', 'i', 'c', 'a'] => .kw .publica
    | _ => .otherWord
  | 'r' :: rest =>
    match rest with
    | ['e', 'a', 'i', 's'] => .kw .reais
    | ['e', 'a', 'l'] => .kw .real
    | ['e', 'c', 'e', 'i', 't', 'a'] => .kw .receita
    | ['e', 'c', 'u', 'r', 's', 'o'] => .kw .recurso
    | ['e', 'c', 'u', 'r', 's', 'o', 's'] => .kw .recursos
    | ['e', 'd', 'a', 'c', 'a', 'o'] => .kw .redacao
    | ['e', 'd', 'u', 'c', 'a', 'o'] => .kw .reducao
    | ['e', 'f', 'e', 'r', 'i', 'd', 'o'] => .kw .referido
    | ['e', 'm', 'a', 'n', 'e', 's', 'c', 'e', 'n', 't', 'e'] => .kw .remanescente
    | ['e', 'v', 'o', 'g', 'a', 'd', 'a'] => .kw .revogada
    | ['e', 'v', 'o', 'g', 'a', 'd', 'o'] => .kw .revogado
    | ['i', 'z', 'a', 'd', 'o'] => .kw .rizado
    | _ => .otherWord
  | 's' :: rest =>
    match rest with
    | ['a', 'l', 'a', 'r', 'i', 'o'] => .kw .salario
    | ['a', 'l', 'a', 'r', 'i', 'o', 's'] => .kw .salarios
    | ['e', 'm'] => .kw .sem
    | ['e', 'r'] => .kw .ser
    | ['e', 'r', 'e', 'm'] => .kw .serem
    | ['e', 'r', 'v', 'i', 'r', 'a'] => .kw .servira
    | ['e', 'r', 'v', 'i', 'r', 'a', 'o'] => .kw .servirao
    | ['m'] => .kw .sm
    | ['o'] => .kw .so
    | ['o', 'm', 'e', 'n', 't', 'e'] => .kw .somente
    | ['u', 'b', 't', 'o', 't', 'a', 'l'] => .kw .subtotal
    | ['u', 'p', 'e', 'r', 'a', 'v', 'i', 't'] => .kw .superavit
    | ['u', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r'] => .kw .suplementar
    | ['u', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r', 'e', 's'] => .kw .suplementares
    | ['u', 'p', 'r', 'i', 'm', 'i', 'd', 'a'] => .kw .suprimida
    | ['u', 'p', 'r', 'i', 'm', 'i', 'd', 'o'] => .kw .suprimido
    | _ => .otherWord
  | 't' :: rest =>
    match rest with
    | ['a', 'b', 'e', 'l', 'a'] => .kw .tabela
    | ['e', 'x', 't', 'o'] => .kw .texto
    | ['o', 't', 'a', 'l'] => .kw .total
    | _ => .otherWord
  | 'u' :: rest =>
    match rest with
    | ['f', 'i', 'r'] => .kw .ufir
    | ['f', 'm'] => .kw .ufm
    | ['n', 'i', 'c', 'o'] => .kw .unico
    | _ => .otherWord
  | 'v' :: rest =>
    match rest with
    | ['a', 'l', 'o', 'r'] => .kw .valor
    | ['e', 'd', 'a', 'd', 'a'] => .kw .vedada
    | ['e', 'd', 'a', 'd', 'a', 's'] => .kw .vedadas
    | ['e', 'd', 'a', 'd', 'o'] => .kw .vedado
    | ['e', 'd', 'a', 'd', 'o', 's'] => .kw .vedados
    | ['e', 'r', 'b', 'a'] => .kw .verba
    | ['e', 'r', 'b', 'a', 's'] => .kw .verbas
    | ['e', 't', 'a', 'd', 'a'] => .kw .vetada
    | ['e', 't', 'a', 'd', 'o'] => .kw .vetado
    | ['i', 'a'] => .kw .via
    | ['i', 'g', 'e', 'n', 'c', 'i', 'a'] => .kw .vigencia
    | ['i', 'g', 'e', 'n', 't', 'e'] => .kw .vigente
    | ['i', 'g', 'e', 'n', 't', 'e', 's'] => .kw .vigentes
    | ['i', 'g', 'o', 'r', 'a', 'r'] => .kw .vigorar
    | _ => .otherWord
  | _ => .otherWord

private def flushTokCred (mode : TokModeMulta) (acc : List CredTok) : List CredTok :=
  match mode with
  | .idle => acc
  | .inWord cur => classificarPalavraCred cur.reverse :: acc
  | .inNum cur => .num cur.reverse :: acc
  | .inNumDot cur => .sym '.' :: .num cur.reverse :: acc

private def tokenizarCharsCred (cs : List Char) : List CredTok :=
  let rec go (rest : List Char) (mode : TokModeMulta) (acc : List CredTok) : List CredTok :=
    match rest with
    | [] => (flushTokCred mode acc).reverse
    | c :: tl =>
      let cNorm := if ehSuperscriptDois c then '2' else c
      match mode with
      | .inNumDot cur =>
        if ehDigitoAscii cNorm then
          go tl (.inNum (cNorm :: '.' :: cur)) acc
        else
          let acc1 := .sym '.' :: .num cur.reverse :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .inNum cur =>
        if ehDigitoAscii cNorm then
          go tl (.inNum (cNorm :: cur)) acc
        else if cNorm == '.' then
          go tl (.inNumDot cur) acc
        else
          let acc1 := .num cur.reverse :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .inWord cur =>
        if ehLetraMulta cNorm then
          go tl (.inWord (charAsciiMinuscula cNorm :: cur)) acc
        else
          let acc1 := classificarPalavraCred cur.reverse :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehDigitoAscii cNorm then go tl (.inNum [cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .idle =>
        if ehEspaco cNorm then go tl .idle acc
        else if ehDigitoAscii cNorm then go tl (.inNum [cNorm]) acc
        else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc
        else go tl .idle (.sym cNorm :: acc)
  go cs .idle []

private def existeEmCredToks (pred : List CredTok → Bool) : List CredTok → Bool
  | [] => false
  | ts@(_ :: rest) => if pred ts then true else existeEmCredToks pred rest

private def decodificarNatDigitosCharsCred (cs : List Char) (minLen maxLen : Nat) : Option Nat :=
  let len := cs.length
  if len < minLen || len > maxLen then none
  else
    cs.foldlM (fun acc c =>
      if ehDigitoAscii c then some (acc * 10 + (c.toNat - '0'.toNat))
      else none
    ) 0

private def dividirCharsPor (sep : Char) (cs : List Char) : List (List Char) :=
  let (curRev, groupsRev) := cs.foldl (fun (cur, groups) c =>
    if c == sep then ([], cur.reverse :: groups)
    else (c :: cur, groups)
  ) ([], [])
  (curRev.reverse :: groupsRev).reverse

private def decodificarInteiroAgrupadoCharsCred (cs : List Char) (exigeAgrupamento4 : Bool) : Option Nat :=
  if cs.isEmpty then none
  else
    match dividirCharsPor '.' cs with
    | [unico] =>
      if exigeAgrupamento4 && unico.length ≥ 4 then none
      else decodificarNatDigitosCharsCred unico 1 unico.length
    | primeiro :: resto =>
      if primeiro.length < 1 || primeiro.length > 3 then none
      else
        match decodificarNatDigitosCharsCred primeiro 1 3 with
        | none => none
        | some acc0 =>
          let rec go : List (List Char) → Nat → Option Nat
            | [], acc => some acc
            | g :: gs, acc =>
              if g.length != 3 then none
              else
                match decodificarNatDigitosCharsCred g 3 3 with
                | none => none
                | some v => go gs (acc * 1000 + v)
          go resto acc0
    | [] => none

private def decodificarValorEscaladoCharsCred (cs : List Char) (obrigatorio2 : Bool) : Option Nat :=
  match dividirCharsPor ',' cs with
  | [inteiroCs] =>
    if obrigatorio2 then none
    else (decodificarInteiroAgrupadoCharsCred inteiroCs false).map (· * 100)
  | [inteiroCs, fracCs] =>
    match decodificarInteiroAgrupadoCharsCred inteiroCs obrigatorio2 with
    | none => none
    | some inteiro =>
      if fracCs.length != 2 then none
      else (decodificarNatDigitosCharsCred fracCs 2 2).map (fun f => inteiro * 100 + f)
  | _ => none

/-- Junta hifenização de quebra de linha (`letra + '-' + quebra + letra`) entre linhas consecutivas. -/
private def deshifenizarLinhasCred (xs : List (List Char)) : List (List Char) :=
  let rec go : Nat → List (List Char) → List (List Char)
    | 0, l => l
    | _, [] => []
    | _, [l] => [l]
    | fuel + 1, l1 :: l2 :: rest =>
      let t1 := (l1.reverse.dropWhile ehEspacoHorizCred)
      let t2 := l2.dropWhile ehEspacoHorizCred
      match t1, t2 with
      | '-' :: prev :: revHead, c2 :: _ =>
        if ehLetraCred prev && ehLetraCred c2 then
          let joined := (prev :: revHead).reverse ++ t2
          go fuel (joined :: rest)
        else
          l1 :: go fuel (l2 :: rest)
      | _, _ => l1 :: go fuel (l2 :: rest)
  go xs.length xs

private def juntarLinhasComEspaco (linhas : List (List Char)) : List Char :=
  (linhas.foldl (fun accRev l =>
    let acc1 := if accRev.isEmpty then accRev else ' ' :: accRev
    l.foldl (fun r c => c :: r) acc1
  ) []).reverse

private def tokenizarLinhasCred (linhas : List (List Char)) : List CredTok :=
  tokenizarCharsCred (juntarLinhasComEspaco (deshifenizarLinhasCred linhas))

private def textoEhLoaOuOrcamento (s : String) : Bool :=
  let ts := tokenizarCharsCred (BrLaw.Texto.stringToChars s)
  ts.isEmpty ||
  existeEmCredToks (fun
    | .kw .lei :: .kw .orcamentaria :: _ => true
    | .kw .orcamento :: .kw .anual :: _ => true
    | .kw .orcamento :: .kw .geral :: _ => true
    | .kw .estima :: .kw .a :: .kw .receita :: _ => true
    | .kw .fixa :: .kw .a :: .kw .despesa :: _ => true
    | .kw .diretrizes :: .kw .orcamentarias :: _ => true
    | .kw .plano :: .kw .plurianual :: _ => true
    | .kw .loa :: _ => true
    | .kw .ldo :: _ => true
    | .kw .ppa :: _ => true
    | _ => false) ts

private def ehDataEraCruzeiro (d : Nat) : Bool :=
  (19421101 ≤ d && d < 19670213) ||
  (19700515 ≤ d && d < 19860228) ||
  (19900316 ≤ d && d < 19930801)

private def ehDataSemCentavosCruzeiro (d : Nat) : Bool :=
  19840816 ≤ d && d < 19860228

private def moedaCompativelComData (m : BrLaw.Texto.Moeda) (dataOpt : Option Nat) (centavos : Nat) : Bool :=
  match dataOpt with
  | none => false
  | some d =>
    match m with
    | .brl => d ≥ 19940701
    | .cr => ehDataEraCruzeiro d && !(ehDataSemCentavosCruzeiro d && centavos % 100 != 0)
    | .cz => 19860228 ≤ d && d < 19890116
    | .ncz => 19890116 ≤ d && d < 19900316
    | .ncr => 19670213 ≤ d && d < 19700515
    | .crReal => 19930801 ≤ d && d < 19940701

/-- Verifica que o parêntese imediato após um valor monetário com prefixo OCR (`Cf`, `(r$`)
    corrobora explicitamente a unidade `"cruzeiro"`/`"cruzeiros"`, sem unidade concorrente. -/
private def parenteseCorroboraCruzeiro (tail : List Char) : Bool :=
  let rec pularAteAbre : Nat → List Char → Option (List Char)
    | 0, _ => none
    | _, [] => none
    | fuel + 1, c :: rest =>
      if c == '(' then some rest
      else if ehEspaco c || c == '-' || c == '.' || c == '|' then pularAteAbre fuel rest
      else none
  let rec lerAteFecha : Nat → List Char → List Char → Option (List Char)
    | 0, _, _ => none
    | _, [], _ => none
    | fuel + 1, c :: rest, accRev =>
      if c == ')' then some accRev.reverse
      else if c == '(' then none
      else lerAteFecha fuel rest (c :: accRev)
  match pularAteAbre 12 tail with
  | none => false
  | some innerStart =>
    match lerAteFecha 180 innerStart [] with
    | none => false
    | some innerCs =>
      let ts := tokenizarCharsCred innerCs
      let temCruzeiro := ts.any fun | .kw .cruzeiro | .kw .cruzeiros => true | _ => false
      let temUnidadeConcorrente :=
        ts.any (fun
          | .kw .novo | .kw .novos | .kw .real | .kw .reais
          | .kw .cruzado | .kw .cruzados | .kw .ufm | .kw .ufir
          | .sym '%' => true
          | _ => false) ||
        existeEmCredToks (fun | .kw .por :: .kw .cento :: _ => true | _ => false) ts
      temCruzeiro && !temUnidadeConcorrente

private def caudaMonetariaProibida (tail : List Char) : Bool :=
  match tail with
  | [] => false
  | c :: _ =>
    if ehAlnumCred c || c == '%' || c == ',' then true
    else
      match tokenizarCharsCred (tail.take 32) with
      | .sym '%' :: _ => true
      | .kw .por :: .kw .cento :: _ => true
      | .kw .salario :: .kw .minimo :: _
      | .kw .salarios :: .kw .minimos :: _ => true
      | .kw k :: _ =>
        match k with
        | .mil | .milhao | .milhoes | .bilhao | .bilhoes
        | .ufm | .ufir | .btn | .sm => true
        | _ => false
      | _ => false

private def lerLiteralMonetario (cs : List Char) : Option (Nat × List Char) :=
  let cs1 := cs.dropWhile ehEspacoHorizCred
  let rec pegarNum (rest : List Char) (accRev : List Char) : List Char × List Char :=
    match rest with
    | c :: tl =>
      if ehDigitoAscii c || c == '.' || c == ',' then
        pegarNum tl (c :: accRev)
      else
        (accRev.reverse, rest)
    | [] => (accRev.reverse, [])
  let (rawNum, afterRaw) := pegarNum cs1 []
  -- Remove um único ponto final de frase após `,dd` (ex.: `R$ 100.000,00.`).
  let (numCs, afterNum) :=
    match rawNum.reverse with
    | '.' :: d2 :: d1 :: ',' :: revRest =>
      if ehDigitoAscii d1 && ehDigitoAscii d2 then
        ((d2 :: d1 :: ',' :: revRest).reverse, '.' :: afterRaw)
      else
        (rawNum, afterRaw)
    | _ => (rawNum, afterRaw)
  if numCs.isEmpty then none
  else
    let valOpt := decodificarValorEscaladoCharsCred numCs (numCs.contains ',')
    match valOpt with
    | none => none
    | some v =>
      if v == 0 || caudaMonetariaProibida afterNum then none
      else some (v, afterNum)

/-- Escaneia todos os valores monetários em `cs` sob a data de sanção `dataOpt`.
    Retorna `none` em qualquer símbolo monetário malformado, fora da era ou sem corroboração
    obrigatória (fail-closed). -/
private def escanearValoresMonetarios
    (cs : List Char) (dataOpt : Option Nat) : Option (List (BrLaw.Texto.Moeda × Nat)) :=
  let rec go : Nat → Bool → List Char → List (BrLaw.Texto.Moeda × Nat) →
      Option (List (BrLaw.Texto.Moeda × Nat))
    | _, _, [], accRev => some accRev.reverse
    | 0, _, _ :: _, _ => none
    | fuel + 1, prevAlnum, c :: tl, accRev =>
      if c == 'R' then
        match tl with
        | '$' :: rest =>
          if prevAlnum then go fuel true tl accRev
          else match lerLiteralMonetario rest with
            | some (v, after) =>
              if moedaCompativelComData .brl dataOpt v then go fuel false after ((.brl, v) :: accRev)
              else none
            | none => none
        | _ => go fuel true tl accRev
      else if c == 'C' then
        if prevAlnum then go fuel true tl accRev
        else match tl with
          | 'r' :: '$' :: rest =>
            match lerLiteralMonetario rest with
            | some (v, after) =>
              if moedaCompativelComData .cr dataOpt v then go fuel false after ((.cr, v) :: accRev)
              else none
            | none => none
          | 'R' :: '$' :: rest =>
            match lerLiteralMonetario rest with
            | some (v, after) =>
              if moedaCompativelComData .crReal dataOpt v then go fuel false after ((.crReal, v) :: accRev)
              else none
            | none => none
          | 'z' :: '$' :: rest =>
            match lerLiteralMonetario rest with
            | some (v, after) =>
              if moedaCompativelComData .cz dataOpt v then go fuel false after ((.cz, v) :: accRev)
              else none
            | none => none
          | 'f' :: sp :: rest =>
            if ehEspacoHorizCred sp then
              match rest.dropWhile ehEspacoHorizCred with
              | d :: _ =>
                if ehDigitoAscii d then
                  match lerLiteralMonetario rest with
                  | some (v, after) =>
                    if moedaCompativelComData .cr dataOpt v && parenteseCorroboraCruzeiro after then
                      go fuel false after ((.cr, v) :: accRev)
                    else none
                  | none => none
                else
                  go fuel true tl accRev
              | [] => go fuel true tl accRev
            else
              go fuel true tl accRev
          | _ => go fuel true tl accRev
      else if c == 'N' then
        if prevAlnum then go fuel true tl accRev
        else match tl with
          | 'C' :: 'z' :: '$' :: rest =>
            match lerLiteralMonetario rest with
            | some (v, after) =>
              if moedaCompativelComData .ncz dataOpt v then go fuel false after ((.ncz, v) :: accRev)
              else none
            | none => none
          | 'C' :: 'r' :: '$' :: rest =>
            match lerLiteralMonetario rest with
            | some (v, after) =>
              if moedaCompativelComData .ncr dataOpt v then go fuel false after ((.ncr, v) :: accRev)
              else none
            | none => none
          | _ => go fuel true tl accRev
      else if c == '(' then
        match tl with
        | 'r' :: '$' :: rest =>
          match lerLiteralMonetario rest with
          | some (v, after) =>
            if moedaCompativelComData .cr dataOpt v && parenteseCorroboraCruzeiro after then
              go fuel false after ((.cr, v) :: accRev)
            else none
          | none => none
        | _ => go fuel false tl accRev
      else if c == '$' then
        -- Símbolo `$` isolado ou prefixo monetário desconhecido (ex.: `C$`, `G$`, `US$`): fail-closed.
        none
      else
        go fuel (ehAlnumCred c) tl accRev
  go (cs.length + 1) false cs []

private inductive CabecalhoLinhaCred where
  | artigo (num : Nat) (restoLinha : List Char)
  | paragrafoUnico (restoLinha : List Char)
  | outro
deriving Repr, DecidableEq

/-- Verifica prefixo OCR estreito no início da linha antes de `Art.`/`Parágrafo único`:
    comprimento ≤ 12, sem aspas, sem dígitos e sem nenhuma palavra com 3+ letras. -/
private def prefixoOcrCabecalhoValido (pre : List Char) : Bool :=
  let rec go (len wordLen : Nat) : List Char → Bool
    | [] => true
    | c :: rest =>
      let len' := len + 1
      if len' > 12 || ehDigitoAscii c ||
         c == '"' || c == '“' || c == '”' || c == '\'' || c == '‘' || c == '’' then
        false
      else if ehLetraCred c then
        let wl := wordLen + 1
        if wl > 2 then false else go len' wl rest
      else
        go len' 0 rest
  go 0 0 pre

private def pularOrdinalCred : List CredTok → List CredTok
  | .sym 'º' :: rest => rest
  | .sym '°' :: rest => rest
  | .kw .o :: rest => rest
  | ts => ts

private def ehCitacaoArtigoPosCabecalho (ts : List CredTok) : Bool :=
  match ts with
  | .sym ',' :: .kw .inciso :: _
  | .sym ',' :: .kw .paragrafo :: _
  | .sym ',' :: .sym '§' :: _
  | .sym ',' :: .kw .da :: .kw .lei :: _
  | .kw .da :: .kw .lei :: _
  | .kw .desta :: .kw .lei :: _
  | .kw .do :: .kw .decreto :: _ => true
  | _ => false

private def tentarCabecalhoAqui (cs : List Char) : Option CabecalhoLinhaCred :=
  let ts := tokenizarCharsCred (cs.take 48)
  match ts with
  | .kw .artigo :: .num nCs :: rest
  | .kw .art :: .sym '.' :: .num nCs :: rest
  | .kw .art :: .sym ',' :: .num nCs :: rest
  | .kw .art :: .num nCs :: rest
  | .kw .arte :: .num nCs :: rest =>
    match decodificarNatDigitosCharsCred nCs 1 4 with
    | some n =>
      if n == 0 then none
      else
        let restNoOrd := pularOrdinalCred rest
        if ehCitacaoArtigoPosCabecalho restNoOrd then none
        else some (.artigo n cs)
    | none => none
  | .kw .paragrafo :: .kw .unico :: rest =>
    match rest with
    | .kw .do :: _ | .kw .da :: _ | .kw .deste :: _ | .sym ',' :: _ => none
    | _ => some (.paragrafoUnico cs)
  | _ => none

private def classificarCabecalhoLinha (linha : List Char) : CabecalhoLinhaCred :=
  let trimmed := apararEspacosHorizCred linha
  let rec procurar (preRev : List Char) (rest : List Char) : CabecalhoLinhaCred :=
    match rest with
    | [] => .outro
    | c :: tl =>
      let atBoundary := match preRev with | [] => true | p :: _ => !ehAlnumCred p
      let cl := charAsciiMinuscula c
      if atBoundary && (cl == 'a' || cl == 'p') && prefixoOcrCabecalhoValido preRev.reverse then
        match tentarCabecalhoAqui rest with
        | some cab => cab
        | none =>
          if preRev.length ≥ 12 then .outro
          else procurar (c :: preRev) tl
      else if preRev.length ≥ 12 || ehDigitoAscii c then .outro
      else procurar (c :: preRev) tl
  procurar [] trimmed

private def linhaNaoVaziaCred (l : List Char) : Bool :=
  !(apararEspacosHorizCred l).isEmpty

private def linhaComecaComTabelaDotacao (l : List Char) : Bool :=
  let trimmed := apararEspacosHorizCred l
  match tokenizarCharsCred (trimmed.take 24) with
  | .num n1 :: .sym '-' :: _ => n1.contains '.'
  | .num n1 :: .sym '–' :: _ => n1.contains '.'
  | .num n1 :: .sym '—' :: _ => n1.contains '.'
  | .num n1 :: .kw _ :: _ | .num n1 :: .otherWord :: _ =>
    let parts := dividirCharsPor '.' n1
    parts.length ≥ 3
  | _ => false

/-- Classifica códigos de classificação econômica `3.x.xx.xx...` ou `4.x.xx.xx...` em uma linha
    que carrega valor monetário: rejeita códigos malformados (ex.: `3.3.90.397.0000`) e
    agregadores de grupo (`x.x.xx.00` / `x.x.xx.00.0000`). -/
private inductive StatusCodigoDotacaoLinha where
  | semCodigo
  | folhaValida
  | invalidoOuAgregador
deriving Repr, DecidableEq

private def classificarCodigoDotacaoEconomica (nCs : List Char) : StatusCodigoDotacaoLinha :=
  let parts := dividirCharsPor '.' nCs
  match parts with
  | [c1] :: [c2] :: g3 :: g4 :: rest =>
    if (c1 == '3' || c1 == '4') && ehDigitoAscii c2 then
      let g3Ok := g3.length == 2 && g3.all ehDigitoAscii
      let g4Ok := g4.length == 2 && g4.all ehDigitoAscii
      let restOk := rest.all fun g => (g.length == 2 || g.length == 4) && g.all ehDigitoAscii
      if !g3Ok || !g4Ok || !restOk then
        .invalidoOuAgregador
      else if g4 == ['0', '0'] then
        .invalidoOuAgregador
      else
        .folhaValida
    else
      .semCodigo
  | _ => .semCodigo

private def statusDotacaoEmTokens (ts : List CredTok) : StatusCodigoDotacaoLinha :=
  ts.foldl (fun acc t =>
    match acc, t with
    | .invalidoOuAgregador, _ => .invalidoOuAgregador
    | _, .num nCs =>
      match classificarCodigoDotacaoEconomica nCs with
      | .invalidoOuAgregador => .invalidoOuAgregador
      | .folhaValida => .folhaValida
      | .semCodigo => acc
    | _, _ => acc
  ) .semCodigo

private def temAspasDeCitacao (linhas : List (List Char)) : Bool :=
  let (temReta, temAbre, temFecha) :=
    linhas.foldl (fun (r, a, f) l =>
      l.foldl (fun (r, a, f) c =>
        (r || c == '"', a || c == '“', f || c == '”')
      ) (r, a, f)
    ) (false, false, false)
  temReta || (temAbre && temFecha)

private def clausulaTemMarcadorInativoCred : List CredTok → Bool
  | [] => false
  | .sym '(' :: .kw k :: rest =>
    match k, rest with
    | .revogado, _ | .revogada, _ | .vetado, _ | .vetada, _
    | .suprimido, _ | .suprimida, _ => true
    | .redacao, .kw .anterior :: _ => true
    | .texto, .kw .anterior :: _ => true
    | .vigencia, .kw .encerrada :: _ => true
    | _, _ => clausulaTemMarcadorInativoCred (.kw k :: rest)
  | _ :: rest => clausulaTemMarcadorInativoCred rest

private def temMarcadorInativoOuAspas (linhas : List (List Char)) (ts : List CredTok) : Bool :=
  clausulaTemMarcadorInativoCred ts ||
  existeEmCredToks (fun
    | .kw .redacao :: .kw .dada :: _
    | .kw .nova :: .kw .redacao :: _
    | .kw .passa :: .kw .a :: .kw .vigorar :: _
    | .kw .passam :: .kw .a :: .kw .vigorar :: _ => true
    | _ => false) ts ||
  temAspasDeCitacao linhas

private def temProibicaoOuCondicaoCred (ts : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .kw .vedado :: _ | .kw .vedada :: _ | .kw .vedados :: _ | .kw .vedadas :: _
    | .kw .proibido :: _ | .kw .proibida :: _ | .kw .proibidos :: _ | .kw .proibidas :: _
    | .kw .nao :: .kw .podera :: _ | .kw .nao :: .kw .poderao :: _
    | .kw .nao :: .kw .fica :: _ | .kw .nao :: .kw .ficam :: _
    | .kw .nao :: .kw .autorizado :: _ | .kw .nao :: .kw .autorizada :: _
    | .kw .nao :: .kw .indicara :: _
    | .kw .nao :: .kw .servira :: _ | .kw .nao :: .kw .servirao :: _
    | .kw .nao :: .kw .correra :: _ | .kw .nao :: .kw .correrao :: _
    | .kw .nao :: .kw .abrir :: _
    | .kw .somente :: .kw .podera :: _ | .kw .so :: .kw .podera :: _
    | .kw .depende :: .kw .de :: .kw .previa :: _
    | .kw .sem :: .kw .previa :: .kw .autorizacao :: _ => true
    | _ => false) ts

private def temNegacaoAntesDeCredito : List CredTok → Bool
  | [] => false
  | .kw .nao :: _ => true
  | .kw .credito :: _ | .kw .creditos :: _ | .kw .oredito :: _ | .kw .eredito :: _ => false
  | _ :: tl => temNegacaoAntesDeCredito tl

private def temNegacaoNaFonte (ts : List CredTok) : Bool :=
  temProibicaoOuCondicaoCred ts || ts.any fun | .kw .nao => true | _ => false

private def temExtraordinarioCred (ts : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .kw .extraordinario :: _ | .kw .extraordinaria :: _
    | .kw .extraordinarios :: _ | .kw .extraordinarias :: _
    | .kw .calamidade :: .kw .publica :: _
    | .kw .guerra :: _
    | .kw .comocao :: .kw .interna :: _ => true
    | _ => false) ts

private def temLimiteLoaNaAutorizacao (ts : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .kw .lei :: .kw .orcamentaria :: _
    | .kw .da :: .kw .loa :: _
    | .kw .despesa :: .kw .fixada :: _
    | .kw .orcamento :: .kw .vigente :: _
    | .kw .por :: .kw .cento :: _
    | .sym '%' :: _ => true
    | _ => false) ts

private def ehKwCredito : CredKw → Bool
  | .credito | .creditos => true
  | _ => false

private def ehKwCreditoOcr : CredKw → Bool
  | .credito | .creditos | .oredito | .eredito => true
  | _ => false

private def ehKwAdicional : CredKw → Bool
  | .adicional | .adicionais => true
  | _ => false

private def ehKwEspecial : CredKw → Bool
  | .especial | .especiais => true
  | _ => false

private def ehKwSuplementar : CredKw → Bool
  | .suplementar | .suplementares => true
  | _ => false

private def casarTipoCreditoEmTokens : List CredTok → Option (TipoCreditoAdicional × List CredTok)
  | .kw w1 :: .kw w2 :: .kw w3 :: rest =>
    if ehKwCreditoOcr w1 && ehKwAdicional w2 then
      if ehKwEspecial w3 then some (.especial, rest)
      else if ehKwSuplementar w3 then some (.suplementar, rest)
      else none
    else if ehKwCredito w1 then
      if ehKwEspecial w2 then some (.especial, .kw w3 :: rest)
      else if ehKwSuplementar w2 then some (.suplementar, .kw w3 :: rest)
      else none
    else none
  | .kw w1 :: .kw w2 :: rest =>
    if ehKwCredito w1 then
      if ehKwEspecial w2 then some (.especial, rest)
      else if ehKwSuplementar w2 then some (.suplementar, rest)
      else none
    else none
  | _ => none

/-- Procura um verbo operativo de abertura (`autorizado ... a abrir`, `fica aberto`)
    seguido em janela limitada pela expressão `crédito [adicional] (especial|suplementar)`.
    Retorna todas as ocorrências encontradas para exigir unicidade estrita. -/
private def encontrarAutorizacoesCredito (ts : List CredTok) : List TipoCreditoAdicional :=
  let rec procurarCreditoEmJanela : Nat → List CredTok → Option TipoCreditoAdicional
    | 0, _ => none
    | _, [] => none
    | fuel + 1, cur =>
      match casarTipoCreditoEmTokens cur with
      | some (tipo, _) => some tipo
      | none =>
        match cur with
        | _ :: tl => procurarCreditoEmJanela fuel tl
        | [] => none
  let rec procurarAAbrirEmJanela : Nat → List CredTok → Option (List CredTok)
    | 0, _ => none
    | _, [] => none
    | _ + 1, .kw .a :: .kw .abrir :: rest => some rest
    | fuel + 1, _ :: tl => procurarAAbrirEmJanela fuel tl
  let rec go (rest : List CredTok) (accRev : List TipoCreditoAdicional) : List TipoCreditoAdicional :=
    match rest with
    | [] => accRev.reverse
    | .kw .autorizado :: tl | .kw .autorizada :: tl =>
      match procurarAAbrirEmJanela 8 tl with
      | some afterAbrir =>
        match procurarCreditoEmJanela 18 afterAbrir with
        | some tipo => go tl (tipo :: accRev)
        | none => go tl accRev
      | none => go tl accRev
    | .kw .auto :: .kw .rizado :: tl =>
      match procurarAAbrirEmJanela 8 tl with
      | some afterAbrir =>
        match procurarCreditoEmJanela 18 afterAbrir with
        | some tipo => go tl (tipo :: accRev)
        | none => go tl accRev
      | none => go tl accRev
    | .kw .fica :: .kw .aberto :: tl | .kw .ficam :: .kw .abertos :: tl =>
      match procurarCreditoEmJanela 10 tl with
      | some tipo => go tl (tipo :: accRev)
      | none => go tl accRev
    | _ :: tl => go tl accRev
  go ts []

/-- Localiza a posição em `cs` logo após a primeira ocorrência de
    `crédito [adicional] (especial|suplementar)` para amarrar o teto monetário à frase operativa. -/
private def dividirNaFraseCredito (cs : List Char) : Option (List Char × List Char) :=
  let rec go (preRev : List Char) (rest : List Char) : Option (List Char × List Char) :=
    match rest with
    | [] => none
    | c :: tl =>
      let atBoundary := match preRev with | [] => true | p :: _ => !ehAlnumCred p
      let cl := charAsciiMinuscula c
      if atBoundary && (cl == 'c' || cl == 'o' || cl == 'e') then
        match casarTipoCreditoEmTokens (tokenizarCharsCred (rest.take 45)) with
        | some _ => some (preRev.reverse, rest)
        | none => go (c :: preRev) tl
      else
        go (c :: preRev) tl
  go [] cs

private def temReferenciaValorCruzado (ts : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .kw .valor :: .kw .mencionado :: _
    | .kw .valor :: .kw .acima :: _
    | .kw .valor :: .kw .referido :: _
    | .kw .valor :: .kw .do :: .kw .art :: _
    | .kw .valor :: .kw .do :: .kw .artigo :: _
    | .kw .mesmo :: .kw .valor :: _
    | .kw .igual :: .kw .valor :: _
    | .kw .conforme :: .kw .anexo :: _
    | .kw .conforme :: .kw .tabela :: _
    | .kw .valor :: .kw .constante :: _ => true
    | _ => false) ts

/-- Metadados decodificados da cláusula de autorização de crédito adicional no kernel. -/
structure AutorizacaoCreditoDecodificada where
  artNum : Nat
  tipo : TipoCreditoAdicional
  limite : LimiteCredito
deriving Repr, DecidableEq

/-- Soma linhas monetárias de uma tabela orçamentária (autorização ou cobertura).
    Exige: mesma moeda em todas as linhas, no máximo 1 valor por linha, rejeição de códigos
    malformados/agregadores com valor, e reconciliação exata de linha `TOTAL` opcional. -/
private def linhaTemDecimalSemMoeda (ts : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .num _ :: .sym ',' :: .num [d1, d2] :: _ => d1.isDigit && d2.isDigit
    | _ => false) ts

private def somarTabelaMonetaria
    (linhas : List (List Char))
    (moedaEsperada : BrLaw.Texto.Moeda)
    (dataOpt : Option Nat)
    (exigirCodigoFolhaQuandoHouverTabela : Bool) : Option Nat :=
  let rec go (rest : List (List Char)) (folhasRev : List Nat) (totalOpt : Option Nat)
      (temFolhaComCodigo temFolhaSemCodigo : Bool) : Option Nat :=
    match rest with
    | [] =>
      if folhasRev.isEmpty then none
      else if exigirCodigoFolhaQuandoHouverTabela && temFolhaComCodigo && temFolhaSemCodigo then none
      else
        let soma := folhasRev.foldl (· + ·) 0
        if soma == 0 then none
        else
          match totalOpt with
          | none => some soma
          | some tot => if tot == soma then some soma else none
    | l :: tl =>
      match escanearValoresMonetarios l dataOpt with
      | none => none
      | some [] =>
        let ts := tokenizarCharsCred l
        if statusDotacaoEmTokens ts == .folhaValida || linhaTemDecimalSemMoeda ts then
          none
        else
          go tl folhasRev totalOpt temFolhaComCodigo temFolhaSemCodigo
      | some [(m, v)] =>
        if m != moedaEsperada then none
        else
          let ts := tokenizarCharsCred l
          let ehTotal := ts.any fun | .kw .total => true | _ => false
          let ehSubtotal := ts.any fun | .kw .subtotal => true | _ => false
          if ehSubtotal then none
          else if ehTotal then
            match totalOpt with
            | some _ => none
            | none => go tl folhasRev (some v) temFolhaComCodigo temFolhaSemCodigo
          else
            -- Não aceita folhas depois da linha TOTAL.
            match totalOpt with
            | some _ => none
            | none =>
              match statusDotacaoEmTokens ts with
              | .invalidoOuAgregador => none
              | .folhaValida => go tl (v :: folhasRev) totalOpt true temFolhaSemCodigo
              | .semCodigo => go tl (v :: folhasRev) totalOpt temFolhaComCodigo true
      | some _ => none
  go linhas [] none false false

/-- Decodifica a cláusula completa de autorização de crédito adicional no kernel. -/
private def decodificarAutorizacaoCredito
    (linhas : List (List Char)) (dataOpt : Option Nat) : Option AutorizacaoCreditoDecodificada :=
  let naoVazias := linhas.filter linhaNaoVaziaCred
  match naoVazias with
  | [] => none
  | primeira :: resto =>
    match classificarCabecalhoLinha primeira with
    | .artigo artNum _ =>
      if resto.any (fun l => classificarCabecalhoLinha l != .outro) then none
      else
        let rec separarTabela (ls : List (List Char)) (caputRev : List (List Char)) :
            List (List Char) × List (List Char) :=
          match ls with
          | [] => (caputRev.reverse, [])
          | l :: tl =>
            if !caputRev.isEmpty && linhaComecaComTabelaDotacao l then
              (caputRev.reverse, l :: tl)
            else
              separarTabela tl (l :: caputRev)
        let (caputLinhas, tabelaLinhas) := separarTabela naoVazias []
        let caputToks := tokenizarLinhasCred caputLinhas
        if temMarcadorInativoOuAspas naoVazias caputToks ||
           temProibicaoOuCondicaoCred caputToks ||
           temNegacaoAntesDeCredito caputToks ||
           temExtraordinarioCred caputToks ||
           temLimiteLoaNaAutorizacao caputToks then
          none
        else
          let temEspecial := caputToks.any fun | .kw w => ehKwEspecial w | _ => false
          let temSuplementar := caputToks.any fun | .kw w => ehKwSuplementar w | _ => false
          if temEspecial && temSuplementar then none
          else
            match encontrarAutorizacoesCredito caputToks with
            | [tipo] =>
              let caputCs := juntarLinhasComEspaco (deshifenizarLinhasCred caputLinhas)
              match dividirNaFraseCredito caputCs with
              | none => none
              | some (antesCredito, aPartirCredito) =>
                match escanearValoresMonetarios antesCredito dataOpt,
                      escanearValoresMonetarios aPartirCredito dataOpt with
                | some [], some [(moeda, teto)] =>
                  let tabelaOk :=
                    if tabelaLinhas.isEmpty then true
                    else
                      match somarTabelaMonetaria tabelaLinhas moeda dataOpt true with
                      | some somaTab => somaTab == teto
                      | none => false
                  if tabelaOk then
                    some { artNum := artNum, tipo := tipo, limite := .monetario moeda teto }
                  else none
                | some [], some [] =>
                  if !tabelaLinhas.isEmpty then none
                  else
                    let lim := if temReferenciaValorCruzado caputToks then .referenciaCruzada else .desconhecido
                    some { artNum := artNum, tipo := tipo, limite := lim }
                | _, _ => none
            | _ => none
    | _ => none

/-- Extrai referências internas a artigos citados no corpo da cláusula de fonte
    (ignorando o cabeçalho da própria linha 0 e citações externas como `Art. 43 ... da Lei 4.320`). -/
private def referenciasArtigoInternas (tsSemCabecalho : List CredTok) : List Nat :=
  let rec tailEhLeiExterna : Nat → List CredTok → Bool
    | 0, _ => false
    | _, [] => false
    | _, .kw .da :: .kw .lei :: _ => true
    | _, .kw .lei :: .kw .federal :: _ => true
    | _, .num ['4', '.', '3', '2', '0'] :: _ => true
    | _, .kw .constituicao :: _ => true
    | fuel + 1, _ :: tl => tailEhLeiExterna fuel tl
  let rec go (rest : List CredTok) (accRev : List Nat) : List Nat :=
    match rest with
    | [] => accRev.reverse
    | .kw .artigo :: .num nCs :: tl
    | .kw .art :: .sym '.' :: .num nCs :: tl
    | .kw .art :: .num nCs :: tl =>
      if tailEhLeiExterna 10 tl then go tl accRev
      else
        match decodificarNatDigitosCharsCred nCs 1 4 with
        | some n => go tl (n :: accRev)
        | none => go tl accRev
    | _ :: tl => go tl accRev
  go tsSemCabecalho []

private def temReferenciaArtigoAnterior (tsSemCabecalho : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .kw .artigo :: .kw .anterior :: _
    | .kw .artigo :: .kw .anteriore :: _
    | .kw .art :: .sym '.' :: .kw .anterior :: _
    | .kw .art :: .sym '.' :: .kw .anteriore :: _
    | .kw .art :: .kw .anterior :: _ => true
    | _ => false) tsSemCabecalho

private def temCoberturaConjuntaPlural (ts : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .kw .dos :: .kw .creditos :: _
    | .kw .os :: .kw .arts :: _
    | .kw .nos :: .kw .arts :: _
    | .kw .dos :: .kw .arts :: _
    | .kw .os :: .kw .artigos :: _
    | .kw .nos :: .kw .artigos :: _
    | .kw .dos :: .kw .artigos :: _ => true
    | _ => false) ts

private def tipoCreditoFonteCompativel (tipoAuth : TipoCreditoAdicional) (ts : List CredTok) : Bool :=
  let temEsp := ts.any fun | .kw w => ehKwEspecial w | _ => false
  let temSup := ts.any fun | .kw w => ehKwSuplementar w | _ => false
  if temEsp && temSup then false
  else
    match tipoAuth with
    | .especial => !temSup
    | .suplementar => !temEsp

private def pularProprioCabecalhoTokens (ts : List CredTok) : List CredTok :=
  match ts with
  | .kw .artigo :: .num _ :: rest
  | .kw .art :: .sym '.' :: .num _ :: rest
  | .kw .art :: .sym ',' :: .num _ :: rest
  | .kw .art :: .num _ :: rest
  | .kw .arte :: .num _ :: rest => pularOrdinalCred rest
  | .kw .paragrafo :: .kw .unico :: rest => rest
  | _ :: rest =>
    -- Caso haja prefixo OCR curto antes do cabeçalho na linha 0.
    match rest with
    | .kw .artigo :: .num _ :: r2
    | .kw .art :: .sym '.' :: .num _ :: r2
    | .kw .art :: .num _ :: r2
    | .kw .arte :: .num _ :: r2 => pularOrdinalCred r2
    | .kw .paragrafo :: .kw .unico :: r2 => r2
    | _ =>
      let rec achar : Nat → List CredTok → List CredTok
        | 0, l => l
        | _, [] => []
        | _ + 1, .kw .paragrafo :: .kw .unico :: r => r
        | _ + 1, .kw .artigo :: .num _ :: r => pularOrdinalCred r
        | _ + 1, .kw .art :: .sym '.' :: .num _ :: r => pularOrdinalCred r
        | _ + 1, .kw .arte :: .num _ :: r => pularOrdinalCred r
        | fuel + 1, _ :: tl => achar fuel tl
      achar 6 ts
  | [] => []

private def validarVinculoAdjacenteFonte
    (auth : AutorizacaoCreditoDecodificada)
    (cabFonte : CabecalhoLinhaCred)
    (bodyToksSemCab : List CredTok) : Bool :=
  if temCoberturaConjuntaPlural bodyToksSemCab ||
     !tipoCreditoFonteCompativel auth.tipo bodyToksSemCab then
    false
  else
    let refs := referenciasArtigoInternas bodyToksSemCab
    match cabFonte with
    | .paragrafoUnico _ =>
      -- Parágrafo único do mesmo artigo: não pode citar artigo interno conflitante.
      refs.all (· == auth.artNum)
    | .artigo _ _ =>
      if temReferenciaArtigoAnterior bodyToksSemCab then
        refs.all (· == auth.artNum)
      else
        !refs.isEmpty && refs.all (· == auth.artNum)
    | .outro => false

private def temFraseDelegacaoDecreto (ts : List CredTok) : Bool :=
  let ehVerboDeleg : CredKw → Bool
    | .indicara | .definira | .especificara | .estabelecera
    | .fixara | .determinara | .apontara => true
    | _ => false
  let ehPrepDecreto : CredKw → Bool
    | .de | .por | .mediante | .em | .via => true
    | _ => false
  let ehObjetoFonte : CredKw → Bool
    | .reducao | .anulacao | .dotacao | .dotacoes
    | .recursos | .fontes | .cobertura => true
    | _ => false
  let rec temDecretoEm : Nat → List CredTok → Option (List CredTok)
    | 0, _ => none
    | _, [] => none
    | fuel + 1, .kw p :: .kw .decreto :: rest =>
      if ehPrepDecreto p then some rest else temDecretoEm fuel (.kw .decreto :: rest)
    | fuel + 1, _ :: tl => temDecretoEm fuel tl
  let rec temObjetoEm : Nat → List CredTok → Bool
    | 0, _ => false
    | _, [] => false
    | fuel + 1, .kw w :: tl => if ehObjetoFonte w then true else temObjetoEm fuel tl
    | fuel + 1, _ :: tl => temObjetoEm fuel tl
  let rec go (negadoRecente : Nat) : List CredTok → Bool
    | [] => false
    | .kw .nao :: tl | .kw .vedado :: tl | .kw .proibido :: tl =>
      go 4 tl
    | .kw w :: tl =>
      if negadoRecente == 0 && ehVerboDeleg w then
        match temDecretoEm 8 tl with
        | some aposDecreto => if temObjetoEm 8 aposDecreto then true else go 0 tl
        | none => go 0 tl
      else
        go (negadoRecente - 1) tl
    | _ :: tl => go (negadoRecente - 1) tl
  go 0 ts

private def temFraseDotacaoGenerica (ts : List CredTok) : Bool :=
  let temGatilho := existeEmCredToks (fun
    | .kw .recursos :: .kw .para :: _
    | .kw .servira :: .kw .de :: .kw .recurso :: _
    | .kw .servirao :: .kw .de :: .kw .recurso :: _
    | .kw .servirao :: .kw .de :: .kw .recursos :: _
    | .kw .cobertura :: .kw .do :: _
    | .kw .coberto :: .kw .com :: _
    | .kw .correra :: .kw .por :: .kw .conta :: _
    | .kw .correrao :: .kw .por :: .kw .conta :: _
    | .kw .atendido :: .kw .com :: _
    | .kw .atendidos :: .kw .com :: _
    | .kw .advindos :: .kw .de :: _
    | .kw .advindo :: .kw .de :: _
    | .kw .oriundos :: .kw .de :: _
    | .kw .provenientes :: .kw .de :: _ => true
    | _ => false) ts
  let temDotacaoGen := existeEmCredToks (fun
    | .kw .dotacao :: .kw .orcamentaria :: _
    | .kw .dotacoes :: .kw .orcamentarias :: _
    | .kw .dotacao :: .kw .propria :: _
    | .kw .dotacoes :: .kw .proprias :: _
    | .kw .dotacoes :: .kw .da :: _
    | .kw .dotacoes :: .kw .do :: _
    | .kw .dotacoes :: .kw .de :: _
    | .kw .dotacao :: .kw .da :: _
    | .kw .dotacao :: .kw .do :: _
    | .kw .dotacao :: .kw .de :: _
    | .kw .dotacoes :: .kw .vigentes :: _
    | .kw .dotacoes :: .kw .consignadas :: _
    | .kw .verbas :: .kw .proprias :: _
    | .kw .recursos :: .kw .proprios :: _ => true
    | _ => false) ts
  temGatilho && temDotacaoGen

private def temModalidadeArt43 (ts : List CredTok) : Bool × Bool × Bool × Bool :=
  let temAnulacao :=
    ts.any (fun | .kw .anulacao | .kw .reducao => true | _ => false) &&
    ts.any (fun | .kw .dotacao | .kw .dotacoes | .kw .verba | .kw .verbas => true | _ => false)
  let temSuperavit := existeEmCredToks (fun
    | .kw .superavit :: .kw .financeiro :: _ => true
    | _ => false) ts
  let temExcesso := existeEmCredToks (fun
    | .kw .excesso :: .kw .de :: .kw .arrecadacao :: _ => true
    | _ => false) ts
  let temOperacao := existeEmCredToks (fun
    | .kw .operacao :: .kw .de :: .kw .credito :: _
    | .kw .operacoes :: .kw .de :: .kw .credito :: _ => true
    | _ => false) ts
  (temAnulacao, temSuperavit, temExcesso, temOperacao)

private def temFonteExtraNaoQuantificada (ts : List CredTok) : Bool :=
  existeEmCredToks (fun
    | .kw .por :: .kw .decreto :: _
    | .kw .mediante :: .kw .decreto :: _
    | .kw .de :: .kw .decreto :: _
    | .kw .outras :: .kw .fontes :: _
    | .kw .outros :: .kw .recursos :: _
    | .kw .complementado :: _
    | .kw .remanescente :: _
    | .kw .alem :: .kw .de :: _
    | .kw .alem :: .kw .dos :: _
    | .kw .alem :: .kw .das :: _
    | .kw .bem :: .kw .como :: _
    | .kw .a :: .kw .ser :: .kw .definido :: _
    | .kw .a :: .kw .serem :: .kw .definidos :: _
    | .kw .recursos :: .kw .proprios :: _
    | .kw .subtotal :: _ => true
    | _ => false) ts

private def temMencaoArt43OuDecretoEstrito (ts : List CredTok) : Bool :=
  let (a, s, e, o) := temModalidadeArt43 ts
  a || s || e || o ||
  ts.any (fun | .kw .decreto | .kw .anulacao | .kw .reducao => true | _ => false) ||
  existeEmCredToks (fun
    | .kw .art :: .sym '.' :: .num ['4', '3'] :: _
    | .kw .artigo :: .num ['4', '3'] :: _
    | .num ['4', '.', '3', '2', '0'] :: _ => true
    | _ => false) ts

private def obsInvariantePositivaOk : ObservacaoCreditoPositiva → Bool
  | .coberturaInsuficiente _ teto cob => decide (0 < cob) && decide (cob < teto)
  | .delegacaoDecretoComTeto _ teto => decide (0 < teto)
  | .dotacaoGenericaObservada (some (_, teto)) => decide (0 < teto)
  | .dotacaoGenericaObservada none => true

/-- Valida metadados de catálogo, ementa (não-LOA), vínculos entre evidências e contiguidade
    dos intervalos, retornando a data de sanção decodificada do catálogo. -/
def checkCreditoPrecondicoesEData
    (cat : EvidenciaCatalogo) (evEmenta : FonteTrecho)
    (evAutorizacao evFonte : FonteTrecho)
    (obs : ObservacaoCreditoPositiva) : Option (Option Nat) :=
  if !obsInvariantePositivaOk obs ||
     evEmenta.papel != "cat_norma_ementa" ||
     evEmenta.tipoFonte != .catalogoSapl ||
     evEmenta.ponteiroJson != "/ementa" ||
     !mesmoCatalogo cat.evSourceId evEmenta ||
     evAutorizacao.papel != "credito_autorizacao" ||
     evAutorizacao.tipoFonte != .textoExtraido ||
     evAutorizacao.ponteiroJson != "" ||
     evAutorizacao.sha256.isEmpty ||
     evFonte.papel != "credito_fonte" ||
     evFonte.tipoFonte != .textoExtraido ||
     evFonte.ponteiroJson != "" ||
     evFonte.sha256.isEmpty ||
     !mesmoTexto evAutorizacao evFonte ||
     !mesmaFonteTextoCatalogo evAutorizacao cat.evSourceId ||
     !mesmaFonteTextoCatalogo evFonte cat.evSourceId ||
     !(evAutorizacao.inicio < evAutorizacao.fim &&
       evAutorizacao.fim == evFonte.inicio &&
       evFonte.inicio < evFonte.fim) then
    none
  else
    match decodificarRegistroCatalogo cat,
          decodificarCampoCatalogo evEmenta "ementa" with
    | some reg, some (.str ementaStr) =>
      if reg.chave.tipo == .lom || textoEhLoaOuOrcamento ementaStr then
        none
      else
        some reg.dataSancao
    | _, _ => none

/-- Decodifica e valida no kernel apenas o trecho `credito_autorizacao` (comprimento e conteúdo). -/
def decodificarAutorizacaoEvidencia
    (evAutorizacao : FonteTrecho) (dataOpt : Option Nat) : Option AutorizacaoCreditoDecodificada :=
  match evAutorizacao.partesTexto with
  | none => none
  | some authPartes =>
    let (authLen, authLinhas) := partesParaLinhasEComp authPartes
    if authLen != evAutorizacao.fim - evAutorizacao.inicio then none
    else decodificarAutorizacaoCredito authLinhas dataOpt

/-- Valida no kernel apenas o trecho `credito_fonte` frente à autorização decodificada e à observação. -/
def checkFonteCreditoEvidencia
    (evFonte : FonteTrecho) (auth : AutorizacaoCreditoDecodificada)
    (dataOpt : Option Nat) (obs : ObservacaoCreditoPositiva) : Bool :=
  match evFonte.partesTexto with
  | none => false
  | some fontePartes =>
    let (fonteLen, fonteLinhas) := partesParaLinhasEComp fontePartes
    if fonteLen != evFonte.fim - evFonte.inicio then false
    else
      let fonteNaoVazias := fonteLinhas.filter linhaNaoVaziaCred
      match fonteNaoVazias with
      | [] => false
      | primeiraFonte :: restoFonte =>
        let cabFonte := classificarCabecalhoLinha primeiraFonte
        match obs with
        | .coberturaInsuficiente moeda teto cob =>
          if !(0 < cob && cob < teto && auth.limite == .monetario moeda teto) then
            false
          else
            -- Exige fronteira de fechamento (próximo artigo) na última linha não vazia.
            match restoFonte.reverse with
            | [] => false
            | ultimaLinha :: corpoMeioRev =>
              match classificarCabecalhoLinha ultimaLinha with
              | .artigo _ _ =>
                let corpoLinhas := primeiraFonte :: corpoMeioRev.reverse
                if corpoMeioRev.any (fun l => classificarCabecalhoLinha l != .outro) then
                  false
                else
                  let corpoToks := tokenizarLinhasCred corpoLinhas
                  let semCab := pularProprioCabecalhoTokens corpoToks
                  if temMarcadorInativoOuAspas corpoLinhas corpoToks ||
                     temNegacaoNaFonte semCab ||
                     !validarVinculoAdjacenteFonte auth cabFonte semCab ||
                     temFonteExtraNaoQuantificada semCab then
                    false
                  else
                    let (a, s, e, o) := temModalidadeArt43 semCab
                    let numMod := (if a then 1 else 0) + (if s then 1 else 0) +
                                  (if e then 1 else 0) + (if o then 1 else 0)
                    if numMod != 1 then false
                    else
                      match somarTabelaMonetaria corpoLinhas moeda dataOpt true with
                      | some somaCob => somaCob == cob
                      | none => false
              | _ => false
        | .delegacaoDecretoComTeto moeda teto =>
          if !(0 < teto && auth.limite == .monetario moeda teto) then
            false
          else if restoFonte.any (fun l => classificarCabecalhoLinha l != .outro) then
            false
          else
            let corpoToks := tokenizarLinhasCred fonteNaoVazias
            let semCab := pularProprioCabecalhoTokens corpoToks
            let (_, s, e, o) := temModalidadeArt43 semCab
            let temCodigoFolha := statusDotacaoEmTokens corpoToks != .semCodigo
            let corpoCs := juntarLinhasComEspaco fonteNaoVazias
            if temMarcadorInativoOuAspas fonteNaoVazias corpoToks ||
               temNegacaoNaFonte semCab ||
               !validarVinculoAdjacenteFonte auth cabFonte semCab ||
               !temFraseDelegacaoDecreto semCab ||
               s || e || o || temCodigoFolha then
              false
            else
              match escanearValoresMonetarios corpoCs dataOpt with
              | some [] => true
              | _ => false
        | .dotacaoGenericaObservada tetoOpt =>
          let limOk := match tetoOpt with
            | some (moeda, teto) => 0 < teto && auth.limite == .monetario moeda teto
            | none => auth.limite == .desconhecido
          if !limOk then false
          else if restoFonte.any (fun l => classificarCabecalhoLinha l != .outro) then
            false
          else
            let corpoToks := tokenizarLinhasCred fonteNaoVazias
            let semCab := pularProprioCabecalhoTokens corpoToks
            let temCodigoFolha := statusDotacaoEmTokens corpoToks != .semCodigo
            let corpoCs := juntarLinhasComEspaco fonteNaoVazias
            if temMarcadorInativoOuAspas fonteNaoVazias corpoToks ||
               temNegacaoNaFonte semCab ||
               !validarVinculoAdjacenteFonte auth cabFonte semCab ||
               !temFraseDotacaoGenerica semCab ||
               temMencaoArt43OuDecretoEstrito semCab ||
               temCodigoFolha then
              false
            else
              match escanearValoresMonetarios corpoCs dataOpt with
              | some [] => true
              | _ => false

/-- Verifica no kernel a observação positiva de crédito adicional a partir de catálogo,
    ementa e par contíguo `(credito_autorizacao, credito_fonte)` no mesmo snapshot textual. -/
def checkCreditoAdicionalPositivo
    (cat : EvidenciaCatalogo) (evEmenta : FonteTrecho)
    (evAutorizacao evFonte : FonteTrecho)
    (obs : ObservacaoCreditoPositiva) : Bool :=
  match checkCreditoPrecondicoesEData cat evEmenta evAutorizacao evFonte obs with
  | none => false
  | some dataOpt =>
    match decodificarAutorizacaoEvidencia evAutorizacao dataOpt with
    | none => false
    | some auth => checkFonteCreditoEvidencia evFonte auth dataOpt obs

/-- Evidência verificada pelo kernel para observações positivas de
    `credito_adicional_sem_fonte_ou_ilimitado` (Wave 3 / Issue 6). -/
def CreditoAdicionalPositivoExtraidoConfere
    (cat : EvidenciaCatalogo) (evEmenta : FonteTrecho)
    (evAutorizacao evFonte : FonteTrecho)
    (obs : ObservacaoCreditoPositiva) : Prop :=
  checkCreditoAdicionalPositivo cat evEmenta evAutorizacao evFonte obs = true

instance (cat : EvidenciaCatalogo) (evEmenta : FonteTrecho)
    (evAutorizacao evFonte : FonteTrecho)
    (obs : ObservacaoCreditoPositiva) :
    Decidable (CreditoAdicionalPositivoExtraidoConfere cat evEmenta evAutorizacao evFonte obs) :=
  inferInstanceAs
    (Decidable (checkCreditoAdicionalPositivo cat evEmenta evAutorizacao evFonte obs = true))

/-- Composição em três etapas verificadas separadamente no kernel para trechos longos
    (`trechoPartes`), evitando pico de memória ao reduzir autorização e fonte juntos. -/
theorem creditoAdicionalPositivo_of_steps
    {cat : EvidenciaCatalogo} {evEmenta evAutorizacao evFonte : FonteTrecho}
    {obs : ObservacaoCreditoPositiva} {dataOpt : Option Nat}
    {auth : AutorizacaoCreditoDecodificada}
    (hcat : checkCreditoPrecondicoesEData cat evEmenta evAutorizacao evFonte obs = some dataOpt)
    (hauth : decodificarAutorizacaoEvidencia evAutorizacao dataOpt = some auth)
    (hfonte : checkFonteCreditoEvidencia evFonte auth dataOpt obs = true) :
    CreditoAdicionalPositivoExtraidoConfere cat evEmenta evAutorizacao evFonte obs := by
  unfold CreditoAdicionalPositivoExtraidoConfere checkCreditoAdicionalPositivo
  simp [hcat, hauth, hfonte]

/-- Toda observação positiva verificada no kernel implica `BrLaw.Regras.creditoIlegal`
    sobre sua projeção no modelo de regra, para qualquer teto no ramo de dotação genérica
    (sem depender de projetar teto não decodificado como teto ausente). -/
theorem creditoAdicionalPositivo_implies_creditoIlegal
    {cat : EvidenciaCatalogo} {evEmenta evAutorizacao evFonte : FonteTrecho}
    {obs : ObservacaoCreditoPositiva}
    (tetoGenerico : Option Nat)
    (h : CreditoAdicionalPositivoExtraidoConfere cat evEmenta evAutorizacao evFonte obs) :
    BrLaw.Regras.creditoIlegal (obs.paraRegraComTeto tetoGenerico) := by
  cases obs with
  | delegacaoDecretoComTeto moeda teto =>
    exact ⟨rfl, rfl, Or.inr trivial⟩
  | dotacaoGenericaObservada tetoOpt =>
    cases tetoGenerico with
    | none => exact ⟨rfl, rfl, Or.inl rfl⟩
    | some _ => exact ⟨rfl, rfl, Or.inr trivial⟩
  | coberturaInsuficiente moeda teto cob =>
    have hinv : obsInvariantePositivaOk (.coberturaInsuficiente moeda teto cob) = true := by
      cases hok : obsInvariantePositivaOk (.coberturaInsuficiente moeda teto cob)
      · unfold CreditoAdicionalPositivoExtraidoConfere checkCreditoAdicionalPositivo
          checkCreditoPrecondicoesEData at h
        simp [hok] at h
      · rfl
    have hlt : cob < teto := by
      simp only [obsInvariantePositivaOk, Bool.and_eq_true, decide_eq_true_eq] at hinv
      exact hinv.2
    exact ⟨rfl, rfl, Or.inr hlt⟩

/-! ### Exemplos positivos e contraexemplos adversariais (`credito_adicional_sem_fonte_ou_ilimitado`) -/

private def exCredCat (sid : Nat) (tipo num : String) (ano : Nat) (dataIso : String) : EvidenciaCatalogo :=
  let urn := "urn:lex:br:lo:" ++ num
  let snap := "catalog.json?source_id=" ++ toString sid
  { evSourceId := { papel := "cat_norma_source_id", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := "h", trechoExato := "\"source_id\":" ++ toString sid, inicio := 0, fim := 1, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/source_id" },
    evUrn := { papel := "cat_norma_urn", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := "h", trechoExato := "\"urn\":\"" ++ urn ++ "\"", inicio := 0, fim := 1, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/urn" },
    evTipoSigla := { papel := "cat_norma_tipo_sigla", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := "h", trechoExato := "\"tipo_sigla\":\"" ++ tipo ++ "\"", inicio := 0, fim := 1, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/tipo_sigla" },
    evNumero := { papel := "cat_norma_numero", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := "h", trechoExato := "\"numero\":\"" ++ num ++ "\"", inicio := 0, fim := 1, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/numero" },
    evAno := { papel := "cat_norma_ano", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := "h", trechoExato := "\"ano\":" ++ toString ano, inicio := 0, fim := 1, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/ano" },
    evData := { papel := "cat_norma_data", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := "h", trechoExato := "\"data\":\"" ++ dataIso ++ "\"", inicio := 0, fim := 1, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" },
    evDataPublicacao := none, evMateriaId := none }

private def exCredEmenta (sid : Nat) (num ementa : String) : FonteTrecho :=
  let urn := "urn:lex:br:lo:" ++ num
  let snap := "catalog.json?source_id=" ++ toString sid
  { papel := "cat_norma_ementa", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := "h",
    trechoExato := "\"ementa\":\"" ++ ementa ++ "\"", inicio := 0, fim := 1, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/ementa" }

private def exCredTexto (papel : String) (sid : Nat) (num : String) (ini : Nat) (s : String) : FonteTrecho :=
  let len := (BrLaw.Texto.stringToChars s).length
  { papel := papel, tipoFonte := .textoExtraido, urn := "urn:lex:br:lo:" ++ num, sourceId := sid,
    snapshot := "txt/" ++ toString sid ++ ".txt", sha256 := "t",
    trechoExato := s, inicio := ini, fim := ini + len, linhaInicio := 1, linhaFim := 1 }

private def exCredTextoPartes (papel : String) (sid : Nat) (num : String) (ini : Nat) (ps : List String) : FonteTrecho :=
  let len := ps.foldl (fun acc p => acc + (BrLaw.Texto.stringToChars p).length) 0
  { papel := papel, tipoFonte := .textoExtraido, urn := "urn:lex:br:lo:" ++ num, sourceId := sid,
    snapshot := "txt/" ++ toString sid ++ ".txt", sha256 := "t",
    trechoExato := "", trechoPartes := ps, inicio := ini, fim := ini + len, linhaInicio := 1, linhaFim := 1 }

private def ex3444AuthP1 : String :=
  "Artigo 2º - Fica o Pre-\nfeito autorizado a abrir um Crédito Adicional Especial de R$ 10."

private def ex3444AuthP2 : String :=
  "209,42:\n4.4.60.41.0000 - Contrib. R$ 2.312,27\n4.4.60.41.0000 - Contrib. R$ 7.897,15\n"

private def ex3444AuthStr : String := ex3444AuthP1 ++ ex3444AuthP2

private def ex3444FonteP1 : String :=
  "Artigo 3º - Cobertura do Crédito Adicional Especial do Artigo anterior por redução parcial das dotações:\n4,4.90.00.0000 - Aplic.\n4.4.90.51.0000 - Obras R$ 2."

private def ex3444FonteP2 : String :=
  "132,27\n4.4.90.52.0000 - Equip. R$ 7.897,15\nArtigo 4º - Vigência.\n"

private def ex3444FonteStr : String := ex3444FonteP1 ++ ex3444FonteP2

-- Positivo 1: cobertura insuficiente (padrão LO 3444/2002) com split no meio de valor monetário
example : CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 3444 "LO" "3444" 2002 "2002-10-30")
    (exCredEmenta 3444 "3444" "Abre crédito adicional especial.")
    (exCredTextoPartes "credito_autorizacao" 3444 "3444" 0 [ex3444AuthP1, ex3444AuthP2])
    (exCredTextoPartes "credito_fonte" 3444 "3444" (BrLaw.Texto.stringToChars ex3444AuthStr).length
      [ex3444FonteP1, ex3444FonteP2])
    (.coberturaInsuficiente .brl 1020942 1002942) := by decide +kernel

-- Positivo 2: delegação a Decreto com teto em Cr$ (padrão LO 997/1973, OCR `atra\nvós`)
private def ex997AuthStr : String :=
  "Art. 22 - O Chefe do Poder Executivo, fica autorizado a abrir um Crédito Adicional Especial até o limite de Cr$ 60.000,00 (sessenta mil cruzeiros).\n"

example : CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 997 "LO" "997" 1973 "1973-07-14")
    (exCredEmenta 997 "997" "Abre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 997 "997" 0 ex997AuthStr)
    (exCredTexto "credito_fonte" 997 "997" (BrLaw.Texto.stringToChars ex997AuthStr).length
      "Art. 3º - O Senhor Prefeito Municipal indicará atra\nvós de Decreto a redução de dotação orçamentária até o valor mencio-\nnado no artigo anterior.\n")
    (.delegacaoDecretoComTeto .cr 6000000) := by decide +kernel

-- Positivo 3: delegação a Decreto com OCR `Cf` corroborado por `( dez mil cruzeiros)` (padrão LO 1003/1973)
private def ex1003AuthStr : String :=
  "Arte 3º - Fica o Senhor Prefeito Municipal autorizado a abrir um crédito adicional especial de até Cf 10.000,00-\n( dez mil cruzeiros).\n"

example : CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 1003 "LO" "1003" 1973 "1973-08-15")
    (exCredEmenta 1003 "1003" "Autoriza convênio e abre crédito.")
    (exCredTexto "credito_autorizacao" 1003 "1003" 0 ex1003AuthStr)
    (exCredTexto "credito_fonte" 1003 "1003" (BrLaw.Texto.stringToChars ex1003AuthStr).length
      "Art. 42 - O Chefe do Poder Executivo indicará através de Decreto a redução de dotações orçamentárias até o valor a que se refere o artigo anteriore\n")
    (.delegacaoDecretoComTeto .cr 1000000) := by decide +kernel

-- Positivo 4: delegação a Decreto com OCR `(r$` + `auto\n\nrizado` + `Orédito` (padrão LO 1001/1973)
private def ex1001AuthStr : String :=
  "É Arte 1º - Fica o Poder Executivo Municipal auto\n\nrizado a abrir um Orédito Adicional Especial de até (r$ 1.665,61 ( um mil, seiscentos e sessenta e cinco cruzeiros e sessenta e um centavos).\n"

example : CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 1001 "LO" "1001" 1973 "1973-08-15")
    (exCredEmenta 1001 "1001" "Dispõe sobre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 1001 "1001" 0 ex1001AuthStr)
    (exCredTexto "credito_fonte" 1001 "1001" (BrLaw.Texto.stringToChars ex1001AuthStr).length
      "Arte 2º - O Prefeito Municipal indicará através de Decreto a redução de dotações orçamentárias até o valor mencionado no artigo anterior desta Leio\n")
    (.delegacaoDecretoComTeto .cr 166561) := by decide +kernel

-- Positivo 5: dotação genérica em Parágrafo único sem teto decodificado (padrão LO 2620/1992)
private def ex2620AuthStr : String :=
  "RE RR Art. 3º - Fica autorizado o Executivo Municipal a abrir o crédito adicional especial para atender as despesas decorrentes da presente Lei.\n"

example : CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 2620 "LO" "2620" 1992 "1992-05-22")
    (exCredEmenta 2620 "2620" "Autoriza contribuição financeira e abertura de crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 2620 "2620" 0 ex2620AuthStr)
    (exCredTexto "credito_fonte" 2620 "2620" (BrLaw.Texto.stringToChars ex2620AuthStr).length
      "e E Ar . Parágrafo único - Os recursos para a cobertura do erédito adicional especial serão advindos de dotações da secretaria municipal de Indústria e Comércio.\n")
    (.dotacaoGenericaObservada none) := by decide +kernel

-- Contraexemplo 1: cobertura truncada (sem artigo seguinte de fechamento) é rejeitada
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 3444 "LO" "3444" 2002 "2002-10-30")
    (exCredEmenta 3444 "3444" "Abre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 3444 "3444" 0 ex3444AuthStr)
    (exCredTexto "credito_fonte" 3444 "3444" (BrLaw.Texto.stringToChars ex3444AuthStr).length
      "Artigo 3º - Cobertura do Crédito Adicional Especial do Artigo anterior por redução parcial:\n4.4.90.51.0000 - Obras R$ 2.132,27\n")
    (.coberturaInsuficiente .brl 1020942 213227) := by decide +kernel

-- Contraexemplo 2: divergência entre teto e tabela da própria autorização é rejeitada
private def ex3444BadAuthStr : String :=
  "Artigo 2º - Fica o Prefeito autorizado a abrir um Crédito Adicional Especial de R$ 10.209,42:\n4.4.60.41.0000 - Contrib. R$ 2.312,28\n4.4.60.41.0000 - Contrib. R$ 7.897,15\n"

example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 3444 "LO" "3444" 2002 "2002-10-30")
    (exCredEmenta 3444 "3444" "Abre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 3444 "3444" 0 ex3444BadAuthStr)
    (exCredTexto "credito_fonte" 3444 "3444" (BrLaw.Texto.stringToChars ex3444BadAuthStr).length ex3444FonteStr)
    (.coberturaInsuficiente .brl 1020942 1002942) := by decide +kernel

-- Contraexemplo 3: modalidade mista (redução + excesso de arrecadação) é rejeitada
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 3444 "LO" "3444" 2002 "2002-10-30")
    (exCredEmenta 3444 "3444" "Abre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 3444 "3444" 0 ex3444AuthStr)
    (exCredTexto "credito_fonte" 3444 "3444" (BrLaw.Texto.stringToChars ex3444AuthStr).length
      "Artigo 3º - Cobertura do Crédito Adicional Especial do Artigo anterior por redução parcial das dotações e excesso de arrecadação:\n4.4.90.51.0000 - Obras R$ 2.132,27\n4.4.90.52.0000 - Equip. R$ 7.897,15\nArtigo 4º - Vigência.\n")
    (.coberturaInsuficiente .brl 1020942 1002942) := by decide +kernel

-- Contraexemplo 4: ementa de LOA é rejeitada
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 3444 "LO" "3444" 2002 "2002-10-30")
    (exCredEmenta 3444 "3444" "Estima a receita e fixa a despesa do Município para o exercício de 2003.")
    (exCredTexto "credito_autorizacao" 3444 "3444" 0 ex3444AuthStr)
    (exCredTexto "credito_fonte" 3444 "3444" (BrLaw.Texto.stringToChars ex3444AuthStr).length ex3444FonteStr)
    (.coberturaInsuficiente .brl 1020942 1002942) := by decide +kernel

-- Contraexemplo 5: tipo de crédito conflitante (especial vs suplementar) é rejeitado
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 2620 "LO" "2620" 1992 "1992-05-22")
    (exCredEmenta 2620 "2620" "Abre crédito adicional.")
    (exCredTexto "credito_autorizacao" 2620 "2620" 0 ex2620AuthStr)
    (exCredTexto "credito_fonte" 2620 "2620" (BrLaw.Texto.stringToChars ex2620AuthStr).length
      "Parágrafo único - Os recursos para a cobertura do crédito adicional suplementar serão advindos de dotações da secretaria municipal.\n")
    (.dotacaoGenericaObservada none) := by decide +kernel

-- Contraexemplo 6: OCR `Cf` sem parêntese corroborador de cruzeiros é rejeitado
private def ex1003NoCorrobStr : String :=
  "Arte 3º - Fica o Senhor Prefeito Municipal autorizado a abrir um crédito adicional especial de até Cf 10.000,00.\n"

example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 1003 "LO" "1003" 1973 "1973-08-15")
    (exCredEmenta 1003 "1003" "Abre crédito adicional.")
    (exCredTexto "credito_autorizacao" 1003 "1003" 0 ex1003NoCorrobStr)
    (exCredTexto "credito_fonte" 1003 "1003" (BrLaw.Texto.stringToChars ex1003NoCorrobStr).length
      "Art. 42 - O Chefe do Poder Executivo indicará através de Decreto a redução de dotações orçamentárias até o valor mencionado no artigo anterior.\n")
    (.delegacaoDecretoComTeto .cr 1000000) := by decide +kernel

-- Contraexemplo 7: lacuna entre autorização e fonte (`evAuth.fim < evFonte.inicio`) é rejeitada
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 997 "LO" "997" 1973 "1973-07-14")
    (exCredEmenta 997 "997" "Abre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 997 "997" 0 ex997AuthStr)
    (exCredTexto "credito_fonte" 997 "997" ((BrLaw.Texto.stringToChars ex997AuthStr).length + 5)
      "Art. 3º - O Senhor Prefeito Municipal indicará através de Decreto a redução de dotação orçamentária até o valor mencionado no artigo anterior.\n")
    (.delegacaoDecretoComTeto .cr 6000000) := by decide +kernel

-- Contraexemplo 8: `Cr$` fora da era do Cruzeiro (ano 2002) é rejeitado
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 997 "LO" "997" 2002 "2002-07-14")
    (exCredEmenta 997 "997" "Abre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 997 "997" 0 ex997AuthStr)
    (exCredTexto "credito_fonte" 997 "997" (BrLaw.Texto.stringToChars ex997AuthStr).length
      "Art. 3º - O Senhor Prefeito Municipal indicará através de Decreto a redução de dotação orçamentária até o valor mencionado no artigo anterior.\n")
    (.delegacaoDecretoComTeto .cr 6000000) := by decide +kernel

-- Contraexemplo 9: autorização negada (`não fica autorizado a abrir`) é rejeitada
private def exNegAuthStr : String :=
  "Art. 2º - O Chefe do Poder Executivo não fica autorizado a abrir Crédito Adicional Especial até Cr$ 60.000,00.\n"

example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 997 "LO" "997" 1973 "1973-07-14")
    (exCredEmenta 997 "997" "Dispõe sobre créditos.")
    (exCredTexto "credito_autorizacao" 997 "997" 0 exNegAuthStr)
    (exCredTexto "credito_fonte" 997 "997" (BrLaw.Texto.stringToChars exNegAuthStr).length
      "Art. 3º - O Prefeito indicará através de Decreto a redução de dotação orçamentária até o valor mencionado no artigo anterior.\n")
    (.delegacaoDecretoComTeto .cr 6000000) := by decide +kernel

-- Contraexemplo 10: fonte genérica negada (`não serão advindos`) é rejeitada
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 2620 "LO" "2620" 1992 "1992-05-22")
    (exCredEmenta 2620 "2620" "Abre crédito adicional.")
    (exCredTexto "credito_autorizacao" 2620 "2620" 0 ex2620AuthStr)
    (exCredTexto "credito_fonte" 2620 "2620" (BrLaw.Texto.stringToChars ex2620AuthStr).length
      "Parágrafo único - Os recursos para a cobertura do crédito adicional especial não serão advindos de dotações da secretaria municipal.\n")
    (.dotacaoGenericaObservada none) := by decide +kernel

-- Contraexemplo 11: folha de cobertura sem símbolo monetário (valor não lido) não produz falso déficit
example : ¬ CreditoAdicionalPositivoExtraidoConfere
    (exCredCat 3444 "LO" "3444" 2002 "2002-10-30")
    (exCredEmenta 3444 "3444" "Abre crédito adicional especial.")
    (exCredTexto "credito_autorizacao" 3444 "3444" 0 ex3444AuthStr)
    (exCredTexto "credito_fonte" 3444 "3444" (BrLaw.Texto.stringToChars ex3444AuthStr).length
      "Artigo 3º - Cobertura do Crédito Adicional Especial do Artigo anterior por redução parcial das dotações:\n4.4.90.51.0000 - Obras R$ 2.132,27\n4.4.90.52.0000 - Equip. 7.897,15\nArtigo 4º - Vigência.\n")
    (.coberturaInsuficiente .brl 1020942 213227) := by decide +kernel

/-! ### Evidência verificada de ausência fechada em texto integral (Wave 3 / Issue 7) -/

/-- Observação de ausência fechada verificada no kernel sobre o snapshot completo da norma
    para `credito_adicional_sem_fonte_ou_ilimitado` (Wave 3 / Issue 7).
    - `fonteAusenteComTeto`: teto monetário único decodificado e ausência fechada de fonte no ato.
    - `fonteAusenteTetoIndefinido`: fórmula/remissão de custo na autorização (teto não provado ilimitado)
      e ausência fechada de fonte no ato (CF/88 art. 167, V).
    - `fonteETetoAusentes`: ausência fechada de fonte e de teto/fórmula/índice no ato
      (CF/88 art. 167, V e VII). -/
inductive ObservacaoCreditoAusencia where
  | fonteAusenteComTeto (moeda : BrLaw.Texto.Moeda) (tetoCentavos : Nat)
  | fonteAusenteTetoIndefinido
  | fonteETetoAusentes
deriving Repr, DecidableEq

/-- Projeta uma observação de ausência verificada para `BrLaw.Regras.CreditoAdicionalLegal`
    preservando `tetoIndefinido` arbitrário no ramo de teto por fórmula/remissão. -/
def ObservacaoCreditoAusencia.paraRegraComTeto
    (obs : ObservacaoCreditoAusencia) (tetoIndefinido : Option Nat) :
    BrLaw.Regras.CreditoAdicionalLegal :=
  match obs with
  | .fonteAusenteComTeto _ teto =>
    { ehLoa := false, ehExtraordinario := false, tetoCentavos := some teto, fonte := .ausente }
  | .fonteAusenteTetoIndefinido =>
    { ehLoa := false, ehExtraordinario := false, tetoCentavos := tetoIndefinido, fonte := .ausente }
  | .fonteETetoAusentes =>
    { ehLoa := false, ehExtraordinario := false, tetoCentavos := none, fonte := .ausente }

/-- Seção estrutural derivada pelo próprio kernel durante o scan integral do ato. -/
inductive SecaoNormaAusencia where
  | preambulo
  | operativo
  | posVigencia
deriving Repr, DecidableEq

/-- Classificação fechada do teto de uma cláusula de autorização no scan integral. -/
inductive TetoAusencia where
  | monetario (moeda : BrLaw.Texto.Moeda) (valorCentavos : Nat)
  | indefinidoFormula
  | ausenteConfirmado
deriving Repr, DecidableEq

/-- Resumo mínimo de uma cláusula de autorização decodificada no corpo operativo. -/
structure AuthAusenciaResumo where
  tipo : TipoCreditoAdicional
  teto : TetoAusencia
deriving Repr, DecidableEq

/-- Estado determinístico e invariante à fronteira de chunks (`trechoPartes`) para varredura
    exaustiva de `credito_norma_completa` no kernel. -/
structure CursorAusencia where
  charCount : Nat
  newlineCount : Nat
  lastCharWasNewline : Bool
  curLineRev : List Char
  pendingClauseRev : List Char
  secao : SecaoNormaAusencia
  enactingFound : Bool
  vigenciaFound : Bool
  assinaturaFound : Bool
  temTruncamento : Bool
  temLoaNoTexto : Bool
  temExtraordinario : Bool
  temAnexoNoOperativo : Bool
  temFonteNoOperativo : Bool
  temInativoOuAspasNoOperativo : Bool
  temClausulaPosVigencia : Bool
  authInvalida : Bool
  authsRev : List AuthAusenciaResumo
deriving Repr, DecidableEq

def cursorAusenciaInicial : CursorAusencia :=
  { charCount := 0
    newlineCount := 0
    lastCharWasNewline := false
    curLineRev := []
    pendingClauseRev := []
    secao := .preambulo
    enactingFound := false
    vigenciaFound := false
    assinaturaFound := false
    temTruncamento := false
    temLoaNoTexto := false
    temExtraordinario := false
    temAnexoNoOperativo := false
    temFonteNoOperativo := false
    temInativoOuAspasNoOperativo := false
    temClausulaPosVigencia := false
    authInvalida := false
    authsRev := [] }

private def dataMinimaCf88 : Nat := 19881005

private def obsAusenciaInvarianteOk (obs : ObservacaoCreditoAusencia) (data : Nat) : Bool :=
  match obs with
  | .fonteAusenteComTeto moeda teto =>
    0 < teto && moedaCompativelComData moeda (some data) teto
  | .fonteAusenteTetoIndefinido => true
  | .fonteETetoAusentes => true

/-- Verifica pré-condições de catálogo, ementa e metadados do snapshot completo da norma,
    exigindo data de sanção válida pós-CF/88 (`≥ 1988-10-05`). -/
def checkCreditoAusenciaPrecondicoes
    (cat : EvidenciaCatalogo) (evEmenta evNorma : FonteTrecho)
    (obs : ObservacaoCreditoAusencia) : Option Nat :=
  if evEmenta.papel != "cat_norma_ementa" ||
     evEmenta.tipoFonte != .catalogoSapl ||
     evEmenta.ponteiroJson != "/ementa" ||
     !mesmoCatalogo cat.evSourceId evEmenta ||
     evNorma.papel != "credito_norma_completa" ||
     evNorma.tipoFonte != .textoExtraido ||
     evNorma.ponteiroJson != "" ||
     evNorma.sha256.isEmpty ||
     !mesmaFonteTextoCatalogo evNorma cat.evSourceId ||
     evNorma.inicio != 0 ||
     evNorma.linhaInicio != 1 then
    none
  else
    match decodificarRegistroCatalogo cat,
          decodificarCampoCatalogo evEmenta "ementa" with
    | some reg, some (.str ementaStr) =>
      match reg.dataSancao with
      | none => none
      | some data =>
        let ementaToks := tokenizarCharsCred (BrLaw.Texto.stringToChars ementaStr)
        if data < dataMinimaCf88 ||
           !obsAusenciaInvarianteOk obs data ||
           reg.chave.tipo != .lo ||
           textoEhLoaOuOrcamento ementaStr ||
           temExtraordinarioCred ementaToks then
          none
        else
          some data
    | _, _ => none

/-- Vocabulário semântico compacto exclusivo para Wave 3 / Issue 7 (~50 construtores),
    reduzindo drástica e previsivelmente o tamanho dos termos no kernel durante `decide +kernel`. -/
private inductive AusKw where
  | a | abrir | aberto | adicional | anexo | anterior | arrecadacao | art | auto | autorizacao | autorizado
  | calamidade | cento | comocao | conforme | conta | correm | credito | custo
  | dada | de | decreto | despesa | diretrizes | download
  | e | em | encerrada | entra | especial | esta | estima | excesso | exercicio | extraDireto
  | fazer | fica | fixa | fls | fonte | fonteDireta | frente
  | gabinete | interna | inativoParen
  | lei | limite | loaDireto
  | maior | mesmo | minimo | moedaOuIndice | municipal
  | nao | no | nova
  | operacao | orcamentaria | orcamento | origemRecurso | oriundo
  | paco | para | paragrafo | partir | passa | plano | plurianual | podera | por
  | prefeito | presidente | previa | produto | proibido | promulgaVerb | publica
  | redacao | refTetoAdj | referencia | rizado
  | sala | salario | segue | seguinte | sem | servira | sessoes | somente | suplementar
  | tabela | texto | total
  | unidade | valor | vigencia | vigor | vigora | vigorar
deriving Repr, DecidableEq

private inductive AusTok where
  | kw (k : AusKw)
  | otherWord
  | num (cs : List Char)
  | sym (c : Char)
deriving Repr, DecidableEq

private def classificarPalavraAus : List Char → AusTok
  | ['a'] => .kw .a
  | 'a' :: rest =>
    match rest with
    | ['b', 'e', 'r', 't', 'o'] | ['b', 'e', 'r', 't', 'o', 's'] => .kw .aberto
    | ['b', 'r', 'i', 'r'] => .kw .abrir
    | ['c', 'i', 'm', 'a'] => .kw .refTetoAdj
    | ['d', 'i', 'c', 'i', 'o', 'n', 'a', 'l'] | ['d', 'i', 'c', 'i', 'o', 'n', 'a', 'i', 's'] => .kw .adicional
    | ['n', 'e', 'x', 'o'] | ['n', 'e', 'x', 'o', 's'] | ['n', 'e', 'x', 'a'] | ['n', 'e', 'x', 'a', 's'] => .kw .anexo
    | ['n', 't', 'e', 'r', 'i', 'o', 'r'] => .kw .anterior
    | ['n', 'u', 'l', 'a', 'c', 'a', 'o'] => .kw .fonteDireta
    | ['r', 'r', 'e', 'c', 'a', 'd', 'a', 'c', 'a', 'o'] => .kw .arrecadacao
    | ['r', 't'] | ['r', 't', 'e'] | ['r', 't', 'i', 'g', 'o'] | ['r', 't', 'i', 'c', 'o'] => .kw .art
    | ['u', 't', 'o'] => .kw .auto
    | ['u', 't', 'o', 'r', 'i', 'z', 'a', 'd', 'o'] | ['u', 't', 'o', 'r', 'i', 'z', 'a', 'd', 'a'] => .kw .autorizado
    | ['u', 't', 'o', 'r', 'i', 'z', 'a', 'c', 'a', 'o'] => .kw .autorizacao
    | _ => .otherWord
  | 'b' :: rest =>
    match rest with
    | ['t', 'n'] => .kw .moedaOuIndice
    | _ => .otherWord
  | 'c' :: rest =>
    match rest with
    | ['a', 'l', 'a', 'm', 'i', 'd', 'a', 'd', 'e'] => .kw .calamidade
    | ['e', 'n', 't', 'o'] => .kw .cento
    | ['o', 'b', 'e', 'r', 't', 'u', 'r', 'a'] => .kw .fonteDireta
    | ['o', 'b', 'r', 'i', 'r'] => .kw .frente
    | ['o', 'm', 'o', 'c', 'a', 'o'] => .kw .comocao
    | ['o', 'n', 'f', 'o', 'r', 'm', 'e'] => .kw .conforme
    | ['o', 'n', 's', 't', 'a', 'n', 't', 'e'] | ['o', 'r', 'r', 'e', 's', 'p', 'o', 'n', 'd', 'e', 'n', 't', 'e'] => .kw .refTetoAdj
    | ['o', 'n', 't', 'a'] => .kw .conta
    | ['o', 'n', 'v', 'e', 'n', 'i', 'o']
    | ['o', 'n', 'v', 'e', 'n', 'i', 'o', 's'] => .kw .fonteDireta
    | ['o', 'r', 'r', 'e', 'm'] | ['o', 'r', 'r', 'e', 'r', 'a'] | ['o', 'r', 'r', 'e', 'r', 'a', 'o'] => .kw .correm
    | ['r', 'e', 'd', 'i', 't', 'o'] | ['r', 'e', 'd', 'i', 't', 'o', 's'] => .kw .credito
    | ['r', 'u', 'z', 'a', 'd', 'o'] | ['r', 'u', 'z', 'a', 'd', 'o', 's']
    | ['r', 'u', 'z', 'e', 'i', 'r', 'o'] | ['r', 'u', 'z', 'e', 'i', 'r', 'o', 's'] => .kw .moedaOuIndice
    | ['u', 's', 't', 'e', 'a', 'd', 'o'] | ['u', 's', 't', 'e', 'a', 'd', 'a']
    | ['u', 's', 't', 'e', 'a', 'd', 'o', 's'] | ['u', 's', 't', 'e', 'a', 'd', 'a', 's']
    | ['u', 's', 't', 'e', 'a', 'r'] | ['u', 's', 't', 'e', 'a', 'n', 'd', 'o']
    | ['u', 's', 't', 'e', 'i', 'o'] => .kw .fonteDireta
    | ['u', 's', 't', 'o'] | ['u', 's', 't', 'o', 's'] => .kw .custo
    | _ => .otherWord
  | 'd' :: rest =>
    match rest with
    | ['a'] | ['a', 's'] | ['e'] | ['o'] | ['o', 's'] => .kw .de
    | ['a', 'd', 'a'] => .kw .dada
    | ['e', 'c', 'r', 'e', 't', 'a'] => .kw .promulgaVerb
    | ['e', 'c', 'r', 'e', 't', 'o'] => .kw .decreto
    | ['e', 'p', 'e', 'n', 'd', 'e'] => .kw .proibido
    | ['e', 's', 'p', 'e', 's', 'a'] => .kw .despesa
    | ['i', 'r', 'e', 't', 'r', 'i', 'z', 'e', 's'] => .kw .diretrizes
    | ['o', 't', 'a', 'c', 'a', 'o'] | ['o', 't', 'a', 'c', 'o', 'e', 's'] => .kw .fonteDireta
    | ['o', 'w', 'n', 'l', 'o', 'a', 'd'] => .kw .download
    | _ => .otherWord
  | ['e'] => .kw .e
  | 'e' :: rest =>
    match rest with
    | ['m'] => .kw .em
    | ['n', 'c', 'e', 'r', 'r', 'a', 'd', 'a'] => .kw .encerrada
    | ['n', 't', 'r', 'a'] | ['n', 't', 'r', 'a', 'r', 'a'] => .kw .entra
    | ['q', 'u', 'i', 'v', 'a', 'l', 'e', 'n', 't', 'e'] | ['q', 'u', 'i', 'v', 'a', 'l', 'e', 'n', 't', 'a']
    | ['s', 't', 'a', 'b', 'e', 'l', 'e', 'c', 'i', 'd', 'o'] | ['s', 't', 'a', 'b', 'e', 'l', 'e', 'c', 'i', 'd', 'a']
    | ['s', 't', 'i', 'p', 'u', 'l', 'a', 'd', 'o'] => .kw .refTetoAdj
    | ['r', 'a', 'r', 'i', 'o'] => .kw .fonteDireta
    | ['r', 'e', 'd', 'i', 't', 'o'] => .kw .credito
    | ['s', 'p', 'e', 'c', 'i', 'a', 'l'] | ['s', 'p', 'e', 'c', 'i', 'a', 'i', 's'] => .kw .especial
    | ['s', 't', 'a'] => .kw .esta
    | ['s', 't', 'a', 'd', 'o'] => .kw .origemRecurso
    | ['s', 't', 'i', 'm', 'a'] => .kw .estima
    | ['x', 'c', 'e', 's', 's', 'o'] => .kw .excesso
    | ['x', 'e', 'r', 'c', 'i', 'c', 'i', 'o'] => .kw .exercicio
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'o']
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'a']
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'o', 's']
    | ['x', 't', 'r', 'a', 'o', 'r', 'd', 'i', 'n', 'a', 'r', 'i', 'a', 's'] => .kw .extraDireto
    | _ => .otherWord
  | 'f' :: rest =>
    match rest with
    | ['a', 'z', 'e', 'r'] => .kw .fazer
    | ['i', 'c', 'a'] | ['i', 'c', 'a', 'm'] => .kw .fica
    | ['i', 'n', 'a', 'n', 'c', 'i', 'a', 'd', 'o'] | ['i', 'n', 'a', 'n', 'c', 'i', 'a', 'd', 'a']
    | ['i', 'n', 'a', 'n', 'c', 'i', 'a', 'd', 'o', 's'] | ['i', 'n', 'a', 'n', 'c', 'i', 'a', 'd', 'a', 's']
    | ['i', 'n', 'a', 'n', 'c', 'i', 'a', 'm', 'e', 'n', 't', 'o']
    | ['i', 'n', 'a', 'n', 'c', 'i', 'a', 'm', 'e', 'n', 't', 'o', 's'] => .kw .fonteDireta
    | ['i', 's'] | ['l'] | ['l', 's'] => .kw .fls
    | ['i', 'x', 'a'] | ['i', 'x', 'a', 'd', 'a'] | ['i', 'x', 'a', 'd', 'o'] => .kw .fixa
    | ['o', 'n', 't', 'e'] | ['o', 'n', 't', 'e', 's'] => .kw .fonte
    | ['r', 'e', 'n', 't', 'e'] => .kw .frente
    | ['u', 'n', 'd', 'o'] => .kw .origemRecurso
    | _ => .otherWord
  | 'g' :: rest =>
    match rest with
    | ['a', 'b', 'i', 'n', 'e', 't', 'e'] => .kw .gabinete
    | ['u', 'e', 'r', 'r', 'a'] => .kw .extraDireto
    | _ => .otherWord
  | 'i' :: rest =>
    match rest with
    | ['g', 'u', 'a', 'l'] => .kw .mesmo
    | ['m', 'p', 'o', 'r', 't', 'a', 'n', 'c', 'i', 'a'] => .kw .valor
    | ['n', 'd', 'i', 'c', 'a', 'r', 'a'] | ['n', 'd', 'i', 'q', 'u', 'e'] => .kw .fonteDireta
    | ['n', 't', 'e', 'r', 'n', 'a'] => .kw .interna
    | _ => .otherWord
  | 'l' :: rest =>
    match rest with
    | ['d', 'o'] | ['o', 'a'] => .kw .loaDireto
    | ['e', 'i'] => .kw .lei
    | ['i', 'm', 'i', 't', 'e'] => .kw .limite
    | _ => .otherWord
  | 'm' :: rest =>
    match rest with
    | ['a', 'i', 'o', 'r'] | ['a', 'i', 'o', 's'] => .kw .maior
    | ['e', 'n', 'c', 'i', 'o', 'n', 'a', 'd', 'o']
    | ['e', 'n', 'c', 'i', 'o', 'n', 'a', 'd', 'o', 's']
    | ['e', 'n', 'c', 'i', 'o', 'n', 'a', 'd', 'a', 's'] => .kw .refTetoAdj
    | ['e', 's', 'm', 'o'] => .kw .mesmo
    | ['i', 'n', 'i', 'm', 'o'] | ['i', 'n', 'i', 'm', 'o', 's'] => .kw .minimo
    | ['i', 'n', 'i', 's', 't', 'e', 'r', 'i', 'o']
    | ['u', 'l', 't', 'a'] | ['u', 'l', 't', 'a', 's'] => .kw .origemRecurso
    | ['u', 'n', 'i', 'c', 'i', 'p', 'a', 'l'] => .kw .municipal
    | _ => .otherWord
  | 'n' :: rest =>
    match rest with
    | ['a'] | ['o'] | ['o', 's'] => .kw .no
    | ['a', 'o'] => .kw .nao
    | ['o', 'v', 'a'] => .kw .nova
    | _ => .otherWord
  | 'o' :: rest =>
    match rest with
    | ['c', 'o', 'r', 'r', 'e', 'r'] => .kw .frente
    | ['p', 'e', 'r', 'a', 'c', 'a', 'o'] | ['p', 'e', 'r', 'a', 'c', 'o', 'e', 's'] => .kw .operacao
    | ['r', 'c', 'a', 'm', 'e', 'n', 't', 'a', 'r', 'i', 'a']
    | ['r', 'c', 'a', 'm', 'e', 'n', 't', 'a', 'r', 'i', 'a', 's'] => .kw .orcamentaria
    | ['r', 'c', 'a', 'm', 'e', 'n', 't', 'o'] => .kw .orcamento
    | ['r', 'e', 'd', 'i', 't', 'o'] => .kw .credito
    | ['r', 'i', 'u', 'n', 'd', 'o'] | ['r', 'i', 'u', 'n', 'd', 'o', 's'] => .kw .oriundo
    | ['r', 't', 'n'] | ['t', 'n'] => .kw .moedaOuIndice
    | _ => .otherWord
  | 'p' :: rest =>
    match rest with
    | ['a', 'c', 'o'] => .kw .paco
    | ['a', 'r', 'a'] => .kw .para
    | ['a', 'r', 'a', 'g', 'r', 'a', 'f', 'o'] => .kw .paragrafo
    | ['a', 'r', 't', 'i', 'r'] => .kw .partir
    | ['a', 's', 's', 'a'] | ['a', 's', 's', 'a', 'm'] => .kw .passa
    | ['l', 'a', 'n', 'o'] => .kw .plano
    | ['l', 'u', 'r', 'i', 'a', 'n', 'u', 'a', 'l'] => .kw .plurianual
    | ['o', 'd', 'e', 'r', 'a'] | ['o', 'd', 'e', 'r', 'a', 'o'] => .kw .podera
    | ['o', 'r'] => .kw .por
    | ['p', 'a'] => .kw .loaDireto
    | ['r', 'e', 'f', 'e', 'i', 't', 'o'] | ['r', 'e', 'f', 'e', 'i', 't', 'a'] => .kw .prefeito
    | ['r', 'e', 's', 'i', 'd', 'e', 'n', 't', 'e'] => .kw .presidente
    | ['r', 'e', 'v', 'i', 'a'] => .kw .previa
    | ['r', 'e', 'v', 'i', 's', 't', 'o'] | ['r', 'e', 'v', 'i', 's', 't', 'a']
    | ['r', 'e', 'v', 'i', 's', 't', 'o', 's'] | ['r', 'e', 'v', 'i', 's', 't', 'a', 's'] => .kw .refTetoAdj
    | ['r', 'o', 'd', 'u', 't', 'o'] => .kw .produto
    | ['r', 'o', 'i', 'b', 'i', 'd', 'o'] | ['r', 'o', 'i', 'b', 'i', 'd', 'a']
    | ['r', 'o', 'i', 'b', 'i', 'd', 'o', 's'] | ['r', 'o', 'i', 'b', 'i', 'd', 'a', 's'] => .kw .proibido
    | ['r', 'o', 'm', 'u', 'l', 'g', 'a'] | ['r', 'o', 'm', 'u', 'l', 'g', 'o'] => .kw .promulgaVerb
    | ['r', 'o', 'v', 'e', 'n', 'i', 'e', 'n', 't', 'e']
    | ['r', 'o', 'v', 'e', 'n', 'i', 'e', 'n', 't', 'e', 's'] => .kw .oriundo
    | ['u', 'b', 'l', 'i', 'c', 'a'] => .kw .publica
    | _ => .otherWord
  | 'r' :: rest =>
    match rest with
    | ['e', 'a', 'i', 's'] | ['e', 'a', 'l'] => .kw .moedaOuIndice
    | ['e', 'c', 'e', 'i', 't', 'a'] | ['e', 'c', 'e', 'i', 't', 'a', 's'] => .kw .origemRecurso
    | ['e', 'c', 'u', 'r', 's', 'o'] | ['e', 'c', 'u', 'r', 's', 'o', 's']
    | ['e', 'd', 'u', 'c', 'a', 'o'] => .kw .fonteDireta
    | ['e', 'd', 'a', 'c', 'a', 'o'] => .kw .redacao
    | ['e', 'f', 'e', 'r', 'e', 'n', 'c', 'i', 'a'] => .kw .referencia
    | ['e', 'f', 'e', 'r', 'i', 'd', 'o'] => .kw .refTetoAdj
    | ['e', 'p', 'a', 's', 's', 'e'] | ['e', 'p', 'a', 's', 's', 'e', 's'] => .kw .fonteDireta
    | ['e', 'v', 'o', 'g', 'a', 'd', 'o'] | ['e', 'v', 'o', 'g', 'a', 'd', 'a'] => .kw .inativoParen
    | ['i', 'z', 'a', 'd', 'o'] => .kw .rizado
    | _ => .otherWord
  | 's' :: rest =>
    match rest with
    | ['a', 'l', 'a'] => .kw .sala
    | ['a', 'l', 'a', 'r', 'i', 'o'] | ['a', 'l', 'a', 'r', 'i', 'o', 's'] => .kw .salario
    | ['a', 'n', 'c', 'i', 'o', 'n', 'a'] | ['a', 'n', 'c', 'i', 'o', 'n', 'o'] => .kw .promulgaVerb
    | ['e', 'g', 'u', 'e'] => .kw .segue
    | ['e', 'g', 'u', 'i', 'n', 't', 'e'] => .kw .seguinte
    | ['e', 'm'] => .kw .sem
    | ['e', 'r', 'v', 'i', 'r', 'a'] | ['e', 'r', 'v', 'i', 'r', 'a', 'o'] => .kw .servira
    | ['e', 's', 's', 'o', 'e', 's'] => .kw .sessoes
    | ['m'] => .kw .moedaOuIndice
    | ['o'] | ['o', 'm', 'e', 'n', 't', 'e'] => .kw .somente
    | ['u', 'b', 'v', 'e', 'n', 'c', 'a', 'o']
    | ['u', 'b', 'v', 'e', 'n', 'c', 'o', 'e', 's'] => .kw .fonteDireta
    | ['u', 'p', 'e', 'r', 'a', 'v', 'i', 't'] => .kw .fonteDireta
    | ['u', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r']
    | ['u', 'p', 'l', 'e', 'm', 'e', 'n', 't', 'a', 'r', 'e', 's'] => .kw .suplementar
    | ['u', 'p', 'r', 'i', 'm', 'i', 'd', 'o'] | ['u', 'p', 'r', 'i', 'm', 'i', 'd', 'a'] => .kw .inativoParen
    | _ => .otherWord
  | 't' :: rest =>
    match rest with
    | ['a', 'b', 'e', 'l', 'a'] => .kw .tabela
    | ['e', 's', 'o', 'u', 'r', 'o'] => .kw .fonteDireta
    | ['e', 'x', 't', 'o'] => .kw .texto
    | ['o', 't', 'a', 'l'] => .kw .total
    | ['r', 'a', 'n', 's', 'f', 'e', 'r', 'e', 'n', 'c', 'i', 'a']
    | ['r', 'a', 'n', 's', 'f', 'e', 'r', 'e', 'n', 'c', 'i', 'a', 's'] => .kw .fonteDireta
    | _ => .otherWord
  | 'u' :: rest =>
    match rest with
    | ['f', 'i', 'r'] | ['f', 'm'] | ['p', 'f'] | ['r', 'm'] => .kw .moedaOuIndice
    | ['n', 'i', 'a', 'o'] => .kw .origemRecurso
    | ['n', 'i', 'd', 'a', 'd', 'e'] | ['n', 'i', 'd', 'a', 'd', 'e', 's'] => .kw .unidade
    | _ => .otherWord
  | 'v' :: rest =>
    match rest with
    | ['a', 'l', 'o', 'r'] => .kw .valor
    | ['e', 'd', 'a', 'd', 'o'] | ['e', 'd', 'a', 'd', 'a']
    | ['e', 'd', 'a', 'd', 'o', 's'] | ['e', 'd', 'a', 'd', 'a', 's'] => .kw .proibido
    | ['e', 'r', 'b', 'a'] | ['e', 'r', 'b', 'a', 's'] => .kw .fonteDireta
    | ['e', 't', 'a', 'd', 'o'] | ['e', 't', 'a', 'd', 'a'] => .kw .inativoParen
    | ['i', 'g', 'e', 'n', 'c', 'i', 'a'] => .kw .vigencia
    | ['i', 'g', 'o', 'r'] => .kw .vigor
    | ['i', 'g', 'o', 'r', 'a'] => .kw .vigora
    | ['i', 'g', 'o', 'r', 'a', 'r'] => .kw .vigorar
    | ['r'] => .kw .moedaOuIndice
    | _ => .otherWord
  | _ => .otherWord

private def flushTokAus (mode : TokModeMulta) (acc : List AusTok) : List AusTok :=
  match mode with
  | .idle => acc
  | .inWord cur => classificarPalavraAus cur.reverse :: acc
  | .inNum cur => .num cur.reverse :: acc
  | .inNumDot cur => .sym '.' :: .num cur.reverse :: acc

private def tokenizarCharsAus (cs : List Char) : List AusTok :=
  let rec go (rest : List Char) (mode : TokModeMulta) (acc : List AusTok) : List AusTok :=
    match rest with
    | [] => (flushTokAus mode acc).reverse
    | c :: tl =>
      let cNorm := if ehSuperscriptDois c then '2' else c
      match mode with
      | .inNumDot cur =>
        if ehDigitoAscii cNorm then
          go tl (.inNum (cNorm :: '.' :: cur)) acc
        else
          let acc1 := .sym '.' :: .num cur.reverse :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .inNum cur =>
        if ehDigitoAscii cNorm then
          go tl (.inNum (cNorm :: cur)) acc
        else if cNorm == '.' then
          go tl (.inNumDot cur) acc
        else
          let acc1 := .num cur.reverse :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .inWord cur =>
        if ehLetraMulta cNorm then
          go tl (.inWord (charAsciiMinuscula cNorm :: cur)) acc
        else
          let acc1 := classificarPalavraAus cur.reverse :: acc
          if ehEspaco cNorm then go tl .idle acc1
          else if ehDigitoAscii cNorm then go tl (.inNum [cNorm]) acc1
          else go tl .idle (.sym cNorm :: acc1)
      | .idle =>
        if ehEspaco cNorm then go tl .idle acc
        else if ehDigitoAscii cNorm then go tl (.inNum [cNorm]) acc
        else if ehLetraMulta cNorm then go tl (.inWord [charAsciiMinuscula cNorm]) acc
        else go tl .idle (.sym cNorm :: acc)
  go cs .idle []

private def existeEmAusToks (pred : List AusTok → Bool) : List AusTok → Bool
  | [] => false
  | ts@(_ :: rest) => if pred ts then true else existeEmAusToks pred rest

private def casarTipoCreditoAus : List AusTok → Option TipoCreditoAdicional
  | .kw .credito :: .kw .adicional :: .kw .especial :: _ => some .especial
  | .kw .credito :: .kw .adicional :: .kw .suplementar :: _ => some .suplementar
  | .kw .credito :: .kw .especial :: _ => some .especial
  | .kw .credito :: .kw .suplementar :: _ => some .suplementar
  | _ => none

private def encontrarAutorizacoesAus (ts : List AusTok) : List TipoCreditoAdicional :=
  let rec procurarCredito : Nat → List AusTok → Option TipoCreditoAdicional
    | 0, _ | _, [] => none
    | fuel + 1, cur =>
      match casarTipoCreditoAus cur with
      | some tipo => some tipo
      | none =>
        match cur with
        | _ :: tl => procurarCredito fuel tl
        | [] => none
  let rec procurarAAbrir : Nat → List AusTok → Option (List AusTok)
    | 0, _ | _, [] => none
    | _ + 1, .kw .a :: .kw .abrir :: rest => some rest
    | fuel + 1, _ :: tl => procurarAAbrir fuel tl
  let rec go (rest : List AusTok) (accRev : List TipoCreditoAdicional) : List TipoCreditoAdicional :=
    match rest with
    | [] => accRev.reverse
    | .kw .autorizado :: tl =>
      match procurarAAbrir 8 tl with
      | some afterAbrir =>
        match procurarCredito 18 afterAbrir with
        | some tipo => go tl (tipo :: accRev)
        | none => go tl accRev
      | none => go tl accRev
    | .kw .auto :: .kw .rizado :: tl =>
      match procurarAAbrir 8 tl with
      | some afterAbrir =>
        match procurarCredito 18 afterAbrir with
        | some tipo => go tl (tipo :: accRev)
        | none => go tl accRev
      | none => go tl accRev
    | .kw .fica :: .kw .aberto :: tl =>
      match procurarCredito 10 tl with
      | some tipo => go tl (tipo :: accRev)
      | none => go tl accRev
    | _ :: tl => go tl accRev
  go ts []

/-- Detecta aspas de citação/alteração normativa (`“...”` ou `"..."` com mais de 1 letra
    ou aspa reta desbalanceada), permitindo apenas referência de alínea isolada como `"a"`. -/
private def temCitacaoEntreAspasOperativo (cs : List Char) : Bool :=
  let rec go (inStraight : Bool) (straightLen : Nat) (sawOpenCurly sawCloseCurly : Bool) :
      List Char → Bool
    | [] => inStraight || (sawOpenCurly && sawCloseCurly)
    | c :: rest =>
      if c == '"' then
        if inStraight then
          if straightLen != 1 then true
          else go false 0 sawOpenCurly sawCloseCurly rest
        else
          go true 0 sawOpenCurly sawCloseCurly rest
      else if inStraight then
        if ehLetraCred c && straightLen == 0 then
          go true 1 sawOpenCurly sawCloseCurly rest
        else
          true
      else if c == '“' then
        go false 0 true sawCloseCurly rest
      else if c == '”' then
        go false 0 sawOpenCurly true rest
      else
        go false 0 sawOpenCurly sawCloseCurly rest
  go false 0 false false cs

private structure ResumoTokensClausula where
  trunc : Bool := false
  loa : Bool := false
  extra : Bool := false
  promulga : Bool := false
  vigencia : Bool := false
  assinatura : Bool := false
  anexo : Bool := false
  fonte : Bool := false
  inativo : Bool := false
  temAuthTrigger : Bool := false
deriving Repr, DecidableEq

/-- Passagem linear única com despacho único por token (sem thunks `Bool.or` aninhados no kernel). -/
private def inspecionarTokensAusencia (ts : List AusTok) : ResumoTokensClausula :=
  let rec go (rest : List AusTok)
      (trunc loa extra promulga vig assin anex fnt inat authTrig : Bool) : ResumoTokensClausula :=
    match rest with
    | [] => { trunc, loa, extra, promulga, vigencia := vig, assinatura := assin,
              anexo := anex, fonte := fnt, inativo := inat, temAuthTrigger := authTrig }
    | .otherWord :: tl =>
      go tl trunc loa extra promulga vig assin anex fnt inat authTrig
    | .sym '(' :: tl =>
      let hit := match tl with
        | .kw .inativoParen :: _
        | .kw .redacao :: .kw .anterior :: _
        | .kw .texto :: .kw .anterior :: _
        | .kw .vigencia :: .kw .encerrada :: _ => true
        | _ => false
      if hit then go tl trunc loa extra promulga vig assin anex fnt true authTrig
      else go tl trunc loa extra promulga vig assin anex fnt inat authTrig
    | .sym _ :: tl =>
      go tl trunc loa extra promulga vig assin anex fnt inat authTrig
    | .num nCs :: tl =>
      let hit : Bool := match nCs with
        | ['4', '.', '3', '2', '0'] | ['4', '3', '2', '0'] => true
        | _ => classificarCodigoDotacaoEconomica nCs != .semCodigo
      if hit then go tl trunc loa extra promulga vig assin anex true inat authTrig
      else go tl trunc loa extra promulga vig assin anex fnt inat authTrig
    | .kw k :: tl =>
      match k with
      | .anexo =>
        go tl trunc loa extra promulga vig assin true fnt inat authTrig
      | .credito =>
        go tl trunc loa extra promulga vig assin anex fnt inat true
      | .fonteDireta =>
        go tl trunc loa extra promulga vig assin anex true inat authTrig
      | .loaDireto =>
        go tl trunc true extra promulga vig assin anex fnt inat authTrig
      | .extraDireto =>
        go tl trunc loa true promulga vig assin anex fnt inat authTrig
      | .presidente =>
        go tl trunc loa extra promulga vig true anex fnt inat authTrig
      | .segue =>
        match tl with
        | .kw .fls :: _ => go tl true loa extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .download =>
        match tl with
        | .kw .anexo :: _ => go tl true loa extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .lei =>
        match tl with
        | .kw .orcamentaria :: _ => go tl trunc true extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .diretrizes =>
        match tl with
        | .kw .orcamentaria :: _ => go tl trunc true extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .plano =>
        match tl with
        | .kw .plurianual :: _ => go tl trunc true extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .estima =>
        match tl with
        | .kw .a :: .kw .origemRecurso :: _ => go tl trunc true extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .fixa =>
        match tl with
        | .kw .a :: .kw .despesa :: _ => go tl trunc true extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .orcamento =>
        if !loa && existeEmAusToks (fun | .kw .para :: _ :: .kw .exercicio :: _ => true | _ => false) (tl.take 8) then
          go tl trunc true extra promulga vig assin anex fnt inat authTrig
        else
          go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .calamidade =>
        match tl with
        | .kw .publica :: _ => go tl trunc loa true promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .comocao =>
        match tl with
        | .kw .interna :: _ => go tl trunc loa true promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .art =>
        match tl with
        | .sym '.' :: .num ['4', '3'] :: _
        | .num ['4', '3'] :: _ =>
          go tl trunc loa extra promulga vig assin anex true inat authTrig
        | .sym '.' :: .num ['1', '6', '7'] :: r
        | .num ['1', '6', '7'] :: r =>
          if existeEmAusToks (fun | .sym '§' :: .num ['3'] :: _ | .kw .paragrafo :: .num ['3'] :: _ => true | _ => false) (r.take 6) then
            go tl trunc loa true promulga vig assin anex fnt inat authTrig
          else
            go tl trunc loa extra promulga vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .promulgaVerb =>
        match tl with
        | .kw .a :: .kw .seguinte :: .kw .lei :: _
        | .kw .e :: .kw .promulgaVerb :: .kw .a :: .kw .seguinte :: .kw .lei :: _ =>
          go tl trunc loa extra true vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .decreto =>
        match tl with
        | .kw .a :: .kw .seguinte :: .kw .lei :: _ =>
          go tl trunc loa extra true vig assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .esta =>
        match tl with
        | .kw .lei :: .kw .entra :: .kw .em :: .kw .vigor :: _
        | .kw .lei :: .kw .vigora :: .kw .a :: .kw .partir :: _ =>
          go tl trunc loa extra promulga true assin anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .gabinete =>
        match tl with
        | .kw .de :: .kw .prefeito :: _
        | .kw .de :: .kw .presidente :: _ =>
          go tl trunc loa extra promulga vig true anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .paco =>
        match tl with
        | .kw .municipal :: _ => go tl trunc loa extra promulga vig true anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .sala =>
        match tl with
        | .kw .de :: .kw .sessoes :: _ => go tl trunc loa extra promulga vig true anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .prefeito =>
        match tl with
        | .kw .municipal :: _ => go tl trunc loa extra promulga vig true anex fnt inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .excesso =>
        match tl with
        | .kw .de :: .kw .arrecadacao :: _ => go tl trunc loa extra promulga vig assin anex true inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .arrecadacao =>
        match tl with
        | .kw .a :: .kw .maior :: _ => go tl trunc loa extra promulga vig assin anex true inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .operacao =>
        match tl with
        | .kw .de :: .kw .credito :: _ => go tl trunc loa extra promulga vig assin anex true inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .fonte | .servira =>
        match tl with
        | .kw .de :: _ => go tl trunc loa extra promulga vig assin anex true inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .fazer | .para =>
        match tl with
        | .kw .frente :: _ => go tl trunc loa extra promulga vig assin anex true inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .correm =>
        match tl with
        | .kw .a :: .kw .conta :: _ => go tl trunc loa extra promulga vig assin anex true inat authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .produto =>
        if !fnt && existeEmAusToks (fun | .kw .origemRecurso :: _ | .kw .arrecadacao :: _ | .kw .operacao :: _ => true | _ => false) (tl.take 4) then
          go tl trunc loa extra promulga vig assin anex true inat authTrig
        else
          go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .oriundo =>
        if !fnt && existeEmAusToks (fun | .kw .origemRecurso :: _ | .kw .arrecadacao :: _ => true | _ => false) (tl.take 5) then
          go tl trunc loa extra promulga vig assin anex true inat authTrig
        else
          go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .redacao =>
        match tl with
        | .kw .dada :: _ => go tl trunc loa extra promulga vig assin anex fnt true authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .nova =>
        match tl with
        | .kw .redacao :: _ => go tl trunc loa extra promulga vig assin anex fnt true authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | .passa =>
        match tl with
        | .kw .a :: .kw .vigorar :: _ => go tl trunc loa extra promulga vig assin anex fnt true authTrig
        | _ => go tl trunc loa extra promulga vig assin anex fnt inat authTrig
      | _ =>
        go tl trunc loa extra promulga vig assin anex fnt inat authTrig
  go ts false false false false false false false false false false

private def temProibicaoOuNegacaoAus (ts : List AusTok) : Bool :=
  let rec negAntesCredito : List AusTok → Bool
    | [] => false
    | .kw .nao :: _ => true
    | .kw .credito :: _ => false
    | _ :: tl => negAntesCredito tl
  negAntesCredito ts ||
  existeEmAusToks (fun
    | .kw .proibido :: _
    | .kw .nao :: .kw .podera :: _
    | .kw .nao :: .kw .fica :: _
    | .kw .nao :: .kw .autorizado :: _
    | .kw .nao :: .kw .abrir :: _
    | .kw .somente :: .kw .podera :: _
    | .kw .sem :: .kw .previa :: .kw .autorizacao :: _ => true
    | _ => false) ts

private def temLimiteLoaNaAutorizacaoAus (ts : List AusTok) : Bool :=
  existeEmAusToks (fun
    | .kw .lei :: .kw .orcamentaria :: _
    | .kw .de :: .kw .loaDireto :: _
    | .kw .despesa :: .kw .fixa :: _
    | .kw .por :: .kw .cento :: _
    | .sym '%' :: _ => true
    | .kw .limite :: rest =>
      existeEmAusToks (fun | .kw .orcamento :: _ | .kw .orcamentaria :: _ | .kw .loaDireto :: _ => true | _ => false) (rest.take 6)
    | .kw .refTetoAdj :: .kw .no :: .kw .orcamento :: _
    | .kw .fixa :: .kw .no :: .kw .orcamento :: _
    | .kw .autorizado :: .kw .no :: .kw .orcamento :: _ => true
    | _ => false) ts

private def temIndiceOuMoedaAus (ts : List AusTok) : Bool :=
  existeEmAusToks (fun
    | .num _ :: .sym ',' :: .num [d1, d2] :: _ => d1.isDigit && d2.isDigit
    | .kw .moedaOuIndice :: _
    | .kw .salario :: .kw .minimo :: _
    | .kw .valor :: .kw .de :: .kw .referencia :: _
    | .kw .unidade :: .kw .de :: .kw .valor :: _ => true
    | _ => false) ts

private def temFormulaOuRemissaoTetoAus (ts : List AusTok) : Bool :=
  existeEmAusToks (fun
    | .kw .valor :: .kw .refTetoAdj :: _
    | .kw .valor :: .kw .de :: .kw .art :: _
    | .kw .valor :: .kw .total :: .kw .de :: .kw .custo :: _
    | .kw .valor :: .kw .de :: .kw .custo :: _
    | .kw .mesmo :: .kw .valor :: _
    | .kw .conforme :: .kw .tabela :: _
    | .kw .refTetoAdj :: .kw .no :: .kw .art :: _
    | .kw .refTetoAdj :: .kw .de :: .kw .art :: _
    | .kw .no :: .kw .art :: .kw .anterior :: _
    | .kw .de :: .kw .art :: .kw .anterior :: _
    | .kw .no :: .kw .art :: .sym '.' :: .kw .anterior :: _
    | .kw .de :: .kw .art :: .sym '.' :: .kw .anterior :: _ => true
    | _ => false) ts

private def decodificarAutorizacaoAusencia
    (clauseCs : List Char) (ts : List AusTok) (dataOpt : Option Nat) :
    Option AuthAusenciaResumo :=
  if temProibicaoOuNegacaoAus ts || temLimiteLoaNaAutorizacaoAus ts || temAspasDeCitacao [clauseCs] then
    none
  else
    match encontrarAutorizacoesAus ts with
    | [tipo] =>
      match dividirNaFraseCredito clauseCs with
      | none => none
      | some (_, posCreditoCs) =>
        match escanearValoresMonetarios clauseCs dataOpt,
              escanearValoresMonetarios posCreditoCs dataOpt with
        | some [(mAll, vAll)], some [(mPos, vPos)] =>
          if mAll == mPos && vAll == vPos && 0 < vPos then
            let posToks := tokenizarCharsAus posCreditoCs
            if temFormulaOuRemissaoTetoAus posToks then none
            else some { tipo := tipo, teto := .monetario mPos vPos }
          else
            none
        | some [], some [] =>
          let posToks := tokenizarCharsAus posCreditoCs
          if temIndiceOuMoedaAus ts then
            none
          else if temFormulaOuRemissaoTetoAus posToks then
            some { tipo := tipo, teto := .indefinidoFormula }
          else
            some { tipo := tipo, teto := .ausenteConfirmado }
        | _, _ => none
    | _ => none

private def processarClausulaAusencia
    (dataOpt : Option Nat) (st : CursorAusencia) (clauseCs : List Char) : CursorAusencia :=
  let trimmed := apararEspacosHorizCred clauseCs
  if trimmed.isEmpty then st
  else
    match st with
    | ⟨nChars, nLines, lastNl, lineRev, pendRev, secao, enFound, vigFound, assFound,
       tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
      let ts := tokenizarCharsAus trimmed
      match inspecionarTokensAusencia ts with
      | ⟨iTrunc, iLoa, iExtra, iProm, iVig, iAss, iAnex, iFonte, iInat, iAuthTrig⟩ =>
        let tTrunc' := if tTrunc then true else iTrunc
        let tLoa' := if tLoa then true else iLoa
        let tExtra' := if tExtra then true else iExtra
        match secao with
        | .preambulo =>
          if iProm then
            ⟨nChars, nLines, lastNl, lineRev, pendRev, .operativo, true, vigFound, assFound,
             tTrunc', tLoa', tExtra', tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
          else
            ⟨nChars, nLines, lastNl, lineRev, pendRev, .preambulo, enFound, vigFound, assFound,
             tTrunc', tLoa', tExtra', tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
        | .operativo =>
          let temInat := if iInat then true else temCitacaoEntreAspasOperativo trimmed
          let auths := if iAuthTrig then encontrarAutorizacoesAus ts else []
          let tAnex' := if tAnex then true else iAnex
          let tFonte' := if tFonte then true else iFonte
          let tInat' := if tInat then true else temInat
          if iVig then
            if vigFound || !auths.isEmpty || iFonte || iAnex || temInat then
              ⟨nChars, nLines, lastNl, lineRev, pendRev, .operativo, enFound, vigFound, assFound,
               tTrunc', tLoa', tExtra', tAnex', tFonte', tInat', true, authInv, authsRev⟩
            else
              ⟨nChars, nLines, lastNl, lineRev, pendRev, .posVigencia, enFound, true, assFound,
               tTrunc', tLoa', tExtra', tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
          else
            if auths.isEmpty then
              let authInv' :=
                if authInv then true
                else ts.any (fun | .kw .credito => true | _ => false)
              ⟨nChars, nLines, lastNl, lineRev, pendRev, .operativo, enFound, vigFound, assFound,
               tTrunc', tLoa', tExtra', tAnex', tFonte', tInat', tPosVig, authInv', authsRev⟩
            else
              match decodificarAutorizacaoAusencia trimmed ts dataOpt with
              | some res =>
                ⟨nChars, nLines, lastNl, lineRev, pendRev, .operativo, enFound, vigFound, assFound,
                 tTrunc', tLoa', tExtra', tAnex', tFonte', tInat', tPosVig, authInv, res :: authsRev⟩
              | none =>
                ⟨nChars, nLines, lastNl, lineRev, pendRev, .operativo, enFound, vigFound, assFound,
                 tTrunc', tLoa', tExtra', tAnex', tFonte', tInat', tPosVig, true, authsRev⟩
        | .posVigencia =>
          let temOpPos :=
            classificarCabecalhoLinha trimmed != .outro ||
            (iAuthTrig && !(encontrarAutorizacoesAus ts).isEmpty) ||
            ts.any (fun | .kw .credito => true | _ => false) ||
            iFonte || iAnex || iVig
          let assFound' := if assFound then true else iAss
          let tPosVig' := if tPosVig then true else temOpPos
          ⟨nChars, nLines, lastNl, lineRev, pendRev, .posVigencia, enFound, vigFound, assFound',
           tTrunc', tLoa', tExtra', tAnex, tFonte, tInat, tPosVig', authInv, authsRev⟩

private def flushPendingAusencia (dataOpt : Option Nat) (st : CursorAusencia) : CursorAusencia :=
  match st with
  | ⟨_, _, _, _, [], _, _, _, _, _, _, _, _, _, _, _, _, _⟩ => st
  | ⟨nChars, nLines, lastNl, lineRev, pendRev, secao, enFound, vigFound, assFound,
     tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
    processarClausulaAusencia dataOpt
      ⟨nChars, nLines, lastNl, lineRev, [], secao, enFound, vigFound, assFound,
       tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
      pendRev.reverse

private def ehAbreviaturaAntesDePonto (revChars : List Char) : Bool :=
  let rec lerPalavraRev : List Char → List Char → List Char
    | [], acc => acc
    | c :: rest, acc =>
      if ehLetraCred c then lerPalavraRev rest (charAsciiMinuscula c :: acc)
      else acc
  let w := lerPalavraRev revChars []
  match w with
  | [_] => true
  | ['a', 'r', 't'] | ['a', 'r', 't', 'e'] | ['n', 'r'] | ['n', 'o']
  | ['f', 'l'] | ['f', 'l', 's'] | ['f', 'i', 's']
  | ['i', 'n', 'c'] | ['p', 'a', 'r'] | ['s', 'r'] | ['d', 'r']
  | ['p', 'r', 'o', 'f'] | ['a', 'v'] | ['t', 'e', 'l'] | ['o', 'b', 's'] => true
  | _ => false

private def linhaIniciaNovaClausulaAusencia (linha : List Char) : Bool :=
  let trimmed := apararEspacosHorizCred linha
  if trimmed.isEmpty then false
  else if classificarCabecalhoLinha trimmed != .outro then true
  else
    let ts := tokenizarCharsAus (trimmed.take 64)
    match ts with
    | .sym '§' :: _ => true
    | _ =>
      existeEmAusToks (fun
        | .kw .esta :: .kw .lei :: .kw .entra :: .kw .em :: .kw .vigor :: _
        | .kw .esta :: .kw .lei :: .kw .vigora :: .kw .a :: .kw .partir :: _ => true
        | _ => false) (ts.take 12) ||
      existeEmAusToks (fun
        | .kw .gabinete :: .kw .de :: _
        | .kw .paco :: .kw .municipal :: _
        | .kw .sala :: .kw .de :: .kw .sessoes :: _ => true
        | _ => false) (ts.take 6)

private def alimentarCharsNaLinhaAusencia
    (dataOpt : Option Nat) (st : CursorAusencia) (cs : List Char) : CursorAusencia :=
  let rec go (pendRev : List Char) (cur : CursorAusencia) : List Char → CursorAusencia
    | [] =>
      match cur with
      | ⟨nChars, nLines, lastNl, lineRev, _, secao, enFound, vigFound, assFound,
         tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
        ⟨nChars, nLines, lastNl, lineRev, pendRev, secao, enFound, vigFound, assFound,
         tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
    | c :: rest =>
      let pend1 := c :: pendRev
      if c == ':' && cur.secao == .preambulo then
        let curFlushed :=
          match cur with
          | ⟨nChars, nLines, lastNl, lineRev, _, secao, enFound, vigFound, assFound,
             tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
            processarClausulaAusencia dataOpt
              ⟨nChars, nLines, lastNl, lineRev, [], secao, enFound, vigFound, assFound,
               tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
              pend1.reverse
        go [] curFlushed rest
      else if c == '.' then
        let fimPalavra := match rest with
          | [] => true
          | nxt :: _ => ehEspacoHorizCred nxt
        if fimPalavra && !ehAbreviaturaAntesDePonto pendRev then
          let curFlushed :=
            match cur with
            | ⟨nChars, nLines, lastNl, lineRev, _, secao, enFound, vigFound, assFound,
               tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
              processarClausulaAusencia dataOpt
                ⟨nChars, nLines, lastNl, lineRev, [], secao, enFound, vigFound, assFound,
                 tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
                pend1.reverse
          go [] curFlushed rest
        else
          go pend1 cur rest
      else
        go pend1 cur rest
  go st.pendingClauseRev st cs

private def processarLinhaAusencia
    (dataOpt : Option Nat) (st : CursorAusencia) (rawLine : List Char) : CursorAusencia :=
  let cleanLine := match rawLine.reverse with
    | '\r' :: rest => rest.reverse
    | _ => rawLine
  let trimmed := apararEspacosHorizCred cleanLine
  if trimmed.isEmpty then
    if st.secao == .posVigencia then
      flushPendingAusencia dataOpt st
    else
      st
  else
    let st0 :=
      if linhaIniciaNovaClausulaAusencia trimmed then
        flushPendingAusencia dataOpt st
      else
        st
    match st0 with
    | ⟨nChars, nLines, lastNl, lineRev, pendRev, secao, enFound, vigFound, assFound,
       tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
      let pendAdj :=
        match pendRev, trimmed with
        | '-' :: prev :: revHead, c2 :: _ =>
          if ehLetraCred prev && ehLetraCred c2 then
            prev :: revHead
          else
            ' ' :: pendRev
        | [], _ => []
        | _, _ => ' ' :: pendRev
      alimentarCharsNaLinhaAusencia dataOpt
        ⟨nChars, nLines, lastNl, lineRev, pendAdj, secao, enFound, vigFound, assFound,
         tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
        trimmed

/-- Escaneia uma parte (`String`) do snapshot textual completo sem realocar `CursorAusencia`
    a cada caractere, preservando invariância à fronteira dos chunks (`trechoPartes`). -/
def escanearParteAusencia
    (dataOpt : Option Nat) (st : CursorAusencia) (p : String) : CursorAusencia :=
  let rec go (cs : List Char) (nChars nLines : Nat) (lastNl : Bool)
      (lineRev : List Char) (cur : CursorAusencia) : CursorAusencia :=
    match cs with
    | [] =>
      match cur with
      | ⟨_, _, _, _, pendRev, secao, enFound, vigFound, assFound,
         tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
        ⟨nChars, nLines, lastNl, lineRev, pendRev, secao, enFound, vigFound, assFound,
         tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
    | c :: rest =>
      if c == '\n' then
        let cur1 :=
          match cur with
          | ⟨_, _, _, _, pendRev, secao, enFound, vigFound, assFound,
             tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩ =>
            processarLinhaAusencia dataOpt
              ⟨nChars + 1, nLines + 1, true, [], pendRev, secao, enFound, vigFound, assFound,
               tTrunc, tLoa, tExtra, tAnex, tFonte, tInat, tPosVig, authInv, authsRev⟩
              lineRev.reverse
        go rest (nChars + 1) (nLines + 1) true [] cur1
      else
        go rest (nChars + 1) nLines false (c :: lineRev) cur
  go (BrLaw.Texto.stringToChars p) st.charCount st.newlineCount st.lastCharWasNewline st.curLineRev st

/-- Escaneia sequencialmente todas as partes de `evNorma`. -/
def escanearPartesAusencia
    (dataOpt : Option Nat) (st : CursorAusencia) : List String → CursorAusencia
  | [] => st
  | p :: ps => escanearPartesAusencia dataOpt (escanearParteAusencia dataOpt st p) ps

/-- Finaliza eventual linha e cláusula pendentes ao fim do snapshot completo. -/
def finalizarCursorAusencia (dataOpt : Option Nat) (st : CursorAusencia) : CursorAusencia :=
  let st1 :=
    if st.curLineRev.isEmpty then st
    else processarLinhaAusencia dataOpt { st with curLineRev := [] } st.curLineRev.reverse
  flushPendingAusencia dataOpt st1

/-- Valida no kernel o estado final do scan integral frente aos metadados do snapshot e
    à observação declarada `obs`. -/
def validarFinalAusencia
    (evNorma : FonteTrecho) (data : Nat)
    (obs : ObservacaoCreditoAusencia) (stRaw : CursorAusencia) : Bool :=
  let st := finalizarCursorAusencia (some data) stRaw
  let expectedLinhaFim := if st.lastCharWasNewline then st.newlineCount else st.newlineCount + 1
  if st.charCount == 0 ||
     evNorma.fim != st.charCount ||
     evNorma.linhaFim != expectedLinhaFim ||
     !st.enactingFound ||
     !st.vigenciaFound ||
     !st.assinaturaFound ||
     st.secao != .posVigencia ||
     st.temTruncamento ||
     st.temLoaNoTexto ||
     st.temExtraordinario ||
     st.temAnexoNoOperativo ||
     st.temFonteNoOperativo ||
     st.temInativoOuAspasNoOperativo ||
     st.temClausulaPosVigencia ||
     st.authInvalida then
    false
  else
    match st.authsRev with
    | [auth] =>
      match obs, auth.teto with
      | .fonteAusenteComTeto mObs tObs, .monetario mAuth tAuth =>
        mObs == mAuth && tObs == tAuth && 0 < tObs
      | .fonteAusenteTetoIndefinido, .indefinidoFormula => true
      | .fonteETetoAusentes, .ausenteConfirmado => true
      | _, _ => false
    | _ => false

/-- Verifica no kernel a ausência fechada de modalidade de fonte de recursos do art. 43 /
    dotação orçamentária / custeio / transferência (e opcionalmente de teto) sobre o snapshot
    completo (`credito_norma_completa`) de uma Lei Ordinária (`tipo_sigla = "LO"`) pós-CF/88,
    rejeitando qualquer outra cláusula operativa que mencione `crédito`. -/
def checkCreditoAdicionalAusencia
    (cat : EvidenciaCatalogo) (evEmenta evNorma : FonteTrecho)
    (obs : ObservacaoCreditoAusencia) : Bool :=
  match checkCreditoAusenciaPrecondicoes cat evEmenta evNorma obs with
  | none => false
  | some data =>
    match evNorma.partesTexto with
    | none => false
    | some partes =>
      let stFinal := escanearPartesAusencia (some data) cursorAusenciaInicial partes
      validarFinalAusencia evNorma data obs stFinal

/-- Evidência verificada pelo kernel para ausência fechada de
    `credito_adicional_sem_fonte_ou_ilimitado` (Wave 3 / Issue 7). -/
def CreditoAdicionalAusenciaExtraidoConfere
    (cat : EvidenciaCatalogo) (evEmenta evNorma : FonteTrecho)
    (obs : ObservacaoCreditoAusencia) : Prop :=
  checkCreditoAdicionalAusencia cat evEmenta evNorma obs = true

instance (cat : EvidenciaCatalogo) (evEmenta evNorma : FonteTrecho)
    (obs : ObservacaoCreditoAusencia) :
    Decidable (CreditoAdicionalAusenciaExtraidoConfere cat evEmenta evNorma obs) :=
  inferInstanceAs
    (Decidable (checkCreditoAdicionalAusencia cat evEmenta evNorma obs = true))

theorem escanearPartesAusencia_nil (dataOpt : Option Nat) (st : CursorAusencia) :
    escanearPartesAusencia dataOpt st [] = st ∧
    ([] : List String).all (fun p => !p.isEmpty) = true :=
  ⟨rfl, rfl⟩

theorem escanearPartesAusencia_cons
    {dataOpt : Option Nat} {st st1 stFinal : CursorAusencia}
    {p : String} {ps : List String}
    (hHead : escanearParteAusencia dataOpt st p = st1)
    (hNonEmpty : (!p.isEmpty) = true)
    (hTail : escanearPartesAusencia dataOpt st1 ps = stFinal ∧
             ps.all (fun q => !q.isEmpty) = true) :
    escanearPartesAusencia dataOpt st (p :: ps) = stFinal ∧
    (p :: ps).all (fun q => !q.isEmpty) = true := by
  refine ⟨?_, ?_⟩
  · simp [escanearPartesAusencia, hHead, hTail.1]
  · simp [List.all, hNonEmpty, hTail.2]

/-- Composição por chunks (`trechoPartes`) para snapshots completos, permitindo que cada bloco
    seja reduzido em um passo independente por `decide +kernel`. -/
theorem creditoAdicionalAusencia_of_partes
    {cat : EvidenciaCatalogo} {evEmenta evNorma : FonteTrecho}
    {obs : ObservacaoCreditoAusencia} {data : Nat} {ps : List String}
    {stFinal : CursorAusencia}
    (hcat : checkCreditoAusenciaPrecondicoes cat evEmenta evNorma obs = some data)
    (hExato : evNorma.trechoExato = "")
    (hPartes : evNorma.trechoPartes = ps)
    (hNonEmpty : ps.isEmpty = false)
    (hScan : escanearPartesAusencia (some data) cursorAusenciaInicial ps = stFinal ∧
             ps.all (fun q => !q.isEmpty) = true)
    (hFinal : validarFinalAusencia evNorma data obs stFinal = true) :
    CreditoAdicionalAusenciaExtraidoConfere cat evEmenta evNorma obs := by
  unfold CreditoAdicionalAusenciaExtraidoConfere checkCreditoAdicionalAusencia
  have hPt : evNorma.partesTexto = some ps := by
    unfold FonteTrecho.partesTexto
    simp [hExato, hPartes, hNonEmpty, hScan.2]
  simp [hcat, hPt, hScan.1, hFinal]

/-- Toda observação de ausência verificada no kernel implica `BrLaw.Regras.creditoIlegal`
    para qualquer `tetoIndefinido : Option Nat`, sem projetar teto por fórmula como ausente. -/
theorem creditoAdicionalAusencia_implies_creditoIlegal
    {cat : EvidenciaCatalogo} {evEmenta evNorma : FonteTrecho}
    {obs : ObservacaoCreditoAusencia}
    (tetoIndefinido : Option Nat)
    (_h : CreditoAdicionalAusenciaExtraidoConfere cat evEmenta evNorma obs) :
    BrLaw.Regras.creditoIlegal (obs.paraRegraComTeto tetoIndefinido) := by
  cases obs with
  | fonteAusenteComTeto _ _ =>
    exact ⟨rfl, rfl, Or.inr trivial⟩
  | fonteAusenteTetoIndefinido =>
    cases tetoIndefinido with
    | none => exact ⟨rfl, rfl, Or.inl rfl⟩
    | some _ => exact ⟨rfl, rfl, Or.inr trivial⟩
  | fonteETetoAusentes =>
    exact ⟨rfl, rfl, Or.inl rfl⟩

/-! ### Exemplos positivos e contraexemplos adversariais (Wave 3 / Issue 7) -/

private def exNormaCompleta (sid : Nat) (num : String) (s : String) : FonteTrecho :=
  let cs := BrLaw.Texto.stringToChars s
  let nls := cs.foldl (fun acc c => if c == '\n' then acc + 1 else acc) 0
  let endsNl := match cs.reverse with | '\n' :: _ => true | _ => false
  let lFim := if endsNl then nls else nls + 1
  { papel := "credito_norma_completa", tipoFonte := .textoExtraido,
    urn := "urn:lex:br:lo:" ++ num, sourceId := sid,
    snapshot := "txt/" ++ toString sid ++ ".txt", sha256 := "t",
    trechoExato := s, inicio := 0, fim := cs.length, linhaInicio := 1, linhaFim := lFim }

private def exNormaCompletaPartes (sid : Nat) (num : String) (ps : List String) : FonteTrecho :=
  let (len, nls, endsNl) := ps.foldl (fun (accLen, accNls, accEndsNl) p =>
    let cs := BrLaw.Texto.stringToChars p
    let pNls := cs.foldl (fun a c => if c == '\n' then a + 1 else a) 0
    let pEnds := match cs.reverse with | '\n' :: _ => true | _ :: _ => false | [] => accEndsNl
    (accLen + cs.length, accNls + pNls, pEnds)) (0, 0, false)
  let lFim := if endsNl then nls else nls + 1
  { papel := "credito_norma_completa", tipoFonte := .textoExtraido,
    urn := "urn:lex:br:lo:" ++ num, sourceId := sid,
    snapshot := "txt/" ++ toString sid ++ ".txt", sha256 := "t",
    trechoExato := "", trechoPartes := ps, inicio := 0, fim := len,
    linhaInicio := 1, linhaFim := lFim }

-- Positivo 1 (Issue 7): fonte ausente com teto em R$, alínea `"a"`, `anexando`, `mediante Decreto`
-- e split de chunks no meio de palavra e valor monetário (padrão LO 3055/1996)
private def ex3055P1 : String :=
  "LEI Nº 3.055, DE 18 DE JULHO DE 1996.\nA Câmara aprovou e eu Prefeito Municipal, sanciono a seguinte LEI:\n"

private def ex3055P2 : String :=
  "Art. 1º Fica instituído o programa, mediante Decreto, conforme alínea \"a\", anexando comprovante.\nEE Para atender o programa, fica o Executivo Municipal auto"

private def ex3055P3 : String :=
  "rizado a abrir no Orçamento Geral do Município um crédito adicional especial no valor de até R$ 30."

private def ex3055P4 : String :=
  "000,00 (trinta mil reais).\nE Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito Municipal, em 18 de julho de 1996.\nPrefeito Municipal\n"

example : CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 14480 "LO" "3055" 1996 "1996-07-18")
    (exCredEmenta 14480 "3055" "Institui programa de incentivo e abre crédito adicional especial.")
    (exNormaCompletaPartes 14480 "3055" [ex3055P1, ex3055P2, ex3055P3, ex3055P4])
    (.fonteAusenteComTeto .brl 3000000) := by decide +kernel

-- Positivo 2 (Issue 7): fonte ausente com teto por fórmula de custo (padrão LO 2021/1989)
private def ex2021Partes : List String :=
  [ "LEI Nº 2.021, DE 13 DE JULHO DE 1989.\nA Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
  , "Art. 1º Fica o Executivo autorizado a executar os serviços.\nArt. 3º Fica o Executivo Municipal autorizado a abrir no Orçamento Geral do Município "
  , "um credito adicional especial no valor total dos custos para a execução dos serviços mencionados no Artigo 1º desta Lei.\n"
  , "Art. 4º Esta Lei entrará em vigor na data de sua publicação.\nGabinete do Prefeito Municipal, em 13 de julho de 1989.\nPrefeito Municipal\n"
  ]

example : CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 13031 "LO" "2021" 1989 "1989-07-13")
    (exCredEmenta 13031 "2021" "Autoriza execução de serviços e abertura de crédito adicional especial.")
    (exNormaCompletaPartes 13031 "2021" ex2021Partes)
    .fonteAusenteTetoIndefinido := by decide +kernel

-- Positivo 3 (Issue 7): fonte e teto ausentes com multa em VR em cláusula separada e revogação no cabeçalho (padrão LO 3808/2007)
private def ex3808Partes : List String :=
  [ "LEI Nº 3.808, DE 26 DE OUTUBRO DE 2007.\n(Revogada pela Lei nº 4830/2016)\nO Presidente da Câmara promulga a seguinte Lei:\n"
  , "Art. 1º Regula eventos.\nII - Multa de 05 (cinco) unidades de Valor de Referência (VR) do Município.\n"
  , "Para atender a possíveis despesas decorrentes com a execução desta Lei, fica o\nPoder Público Municipal autorizado a abrir crédito adicional especial no orçamento vigente.\n"
  , "ESA Esta Lei entra em vigor na data de sua publicação.\nGABINETE DO PRESIDENTE, em 26 de outubro de 2007.\nPresidente\n"
  ]

example : CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre realização de eventos.")
    (exNormaCompletaPartes 15850 "3808" ex3808Partes)
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A1: teto por fórmula de custo rejeitado para `fonteETetoAusentes`
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 13031 "LO" "2021" 1989 "1989-07-13")
    (exCredEmenta 13031 "2021" "Autoriza serviços e crédito.")
    (exNormaCompletaPartes 13031 "2021" ex2021Partes)
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A2: ausência de fórmula de promulgação é rejeitada
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Art. 1º Fica o Executivo autorizado a abrir crédito adicional especial.\nEsta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A3: anexo referenciado no corpo operativo (padrão LO 4351/2011) é rejeitado
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 1300 "LO" "4351" 2011 "2011-08-20")
    (exCredEmenta 1300 "4351" "Institui plano de cargos.")
    (exNormaCompleta 1300 "4351"
      "Sanciono a seguinte Lei:\nArt. 1º Conforme Anexo I desta Lei.\nArt. 2º Fica o Executivo autorizado a abrir crédito adicional especial.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A4: texto truncado (`Segue Fls.`) ou sem fechamento de vigência é rejeitado
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial.\nSegue Fls. 02\nEsta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A5: fonte tardia (`arrecadação a maior`, `superávit`, ou receita de multas) é rejeitada
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial.\nArt. 2º O crédito será coberto com recursos provenientes de multas.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A6: negação quebrada entre linhas (`não\nfica autorizado`) é rejeitada
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º O Poder Executivo não\nfica autorizado a abrir crédito adicional especial.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A7: moeda malformada (`R$ 30.000,0`) na autorização nunca cai em teto ausente
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 14480 "LO" "3055" 1996 "1996-07-18")
    (exCredEmenta 14480 "3055" "Abre crédito.")
    (exNormaCompleta 14480 "3055"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial no valor de R$ 30.000,0.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A8: teto em índice (VR) ou limite da LOA na autorização é rejeitado
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial até 10 unidades de Valor de Referência (VR).\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A9: norma pré-CF/88 (`1988-10-04`) é rejeitada pelo gate temporal
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 13030 "LO" "1900" 1988 "1988-10-04")
    (exCredEmenta 13030 "1900" "Dispõe sobre eventos.")
    (exNormaCompletaPartes 13030 "1900" ex3808Partes)
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A10: cláusula operativa pós-vigência é rejeitada
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\nArt. 3º O crédito corre por superávit financeiro.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A11: teto em artigo operativo separado referenciando o crédito é rejeitado
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial.\nArt. 2º O limite do crédito autorizado no artigo anterior é de R$ 1.000,00.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A12a: custeio/transferência em cláusula de crédito é rejeitado
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial.\nArt. 2º O crédito será custeado pela transferência da União.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A12b: custeio/transferência em cláusula operativa sem repetir `crédito` é rejeitado
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "LO" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompleta 15850 "3808"
      "Sanciono a seguinte Lei:\nArt. 1º Fica o Executivo autorizado a abrir crédito adicional especial.\nArt. 2º As despesas serão custeadas pela transferência da União.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito.\nPrefeito Municipal\n")
    .fonteETetoAusentes := by decide +kernel

-- Contraexemplo A13: norma não-LO (`DEC`) é rejeitada pelo gate de catálogo
example : ¬ CreditoAdicionalAusenciaExtraidoConfere
    (exCredCat 15850 "DEC" "3808" 2007 "2007-10-26")
    (exCredEmenta 15850 "3808" "Dispõe sobre eventos.")
    (exNormaCompletaPartes 15850 "3808" ex3808Partes)
    .fonteETetoAusentes := by decide +kernel

end BrLaw.Evidencia
