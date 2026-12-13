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

end BrLaw.Evidencia
