"""Parser pass for additional budget credits and coverage verification (CF/88 art. 167 / Lei 4.320)."""

from __future__ import annotations

import re
from dataclasses import dataclass, replace
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from scripts.parse_norma import ParsedCreditoLegal, TextSpan

RE_COV_ART_REF_GROUP = re.compile(
    r"\bart(?:igo)?s?\.?\s*(\d+(?:\s*(?:º|°|o)?\s*(?:,|e)\s*\d+)*)",
    re.IGNORECASE,
)

_CRED_CHAR_FOLD: dict[str, str] = {
    **dict.fromkeys("AÁÀÂÃÄáàâãä", "a"),
    "B": "b",
    **dict.fromkeys("CÇç", "c"),
    "D": "d",
    **dict.fromkeys("EÉÈÊËéèêë", "e"),
    "F": "f",
    "G": "g",
    "H": "h",
    **dict.fromkeys("IÍÌÎÏíìîï", "i"),
    "J": "j",
    "K": "k",
    "L": "l",
    "M": "m",
    "N": "n",
    **dict.fromkeys("OÓÒÔÕÖóòôõö", "o"),
    "P": "p",
    "Q": "q",
    "R": "r",
    "S": "s",
    "T": "t",
    **dict.fromkeys("UÚÙÛÜúùûü", "u"),
    "V": "v",
    "W": "w",
    "X": "x",
    "Y": "y",
    "Z": "z",
}

_RE_TRAILING_VERIFIED_STOP = re.compile(
    r"(?:\(\s*segue\b|gabinete\s+do\s+(?:prefeito|presidente)|esta\s+lei\s+entr(?:a|ar[áa])\s+em\s+vig|apt\.?\s*\d)",
    re.IGNORECASE,
)


def _fold_char_cred(c: str) -> str:
    return _CRED_CHAR_FOLD.get(c, c)


def _is_letter_cred(c: str) -> bool:
    f = _fold_char_cred(c)
    return "a" <= f <= "z"


def _is_digit_ascii(c: str) -> bool:
    return "0" <= c <= "9"


def _is_alnum_cred(c: str) -> bool:
    return _is_letter_cred(c) or _is_digit_ascii(c)


def _is_horiz_space_cred(c: str) -> bool:
    return c in (" ", "\t", "\r", "\u00a0")


def _strip_horiz_cred(s: str) -> str:
    return s.strip(" \t\r\u00a0")


def _tokenize_cred_chars(s: str) -> list[tuple[str, str]]:
    """Tokenize identically to `BrLaw.Evidencia.tokenizarCharsMulta`."""
    toks: list[tuple[str, str]] = []
    mode = "idle"
    buf: list[str] = []

    def _flush() -> None:
        nonlocal mode, buf
        if mode == "word":
            toks.append(("word", "".join(buf)))
        elif mode == "num":
            toks.append(("num", "".join(buf)))
        elif mode == "num_dot":
            toks.append(("num", "".join(buf)))
            toks.append(("sym", "."))
        mode = "idle"
        buf = []

    for c in s:
        folded = _fold_char_cred(c)
        is_space = c in (" ", "\t", "\n", "\r", "\u00a0")
        is_digit = "0" <= c <= "9"
        is_letter = "a" <= folded <= "z"
        if mode == "num_dot":
            if is_digit:
                buf.append(".")
                buf.append(c)
                mode = "num"
                continue
            _flush()
        elif mode == "num":
            if is_digit:
                buf.append(c)
                continue
            if c == ".":
                mode = "num_dot"
                continue
            _flush()
        elif mode == "word":
            if is_letter:
                buf.append(folded)
                continue
            _flush()

        if is_space:
            continue
        if is_digit:
            mode = "num"
            buf = [c]
        elif is_letter:
            mode = "word"
            buf = [folded]
        else:
            toks.append(("sym", c))
    _flush()
    return toks


def _split_lines_cred(s: str) -> list[str]:
    return [ln[:-1] if ln.endswith("\r") else ln for ln in s.split("\n")]


def _deshifenizar_linhas_cred(linhas: list[str]) -> list[str]:
    out: list[str] = []
    i = 0
    while i < len(linhas):
        cur = linhas[i]
        while i + 1 < len(linhas):
            a_trim = cur.rstrip(" \t\r\u00a0")
            b_trim = linhas[i + 1].lstrip(" \t\r\u00a0")
            if (
                len(a_trim) >= 2
                and a_trim[-1] == "-"
                and _is_letter_cred(a_trim[-2])
                and b_trim
                and _is_letter_cred(b_trim[0])
                and b_trim[0] == b_trim[0].lower()
            ):
                cur = a_trim[:-1] + b_trim
                i += 1
            else:
                break
        out.append(cur)
        i += 1
    return out


def _tokenizar_linhas_cred(linhas: list[str]) -> list[tuple[str, str]]:
    return _tokenize_cred_chars(" ".join(_deshifenizar_linhas_cred(linhas)))


def _texto_eh_loa_ou_orcamento(s: str) -> bool:
    ts = _tokenize_cred_chars(s)
    if not ts:
        return True
    for i in range(len(ts)):
        t0 = ts[i]
        t1 = ts[i + 1] if i + 1 < len(ts) else None
        t2 = ts[i + 2] if i + 2 < len(ts) else None
        if t0 in (("word", "loa"), ("word", "ldo"), ("word", "ppa")):
            return True
        if (t0, t1) in (
            (("word", "lei"), ("word", "orcamentaria")),
            (("word", "orcamento"), ("word", "anual")),
            (("word", "orcamento"), ("word", "geral")),
            (("word", "diretrizes"), ("word", "orcamentarias")),
            (("word", "plano"), ("word", "plurianual")),
        ):
            return True
        if (t0, t1, t2) in (
            (("word", "estima"), ("word", "a"), ("word", "receita")),
            (("word", "fixa"), ("word", "a"), ("word", "despesa")),
        ):
            return True
    return False


def _decode_grouped_int_cred(raw_int: str, exige_agrupamento4: bool) -> int | None:
    if not raw_int:
        return None
    if "." in raw_int:
        parts = raw_int.split(".")
        if len(parts) < 2:
            return None
        if not (1 <= len(parts[0]) <= 3 and parts[0].isascii() and parts[0].isdigit()):
            return None
        for grp in parts[1:]:
            if not (len(grp) == 3 and grp.isascii() and grp.isdigit()):
                return None
        return int("".join(parts))
    if not (raw_int.isascii() and raw_int.isdigit()):
        return None
    if exige_agrupamento4 and len(raw_int) > 3:
        return None
    return int(raw_int)


def _decode_scaled_value_cred(num_str: str, obrigatorio2: bool) -> int | None:
    parts = num_str.split(",")
    if len(parts) == 1:
        if obrigatorio2:
            return None
        int_val = _decode_grouped_int_cred(parts[0], exige_agrupamento4=True)
        return None if int_val is None else int_val * 100
    if len(parts) == 2:
        int_val = _decode_grouped_int_cred(parts[0], exige_agrupamento4=True)
        frac = parts[1]
        if int_val is None or not (frac.isascii() and frac.isdigit()):
            return None
        if obrigatorio2:
            if len(frac) != 2:
                return None
            return int_val * 100 + int(frac)
        if len(frac) == 1:
            return int_val * 100 + int(frac) * 10
        if len(frac) == 2:
            return int_val * 100 + int(frac)
        return None
    return None


def _moeda_compativel_com_data(moeda: str, data_opt: int | None, centavos: int) -> bool:
    if data_opt is None:
        return False
    d = data_opt
    if moeda == "BRL":
        return d >= 19940701
    if moeda == "Cr$":
        in_era = (
            (19421101 <= d < 19670213)
            or (19700515 <= d < 19860228)
            or (19900316 <= d < 19930801)
        )
        no_centavos = 19840816 <= d < 19860228
        return in_era and not (no_centavos and centavos % 100 != 0)
    if moeda == "Cz$":
        return 19860228 <= d < 19890116
    if moeda == "NCz$":
        return 19890116 <= d < 19900316
    if moeda == "NCr$":
        return 19670213 <= d < 19700515
    if moeda == "CR$":
        return 19930801 <= d < 19940701
    return False


def _parentese_corrobora_cruzeiro(tail: str) -> bool:
    idx = 0
    limit = min(len(tail), 12)
    while idx < limit:
        c = tail[idx]
        if c == "(":
            break
        if c in (" ", "\t", "\n", "\r", "\u00a0", "-", ".", "|"):
            idx += 1
        else:
            return False
    else:
        return False
    close_idx = idx + 1
    end_limit = min(len(tail), close_idx + 180)
    while close_idx < end_limit:
        c = tail[close_idx]
        if c == ")":
            inner = tail[idx + 1 : close_idx]
            ts = _tokenize_cred_chars(inner)
            tem_cruz = any(
                t in (("word", "cruzeiro"), ("word", "cruzeiros")) for t in ts
            )
            tem_conc = any(
                t
                in (
                    ("word", "novo"),
                    ("word", "novos"),
                    ("word", "real"),
                    ("word", "reais"),
                    ("word", "cruzado"),
                    ("word", "cruzados"),
                    ("word", "ufm"),
                    ("word", "ufir"),
                    ("sym", "%"),
                )
                for t in ts
            ) or any(
                ts[k : k + 2] == [("word", "por"), ("word", "cento")]
                for k in range(len(ts) - 1)
            )
            return tem_cruz and not tem_conc
        if c == "(":
            return False
        close_idx += 1
    return False


def _cauda_monetaria_proibida(tail: str) -> bool:
    if not tail:
        return False
    c0 = tail[0]
    if _is_alnum_cred(c0) or c0 in ("%", ","):
        return True
    ts = _tokenize_cred_chars(tail[:32])
    if not ts:
        return False
    if ts[0] == ("sym", "%"):
        return True
    if ts[:2] in (
        [("word", "por"), ("word", "cento")],
        [("word", "salario"), ("word", "minimo")],
        [("word", "salarios"), ("word", "minimos")],
    ):
        return True
    if ts[0][0] == "word" and ts[0][1] in (
        "mil",
        "milhao",
        "milhoes",
        "bilhao",
        "bilhoes",
        "ufm",
        "ufir",
        "btn",
        "sm",
    ):
        return True
    return False


def _ler_literal_monetario(s: str, pos: int) -> tuple[int, int] | None:
    n = len(s)
    while pos < n and _is_horiz_space_cred(s[pos]):
        pos += 1
    start = pos
    while pos < n and (_is_digit_ascii(s[pos]) or s[pos] in (".", ",")):
        pos += 1
    raw = s[start:pos]
    if len(raw) >= 4 and raw[-1] == "." and raw[-4] == "," and raw[-3:-1].isdigit():
        raw = raw[:-1]
        pos -= 1
    if not raw:
        return None
    val = _decode_scaled_value_cred(raw, obrigatorio2="," in raw)
    if val is None or val == 0 or _cauda_monetaria_proibida(s[pos:]):
        return None
    return val, pos


def _escanear_valores_monetarios_cred(
    s: str, data_opt: int | None
) -> list[tuple[str, int]] | None:
    """Mirror `BrLaw.Evidencia.escanearValoresMonetarios` (fail-closed)."""
    out: list[tuple[str, int]] = []
    i = 0
    n = len(s)
    prev_alnum = False
    while i < n:
        c = s[i]
        if c == "R" and i + 1 < n and s[i + 1] == "$":
            if prev_alnum:
                i += 1
                prev_alnum = True
                continue
            parsed = _ler_literal_monetario(s, i + 2)
            if parsed is None:
                return None
            v, nxt = parsed
            if not _moeda_compativel_com_data("BRL", data_opt, v):
                return None
            out.append(("BRL", v))
            i = nxt
            prev_alnum = False
            continue
        if c == "C" and not prev_alnum:
            if s.startswith("Cr$", i):
                parsed = _ler_literal_monetario(s, i + 3)
                if parsed is None:
                    return None
                v, nxt = parsed
                if not _moeda_compativel_com_data("Cr$", data_opt, v):
                    return None
                out.append(("Cr$", v))
                i = nxt
                prev_alnum = False
                continue
            if s.startswith("CR$", i):
                parsed = _ler_literal_monetario(s, i + 3)
                if parsed is None:
                    return None
                v, nxt = parsed
                if not _moeda_compativel_com_data("CR$", data_opt, v):
                    return None
                out.append(("CR$", v))
                i = nxt
                prev_alnum = False
                continue
            if s.startswith("Cz$", i):
                parsed = _ler_literal_monetario(s, i + 3)
                if parsed is None:
                    return None
                v, nxt = parsed
                if not _moeda_compativel_com_data("Cz$", data_opt, v):
                    return None
                out.append(("Cz$", v))
                i = nxt
                prev_alnum = False
                continue
            if i + 2 < n and s[i + 1] == "f" and _is_horiz_space_cred(s[i + 2]):
                j = i + 3
                while j < n and _is_horiz_space_cred(s[j]):
                    j += 1
                if j < n and _is_digit_ascii(s[j]):
                    parsed = _ler_literal_monetario(s, i + 3)
                    if parsed is None:
                        return None
                    v, nxt = parsed
                    if not (
                        _moeda_compativel_com_data("Cr$", data_opt, v)
                        and _parentese_corrobora_cruzeiro(s[nxt:])
                    ):
                        return None
                    out.append(("Cr$", v))
                    i = nxt
                    prev_alnum = False
                    continue
        if c == "N" and not prev_alnum:
            if s.startswith("NCz$", i):
                parsed = _ler_literal_monetario(s, i + 4)
                if parsed is None:
                    return None
                v, nxt = parsed
                if not _moeda_compativel_com_data("NCz$", data_opt, v):
                    return None
                out.append(("NCz$", v))
                i = nxt
                prev_alnum = False
                continue
            if s.startswith("NCr$", i):
                parsed = _ler_literal_monetario(s, i + 4)
                if parsed is None:
                    return None
                v, nxt = parsed
                if not _moeda_compativel_com_data("NCr$", data_opt, v):
                    return None
                out.append(("NCr$", v))
                i = nxt
                prev_alnum = False
                continue
        if c == "(" and s.startswith("(r$", i):
            parsed = _ler_literal_monetario(s, i + 3)
            if parsed is None:
                return None
            v, nxt = parsed
            if not (
                _moeda_compativel_com_data("Cr$", data_opt, v)
                and _parentese_corrobora_cruzeiro(s[nxt:])
            ):
                return None
            out.append(("Cr$", v))
            i = nxt
            prev_alnum = False
            continue
        if c == "$":
            return None
        prev_alnum = _is_alnum_cred(c)
        i += 1
    return out


def _pular_ordinal_multa(ts: list[tuple[str, str]]) -> list[tuple[str, str]]:
    if not ts:
        return ts
    if ts[0] in (("sym", "º"), ("sym", "°"), ("word", "o")):
        return ts[1:]
    return ts


def _prefixo_ocr_cabecalho_valido(pre: str) -> bool:
    if len(pre) > 12:
        return False
    for c in pre:
        if _is_digit_ascii(c) or c in ('"', "“", "”", "'", "‘", "’"):
            return False
    for kind, val in _tokenize_cred_chars(pre):
        if kind == "num":
            return False
        if kind == "word" and len(val) > 2:
            return False
    return True


def _eh_citacao_artigo_pos_cabecalho(ts: list[tuple[str, str]]) -> bool:
    if ts[:2] in (
        [("sym", ","), ("word", "inciso")],
        [("sym", ","), ("word", "paragrafo")],
        [("sym", ","), ("sym", "§")],
        [("word", "da"), ("word", "lei")],
        [("word", "desta"), ("word", "lei")],
        [("word", "do"), ("word", "decreto")],
    ):
        return True
    if ts[:3] == [("sym", ","), ("word", "da"), ("word", "lei")]:
        return True
    return False


def _tentar_cabecalho_aqui(rest: str) -> tuple[str, int] | None:
    ts = _tokenize_cred_chars(rest[:48])
    num_str: str | None = None
    after: list[tuple[str, str]] = []
    if len(ts) >= 2 and ts[0] == ("word", "artigo") and ts[1][0] == "num":
        num_str, after = ts[1][1], ts[2:]
    elif (
        len(ts) >= 3
        and ts[0] == ("word", "art")
        and ts[1] in (("sym", "."), ("sym", ","))
        and ts[2][0] == "num"
    ):
        num_str, after = ts[2][1], ts[3:]
    elif (
        len(ts) >= 2
        and ts[0] in (("word", "art"), ("word", "arte"))
        and ts[1][0] == "num"
    ):
        num_str, after = ts[1][1], ts[2:]
    elif len(ts) >= 2 and ts[0] == ("word", "paragrafo") and ts[1] == ("word", "unico"):
        rem = ts[2:]
        if rem and rem[0] in (
            ("word", "do"),
            ("word", "da"),
            ("word", "deste"),
            ("sym", ","),
        ):
            return None
        return ("paragrafo_unico", 0)
    if num_str is not None:
        if 1 <= len(num_str) <= 4 and num_str.isascii() and num_str.isdigit():
            n = int(num_str)
            if n > 0 and not _eh_citacao_artigo_pos_cabecalho(
                _pular_ordinal_multa(after)
            ):
                return ("artigo", n)
    return None


def _classify_credito_heading_line(linha: str) -> tuple[str, int]:
    """Mirror `BrLaw.Evidencia.classificarCabecalhoLinha`."""
    trimmed = _strip_horiz_cred(linha)
    for i, c in enumerate(trimmed):
        at_boundary = i == 0 or not _is_alnum_cred(trimmed[i - 1])
        cl = _fold_char_cred(c)
        if (
            at_boundary
            and cl in ("a", "p")
            and _prefixo_ocr_cabecalho_valido(trimmed[:i])
        ):
            cab = _tentar_cabecalho_aqui(trimmed[i:])
            if cab is not None:
                return cab
            if i >= 12:
                return ("outro", 0)
        elif i >= 12 or _is_digit_ascii(c):
            return ("outro", 0)
    return ("outro", 0)


def _linha_comeca_com_tabela_dotacao(linha: str) -> bool:
    ts = _tokenize_cred_chars(_strip_horiz_cred(linha)[:24])
    if len(ts) < 2 or ts[0][0] != "num":
        return False
    n1 = ts[0][1]
    if ts[1] in (("sym", "-"), ("sym", "–"), ("sym", "—")):
        return "." in n1
    if ts[1][0] == "word":
        return len(n1.split(".")) >= 3
    return False


def _classificar_codigo_dotacao_economica(num_str: str) -> str:
    parts = num_str.split(".")
    if len(parts) < 4:
        return "sem"
    p1, p2, p3, p4 = parts[0], parts[1], parts[2], parts[3]
    if len(p1) == 1 and p1 in ("3", "4") and len(p2) == 1 and p2.isdigit():
        g3_ok = len(p3) == 2 and p3.isascii() and p3.isdigit()
        g4_ok = len(p4) == 2 and p4.isascii() and p4.isdigit()
        rest_ok = all(
            len(g) in (2, 4) and g.isascii() and g.isdigit() for g in parts[4:]
        )
        if not (g3_ok and g4_ok and rest_ok):
            return "invalido"
        if p4 == "00":
            return "invalido"
        return "folha"
    return "sem"


def _status_dotacao_em_tokens(ts: list[tuple[str, str]]) -> str:
    acc = "sem"
    for kind, val in ts:
        if kind == "num":
            st = _classificar_codigo_dotacao_economica(val)
            if st == "invalido":
                return "invalido"
            if st == "folha":
                acc = "folha"
    return acc


def _clausula_tem_marcador_inativo(ts: list[tuple[str, str]]) -> bool:
    for i, tok in enumerate(ts):
        if tok in (
            ("word", "revogado"),
            ("word", "revogada"),
            ("word", "revogados"),
            ("word", "revogadas"),
            ("word", "vetado"),
            ("word", "vetada"),
            ("word", "suprimido"),
            ("word", "suprimida"),
            ("word", "anulado"),
            ("word", "anulada"),
        ):
            return True
        if ts[i : i + 2] == [("word", "sem"), ("word", "efeito")]:
            return True
        if ts[i : i + 2] in (
            [("word", "redacao"), ("word", "dada")],
            [("word", "nova"), ("word", "redacao")],
        ):
            return True
        if ts[i : i + 3] in (
            [("word", "passa"), ("word", "a"), ("word", "vigorar")],
            [("word", "passam"), ("word", "a"), ("word", "vigorar")],
        ):
            return True
    return False


def _tem_aspas_de_citacao(linhas: list[str]) -> bool:
    tem_reta = False
    tem_abre = False
    tem_fecha = False
    for ln in linhas:
        if '"' in ln:
            tem_reta = True
        if "“" in ln:
            tem_abre = True
        if "”" in ln:
            tem_fecha = True
    return tem_reta or (tem_abre and tem_fecha)


def _tem_marcador_inativo_ou_aspas(
    linhas: list[str], ts: list[tuple[str, str]]
) -> bool:
    return _clausula_tem_marcador_inativo(ts) or _tem_aspas_de_citacao(linhas)


def _tem_proibicao_ou_condicao_cred(ts: list[tuple[str, str]]) -> bool:
    for i, tok in enumerate(ts):
        if tok in (
            ("word", "vedado"),
            ("word", "vedada"),
            ("word", "vedados"),
            ("word", "vedadas"),
            ("word", "proibido"),
            ("word", "proibida"),
            ("word", "proibidos"),
            ("word", "proibidas"),
        ):
            return True
        if ts[i : i + 2] in (
            [("word", "nao"), ("word", "podera")],
            [("word", "nao"), ("word", "poderao")],
            [("word", "nao"), ("word", "fica")],
            [("word", "nao"), ("word", "ficam")],
            [("word", "nao"), ("word", "autorizado")],
            [("word", "nao"), ("word", "autorizada")],
            [("word", "nao"), ("word", "indicara")],
            [("word", "nao"), ("word", "servira")],
            [("word", "nao"), ("word", "servirao")],
            [("word", "nao"), ("word", "correra")],
            [("word", "nao"), ("word", "correrao")],
            [("word", "nao"), ("word", "abrir")],
            [("word", "somente"), ("word", "podera")],
            [("word", "so"), ("word", "podera")],
        ):
            return True
        if ts[i : i + 3] in (
            [("word", "depende"), ("word", "de"), ("word", "previa")],
            [("word", "sem"), ("word", "previa"), ("word", "autorizacao")],
        ):
            return True
    return False


def _tem_negacao_antes_de_credito(ts: list[tuple[str, str]]) -> bool:
    for kind, val in ts:
        if kind == "word" and val == "nao":
            return True
        if kind == "word" and val in ("credito", "creditos", "oredito", "eredito"):
            return False
    return False


def _tem_negacao_na_fonte(ts: list[tuple[str, str]]) -> bool:
    return _tem_proibicao_ou_condicao_cred(ts) or any(
        tok == ("word", "nao") for tok in ts
    )


def _tem_extraordinario_cred(ts: list[tuple[str, str]]) -> bool:
    for i, tok in enumerate(ts):
        if tok in (
            ("word", "extraordinario"),
            ("word", "extraordinaria"),
            ("word", "extraordinarios"),
            ("word", "extraordinarias"),
            ("word", "guerra"),
        ):
            return True
        if ts[i : i + 2] in (
            [("word", "calamidade"), ("word", "publica")],
            [("word", "comocao"), ("word", "interna")],
        ):
            return True
    return False


def _tem_limite_loa_na_autorizacao(ts: list[tuple[str, str]]) -> bool:
    for i, tok in enumerate(ts):
        if tok == ("sym", "%"):
            return True
        if ts[i : i + 2] in (
            [("word", "lei"), ("word", "orcamentaria")],
            [("word", "da"), ("word", "loa")],
            [("word", "despesa"), ("word", "fixada")],
            [("word", "orcamento"), ("word", "vigente")],
            [("word", "por"), ("word", "cento")],
        ):
            return True
    return False


def _casar_tipo_credito_em_tokens(ts: list[tuple[str, str]]) -> str | None:
    if (
        len(ts) >= 3
        and ts[0][0] == "word"
        and ts[1][0] == "word"
        and ts[2][0] == "word"
    ):
        w1, w2, w3 = ts[0][1], ts[1][1], ts[2][1]
        if w1 in ("credito", "creditos", "oredito", "eredito") and w2 in (
            "adicional",
            "adicionais",
        ):
            if w3 in ("especial", "especiais"):
                return "especial"
            if w3 in ("suplementar", "suplementares"):
                return "suplementar"
            return None
    if len(ts) >= 2 and ts[0][0] == "word" and ts[1][0] == "word":
        w1, w2 = ts[0][1], ts[1][1]
        if w1 in ("credito", "creditos"):
            if w2 in ("especial", "especiais"):
                return "especial"
            if w2 in ("suplementar", "suplementares"):
                return "suplementar"
    return None


def _encontrar_autorizacoes_credito(ts: list[tuple[str, str]]) -> list[str]:
    found: list[str] = []
    n = len(ts)

    def _find_cred(start: int, fuel: int) -> str | None:
        end = min(n, start + fuel)
        for k in range(start, end):
            tipo = _casar_tipo_credito_em_tokens(ts[k:])
            if tipo is not None:
                return tipo
        return None

    def _find_a_abrir(start: int, fuel: int) -> int | None:
        end = min(n, start + fuel)
        for k in range(start, end):
            if ts[k : k + 2] == [("word", "a"), ("word", "abrir")]:
                return k + 2
        return None

    i = 0
    while i < n:
        if ts[i] in (("word", "autorizado"), ("word", "autorizada")):
            after = _find_a_abrir(i + 1, 8)
            if after is not None:
                tipo = _find_cred(after, 18)
                if tipo is not None:
                    found.append(tipo)
        elif ts[i : i + 2] == [("word", "auto"), ("word", "rizado")]:
            after = _find_a_abrir(i + 2, 8)
            if after is not None:
                tipo = _find_cred(after, 18)
                if tipo is not None:
                    found.append(tipo)
        elif ts[i : i + 2] in (
            [("word", "fica"), ("word", "aberto")],
            [("word", "ficam"), ("word", "abertos")],
        ):
            tipo = _find_cred(i + 2, 10)
            if tipo is not None:
                found.append(tipo)
        i += 1
    return found


def _dividir_na_frase_credito(s: str) -> tuple[str, str] | None:
    for i, c in enumerate(s):
        at_boundary = i == 0 or not _is_alnum_cred(s[i - 1])
        cl = _fold_char_cred(c)
        if at_boundary and cl in ("c", "o", "e"):
            if (
                _casar_tipo_credito_em_tokens(_tokenize_cred_chars(s[i : i + 45]))
                is not None
            ):
                return s[:i], s[i:]
    return None


def _tem_referencia_valor_cruzado(ts: list[tuple[str, str]]) -> bool:
    for i in range(len(ts)):
        if ts[i : i + 2] in (
            [("word", "valor"), ("word", "mencionado")],
            [("word", "valor"), ("word", "acima")],
            [("word", "valor"), ("word", "referido")],
            [("word", "mesmo"), ("word", "valor")],
            [("word", "igual"), ("word", "valor")],
            [("word", "conforme"), ("word", "anexo")],
            [("word", "conforme"), ("word", "tabela")],
            [("word", "valor"), ("word", "constante")],
        ):
            return True
        if ts[i : i + 3] in (
            [("word", "valor"), ("word", "do"), ("word", "art")],
            [("word", "valor"), ("word", "do"), ("word", "artigo")],
        ):
            return True
    return False


def _linha_tem_decimal_sem_moeda(ts: list[tuple[str, str]]) -> bool:
    for i in range(len(ts) - 2):
        if (
            ts[i][0] == "num"
            and ts[i + 1] == ("sym", ",")
            and ts[i + 2][0] == "num"
            and len(ts[i + 2][1]) == 2
            and ts[i + 2][1].isascii()
            and ts[i + 2][1].isdigit()
        ):
            return True
    return False


def _somar_tabela_monetaria_cred(
    linhas: list[str],
    moeda_esperada: str,
    data_opt: int | None,
    exigir_codigo_folha: bool,
) -> int | None:
    folhas: list[int] = []
    total_opt: int | None = None
    tem_com_codigo = False
    tem_sem_codigo = False
    for ln in linhas:
        vals = _escanear_valores_monetarios_cred(ln, data_opt)
        if vals is None:
            return None
        if not vals:
            ts_empty = _tokenize_cred_chars(ln)
            if _status_dotacao_em_tokens(
                ts_empty
            ) == "folha" or _linha_tem_decimal_sem_moeda(ts_empty):
                return None
            continue
        if len(vals) != 1:
            return None
        m, v = vals[0]
        if m != moeda_esperada:
            return None
        ts = _tokenize_cred_chars(ln)
        if any(t == ("word", "subtotal") for t in ts):
            return None
        if any(t == ("word", "total") for t in ts):
            if total_opt is not None:
                return None
            total_opt = v
        else:
            if total_opt is not None:
                return None
            st = _status_dotacao_em_tokens(ts)
            if st == "invalido":
                return None
            if st == "folha":
                tem_com_codigo = True
            else:
                tem_sem_codigo = True
            folhas.append(v)
    if not folhas:
        return None
    if exigir_codigo_folha and tem_com_codigo and tem_sem_codigo:
        return None
    soma = sum(folhas)
    if soma <= 0:
        return None
    if total_opt is not None and total_opt != soma:
        return None
    return soma


def _pular_proprio_cabecalho_tokens(
    ts: list[tuple[str, str]],
) -> list[tuple[str, str]]:
    if len(ts) >= 2 and ts[0] == ("word", "artigo") and ts[1][0] == "num":
        return _pular_ordinal_multa(ts[2:])
    if (
        len(ts) >= 3
        and ts[0] == ("word", "art")
        and ts[1] in (("sym", "."), ("sym", ","))
        and ts[2][0] == "num"
    ):
        return _pular_ordinal_multa(ts[3:])
    if (
        len(ts) >= 2
        and ts[0] in (("word", "art"), ("word", "arte"))
        and ts[1][0] == "num"
    ):
        return _pular_ordinal_multa(ts[2:])
    if len(ts) >= 2 and ts[0] == ("word", "paragrafo") and ts[1] == ("word", "unico"):
        return ts[2:]
    for off in range(1, min(7, len(ts))):
        sub = ts[off:]
        if (
            len(sub) >= 2
            and sub[0] == ("word", "paragrafo")
            and sub[1] == ("word", "unico")
        ):
            return sub[2:]
        if len(sub) >= 2 and sub[0] == ("word", "artigo") and sub[1][0] == "num":
            return _pular_ordinal_multa(sub[2:])
        if (
            len(sub) >= 3
            and sub[0] == ("word", "art")
            and sub[1] == ("sym", ".")
            and sub[2][0] == "num"
        ):
            return _pular_ordinal_multa(sub[3:])
        if (
            len(sub) >= 2
            and sub[0] in (("word", "art"), ("word", "arte"))
            and sub[1][0] == "num"
        ):
            return _pular_ordinal_multa(sub[2:])
    return ts


def _referencias_artigo_internas(ts: list[tuple[str, str]]) -> list[int]:
    refs: list[int] = []
    n = len(ts)

    def _tail_eh_lei_externa(start: int) -> bool:
        end = min(n, start + 10)
        for k in range(start, end):
            if ts[k : k + 2] in (
                [("word", "da"), ("word", "lei")],
                [("word", "lei"), ("word", "federal")],
            ):
                return True
            if ts[k] in (("num", "4.320"), ("word", "constituicao")):
                return True
            if ts[k] == ("word", "4"):
                return False
        return False

    i = 0
    while i < n:
        num_str: str | None = None
        after_idx = i + 1
        if i + 1 < n and ts[i] == ("word", "artigo") and ts[i + 1][0] == "num":
            num_str, after_idx = ts[i + 1][1], i + 2
        elif (
            i + 2 < n
            and ts[i] == ("word", "art")
            and ts[i + 1] == ("sym", ".")
            and ts[i + 2][0] == "num"
        ):
            num_str, after_idx = ts[i + 2][1], i + 3
        elif i + 1 < n and ts[i] == ("word", "art") and ts[i + 1][0] == "num":
            num_str, after_idx = ts[i + 1][1], i + 2
        if num_str is not None:
            if not _tail_eh_lei_externa(after_idx):
                if 1 <= len(num_str) <= 4 and num_str.isascii() and num_str.isdigit():
                    refs.append(int(num_str))
            i = after_idx
        else:
            i += 1
    return refs


def _tem_referencia_artigo_anterior(ts: list[tuple[str, str]]) -> bool:
    for i in range(len(ts)):
        if ts[i : i + 2] in (
            [("word", "artigo"), ("word", "anterior")],
            [("word", "artigo"), ("word", "anteriore")],
            [("word", "art"), ("word", "anterior")],
        ):
            return True
        if ts[i : i + 3] in (
            [("word", "art"), ("sym", "."), ("word", "anterior")],
            [("word", "art"), ("sym", "."), ("word", "anteriore")],
        ):
            return True
    return False


def _tem_cobertura_conjunta_plural(ts: list[tuple[str, str]]) -> bool:
    for i in range(len(ts) - 1):
        if ts[i : i + 2] in (
            [("word", "dos"), ("word", "creditos")],
            [("word", "os"), ("word", "arts")],
            [("word", "nos"), ("word", "arts")],
            [("word", "dos"), ("word", "arts")],
            [("word", "os"), ("word", "artigos")],
            [("word", "nos"), ("word", "artigos")],
            [("word", "dos"), ("word", "artigos")],
        ):
            return True
    return False


def _validar_vinculo_adjacente_fonte(
    art_num: int,
    tipo_auth: str,
    cab_kind: str,
    sem_cab: list[tuple[str, str]],
) -> bool:
    if _tem_cobertura_conjunta_plural(sem_cab):
        return False
    tem_esp = any(k == "word" and w in ("especial", "especiais") for k, w in sem_cab)
    tem_sup = any(
        k == "word" and w in ("suplementar", "suplementares") for k, w in sem_cab
    )
    if tem_esp and tem_sup:
        return False
    if tipo_auth == "especial" and tem_sup:
        return False
    if tipo_auth == "suplementar" and tem_esp:
        return False
    refs = _referencias_artigo_internas(sem_cab)
    if cab_kind == "paragrafo_unico":
        return all(r == art_num for r in refs)
    if cab_kind == "artigo":
        if _tem_referencia_artigo_anterior(sem_cab):
            return all(r == art_num for r in refs)
        return bool(refs) and all(r == art_num for r in refs)
    return False


def _tem_frase_delegacao_decreto(ts: list[tuple[str, str]]) -> bool:
    verbos = {
        "indicara",
        "definira",
        "especificara",
        "estabelecera",
        "fixara",
        "determinara",
        "apontara",
    }
    preps = {"de", "por", "mediante", "em", "via"}
    objs = {
        "reducao",
        "anulacao",
        "dotacao",
        "dotacoes",
        "recursos",
        "fontes",
        "cobertura",
    }
    negado = 0
    n = len(ts)
    for i, (kind, val) in enumerate(ts):
        if kind == "word" and val in ("nao", "vedado", "proibido"):
            negado = 4
            continue
        if negado == 0 and kind == "word" and val in verbos:
            apos_dec: int | None = None
            for j in range(i + 1, min(n - 1, i + 9)):
                if (
                    ts[j][0] == "word"
                    and ts[j][1] in preps
                    and ts[j + 1] == ("word", "decreto")
                ):
                    apos_dec = j + 2
                    break
            if apos_dec is not None:
                for k in range(apos_dec, min(n, apos_dec + 8)):
                    if ts[k][0] == "word" and ts[k][1] in objs:
                        return True
        if negado > 0:
            negado -= 1
    return False


def _tem_frase_dotacao_generica(ts: list[tuple[str, str]]) -> bool:
    tem_gatilho = False
    tem_dotacao = False
    for i in range(len(ts)):
        if ts[i : i + 2] in (
            [("word", "recursos"), ("word", "para")],
            [("word", "cobertura"), ("word", "do")],
            [("word", "coberto"), ("word", "com")],
            [("word", "atendido"), ("word", "com")],
            [("word", "atendidos"), ("word", "com")],
            [("word", "advindos"), ("word", "de")],
            [("word", "advindo"), ("word", "de")],
            [("word", "oriundos"), ("word", "de")],
            [("word", "provenientes"), ("word", "de")],
        ) or ts[i : i + 3] in (
            [("word", "servira"), ("word", "de"), ("word", "recurso")],
            [("word", "servirao"), ("word", "de"), ("word", "recurso")],
            [("word", "servirao"), ("word", "de"), ("word", "recursos")],
            [("word", "correra"), ("word", "por"), ("word", "conta")],
            [("word", "correrao"), ("word", "por"), ("word", "conta")],
        ):
            tem_gatilho = True
        if ts[i : i + 2] in (
            [("word", "dotacao"), ("word", "orcamentaria")],
            [("word", "dotacoes"), ("word", "orcamentarias")],
            [("word", "dotacao"), ("word", "propria")],
            [("word", "dotacoes"), ("word", "proprias")],
            [("word", "dotacoes"), ("word", "da")],
            [("word", "dotacoes"), ("word", "do")],
            [("word", "dotacoes"), ("word", "de")],
            [("word", "dotacao"), ("word", "da")],
            [("word", "dotacao"), ("word", "do")],
            [("word", "dotacao"), ("word", "de")],
            [("word", "dotacoes"), ("word", "vigentes")],
            [("word", "dotacoes"), ("word", "consignadas")],
            [("word", "verbas"), ("word", "proprias")],
            [("word", "recursos"), ("word", "proprios")],
        ):
            tem_dotacao = True
    return tem_gatilho and tem_dotacao


def _tem_modalidade_art43(ts: list[tuple[str, str]]) -> tuple[bool, bool, bool, bool]:
    tem_anul = any(
        t in (("word", "anulacao"), ("word", "reducao")) for t in ts
    ) and any(
        t
        in (
            ("word", "dotacao"),
            ("word", "dotacoes"),
            ("word", "verba"),
            ("word", "verbas"),
        )
        for t in ts
    )
    tem_sup = any(
        ts[i : i + 2] == [("word", "superavit"), ("word", "financeiro")]
        for i in range(len(ts) - 1)
    )
    tem_exc = any(
        ts[i : i + 3] == [("word", "excesso"), ("word", "de"), ("word", "arrecadacao")]
        for i in range(len(ts) - 2)
    )
    tem_op = any(
        ts[i : i + 3]
        in (
            [("word", "operacao"), ("word", "de"), ("word", "credito")],
            [("word", "operacoes"), ("word", "de"), ("word", "credito")],
        )
        for i in range(len(ts) - 2)
    )
    return tem_anul, tem_sup, tem_exc, tem_op


def _tem_fonte_extra_nao_quantificada(ts: list[tuple[str, str]]) -> bool:
    for i, tok in enumerate(ts):
        if tok in (
            ("word", "complementado"),
            ("word", "remanescente"),
            ("word", "subtotal"),
        ):
            return True
        if ts[i : i + 2] in (
            [("word", "por"), ("word", "decreto")],
            [("word", "mediante"), ("word", "decreto")],
            [("word", "de"), ("word", "decreto")],
            [("word", "outras"), ("word", "fontes")],
            [("word", "outros"), ("word", "recursos")],
            [("word", "alem"), ("word", "de")],
            [("word", "alem"), ("word", "dos")],
            [("word", "alem"), ("word", "das")],
            [("word", "recursos"), ("word", "proprios")],
            [("word", "bem"), ("word", "como")],
        ):
            return True
        if ts[i : i + 3] in (
            [("word", "a"), ("word", "ser"), ("word", "definido")],
            [("word", "a"), ("word", "serem"), ("word", "definidos")],
        ):
            return True
    return False


def _tem_mencao_art43_ou_decreto_estrito(ts: list[tuple[str, str]]) -> bool:
    a, s, e, o = _tem_modalidade_art43(ts)
    if a or s or e or o:
        return True
    if any(
        t in (("word", "decreto"), ("word", "anulacao"), ("word", "reducao"))
        for t in ts
    ):
        return True
    for i in range(len(ts)):
        if ts[i] == ("num", "4.320"):
            return True
        if ts[i : i + 2] == [("word", "artigo"), ("num", "43")]:
            return True
        if ts[i : i + 3] == [("word", "art"), ("sym", "."), ("num", "43")]:
            return True
    return False


def decode_credito_positivo_strict(
    *,
    tipo_sigla: str,
    ementa: str,
    data_sancao_yyyymmdd: int | None,
    auth_text: str,
    fonte_text: str,
    auth_snapshot: str,
    auth_sha256: str,
    auth_inicio: int,
    auth_fim: int,
    fonte_snapshot: str,
    fonte_sha256: str,
    fonte_inicio: int,
    fonte_fim: int,
    expected_fonte: str,
    expected_teto_centavos: int | None,
    expected_cobertura_centavos: int | None,
) -> dict[str, object] | None:
    """Strict 1:1 Python mirror of `BrLaw.Evidencia.checkCreditoAdicionalPositivo`.

    Returns verified fields (`artigo`, `moeda`, `teto_centavos`, `cobertura_centavos`,
    `fonte`, `obs_kind`) or `None` when any fail-closed kernel requirement fails.
    """
    if tipo_sigla == "LOM" or _texto_eh_loa_ou_orcamento(ementa):
        return None
    if not auth_sha256 or not fonte_sha256:
        return None
    if auth_snapshot != fonte_snapshot or auth_sha256 != fonte_sha256:
        return None
    if not (
        auth_inicio < auth_fim
        and auth_fim == fonte_inicio
        and fonte_inicio < fonte_fim
        and len(auth_text) == auth_fim - auth_inicio
        and len(fonte_text) == fonte_fim - fonte_inicio
    ):
        return None

    auth_lines = [ln for ln in _split_lines_cred(auth_text) if _strip_horiz_cred(ln)]
    if not auth_lines:
        return None
    cab_auth_kind, art_num = _classify_credito_heading_line(auth_lines[0])
    if cab_auth_kind != "artigo" or art_num <= 0:
        return None
    if any(_classify_credito_heading_line(ln)[0] != "outro" for ln in auth_lines[1:]):
        return None

    caput_lines: list[str] = []
    tabela_lines: list[str] = []
    for idx_ln, ln in enumerate(auth_lines):
        if idx_ln > 0 and _linha_comeca_com_tabela_dotacao(ln):
            tabela_lines = auth_lines[idx_ln:]
            break
        caput_lines.append(ln)

    caput_toks = _tokenizar_linhas_cred(caput_lines)
    if (
        _tem_marcador_inativo_ou_aspas(auth_lines, caput_toks)
        or _tem_proibicao_ou_condicao_cred(caput_toks)
        or _tem_negacao_antes_de_credito(caput_toks)
        or _tem_extraordinario_cred(caput_toks)
        or _tem_limite_loa_na_autorizacao(caput_toks)
    ):
        return None
    tem_esp = any(k == "word" and w in ("especial", "especiais") for k, w in caput_toks)
    tem_sup = any(
        k == "word" and w in ("suplementar", "suplementares") for k, w in caput_toks
    )
    if tem_esp and tem_sup:
        return None
    auths = _encontrar_autorizacoes_credito(caput_toks)
    if len(auths) != 1:
        return None
    tipo_auth = auths[0]

    caput_joined = " ".join(_deshifenizar_linhas_cred(caput_lines))
    split_cred = _dividir_na_frase_credito(caput_joined)
    if split_cred is None:
        return None
    antes_cred, a_partir_cred = split_cred
    vals_antes = _escanear_valores_monetarios_cred(antes_cred, data_sancao_yyyymmdd)
    vals_depois = _escanear_valores_monetarios_cred(a_partir_cred, data_sancao_yyyymmdd)
    if vals_antes != [] or vals_depois is None:
        return None

    limite_kind: str
    moeda_teto: str | None = None
    teto_decod: int | None = None
    if len(vals_depois) == 1:
        moeda_teto, teto_decod = vals_depois[0]
        if tabela_lines:
            soma_tab = _somar_tabela_monetaria_cred(
                tabela_lines, moeda_teto, data_sancao_yyyymmdd, True
            )
            if soma_tab != teto_decod:
                return None
        limite_kind = "monetario"
    elif len(vals_depois) == 0:
        if tabela_lines:
            return None
        limite_kind = (
            "referencia_cruzada"
            if _tem_referencia_valor_cruzado(caput_toks)
            else "desconhecido"
        )
    else:
        return None

    fonte_lines = [ln for ln in _split_lines_cred(fonte_text) if _strip_horiz_cred(ln)]
    if not fonte_lines:
        return None
    cab_fonte_kind, _ = _classify_credito_heading_line(fonte_lines[0])
    if cab_fonte_kind == "outro":
        return None

    if expected_fonte == "art43Especificada":
        if (
            limite_kind != "monetario"
            or moeda_teto is None
            or teto_decod is None
            or expected_teto_centavos != teto_decod
            or expected_cobertura_centavos is None
            or not (0 < expected_cobertura_centavos < teto_decod)
        ):
            return None
        if len(fonte_lines) < 2:
            return None
        if _classify_credito_heading_line(fonte_lines[-1])[0] != "artigo":
            return None
        corpo_lines = fonte_lines[:-1]
        if any(
            _classify_credito_heading_line(ln)[0] != "outro" for ln in corpo_lines[1:]
        ):
            return None
        corpo_toks = _tokenizar_linhas_cred(corpo_lines)
        sem_cab = _pular_proprio_cabecalho_tokens(corpo_toks)
        if (
            _tem_marcador_inativo_ou_aspas(corpo_lines, corpo_toks)
            or _tem_negacao_na_fonte(sem_cab)
            or not _validar_vinculo_adjacente_fonte(
                art_num, tipo_auth, cab_fonte_kind, sem_cab
            )
            or _tem_fonte_extra_nao_quantificada(sem_cab)
        ):
            return None
        a, s, e, o = _tem_modalidade_art43(sem_cab)
        if sum((a, s, e, o)) != 1:
            return None
        soma_cob = _somar_tabela_monetaria_cred(
            corpo_lines, moeda_teto, data_sancao_yyyymmdd, True
        )
        if soma_cob != expected_cobertura_centavos:
            return None
        return {
            "artigo": art_num * 100,
            "art_num": art_num,
            "tipo_credito": tipo_auth,
            "limite_kind": limite_kind,
            "data_sancao": data_sancao_yyyymmdd,
            "moeda": moeda_teto,
            "teto_centavos": teto_decod,
            "cobertura_centavos": soma_cob,
            "fonte": "art43Especificada",
            "obs_kind": "coberturaInsuficiente",
        }

    if expected_fonte == "delegadaDecreto":
        if (
            limite_kind != "monetario"
            or moeda_teto is None
            or teto_decod is None
            or expected_teto_centavos != teto_decod
            or expected_cobertura_centavos is not None
        ):
            return None
        if any(
            _classify_credito_heading_line(ln)[0] != "outro" for ln in fonte_lines[1:]
        ):
            return None
        corpo_toks = _tokenizar_linhas_cred(fonte_lines)
        sem_cab = _pular_proprio_cabecalho_tokens(corpo_toks)
        _, s, e, o = _tem_modalidade_art43(sem_cab)
        tem_codigo = _status_dotacao_em_tokens(corpo_toks) != "sem"
        if (
            _tem_marcador_inativo_ou_aspas(fonte_lines, corpo_toks)
            or _tem_negacao_na_fonte(sem_cab)
            or not _validar_vinculo_adjacente_fonte(
                art_num, tipo_auth, cab_fonte_kind, sem_cab
            )
            or not _tem_frase_delegacao_decreto(sem_cab)
            or s
            or e
            or o
            or tem_codigo
        ):
            return None
        if (
            _escanear_valores_monetarios_cred(
                " ".join(fonte_lines), data_sancao_yyyymmdd
            )
            != []
        ):
            return None
        return {
            "artigo": art_num * 100,
            "art_num": art_num,
            "tipo_credito": tipo_auth,
            "limite_kind": limite_kind,
            "data_sancao": data_sancao_yyyymmdd,
            "moeda": moeda_teto,
            "teto_centavos": teto_decod,
            "cobertura_centavos": None,
            "fonte": "delegadaDecreto",
            "obs_kind": "delegacaoDecretoComTeto",
        }

    if expected_fonte == "dotacaoGenerica":
        if expected_cobertura_centavos is not None:
            return None
        if expected_teto_centavos is not None:
            if (
                limite_kind != "monetario"
                or moeda_teto is None
                or teto_decod != expected_teto_centavos
            ):
                return None
        else:
            if limite_kind != "desconhecido":
                return None
        if any(
            _classify_credito_heading_line(ln)[0] != "outro" for ln in fonte_lines[1:]
        ):
            return None
        corpo_toks = _tokenizar_linhas_cred(fonte_lines)
        sem_cab = _pular_proprio_cabecalho_tokens(corpo_toks)
        tem_codigo = _status_dotacao_em_tokens(corpo_toks) != "sem"
        if (
            _tem_marcador_inativo_ou_aspas(fonte_lines, corpo_toks)
            or _tem_negacao_na_fonte(sem_cab)
            or not _validar_vinculo_adjacente_fonte(
                art_num, tipo_auth, cab_fonte_kind, sem_cab
            )
            or not _tem_frase_dotacao_generica(sem_cab)
            or _tem_mencao_art43_ou_decreto_estrito(sem_cab)
            or tem_codigo
        ):
            return None
        if (
            _escanear_valores_monetarios_cred(
                " ".join(fonte_lines), data_sancao_yyyymmdd
            )
            != []
        ):
            return None
        return {
            "artigo": art_num * 100,
            "art_num": art_num,
            "tipo_credito": tipo_auth,
            "limite_kind": limite_kind,
            "data_sancao": data_sancao_yyyymmdd,
            "moeda": moeda_teto,
            "teto_centavos": teto_decod,
            "cobertura_centavos": None,
            "fonte": "dotacaoGenerica",
            "obs_kind": "dotacaoGenericaObservada",
        }

    return None


_DATA_MINIMA_CF88 = 19881005

_AUS_KW_MAP: dict[str, str] = {
    "a": "a",
    "aberto": "aberto",
    "abertos": "aberto",
    "abrir": "abrir",
    "acima": "refTetoAdj",
    "adicional": "adicional",
    "adicionais": "adicional",
    "anexo": "anexo",
    "anexos": "anexo",
    "anexa": "anexo",
    "anexas": "anexo",
    "anterior": "anterior",
    "anulacao": "fonteDireta",
    "arrecadacao": "arrecadacao",
    "art": "art",
    "arte": "art",
    "artigo": "art",
    "artico": "art",
    "auto": "auto",
    "autorizado": "autorizado",
    "autorizada": "autorizado",
    "autorizacao": "autorizacao",
    "btn": "moedaOuIndice",
    "calamidade": "calamidade",
    "cento": "cento",
    "cobertura": "fonteDireta",
    "cobrir": "frente",
    "comocao": "comocao",
    "conforme": "conforme",
    "constante": "refTetoAdj",
    "correspondente": "refTetoAdj",
    "conta": "conta",
    "convenio": "fonteDireta",
    "convenios": "fonteDireta",
    "correm": "correm",
    "correra": "correm",
    "correrao": "correm",
    "credito": "credito",
    "creditos": "credito",
    "cruzado": "moedaOuIndice",
    "cruzados": "moedaOuIndice",
    "cruzeiro": "moedaOuIndice",
    "cruzeiros": "moedaOuIndice",
    "custeado": "fonteDireta",
    "custeada": "fonteDireta",
    "custeados": "fonteDireta",
    "custeadas": "fonteDireta",
    "custear": "fonteDireta",
    "custeando": "fonteDireta",
    "custeio": "fonteDireta",
    "custo": "custo",
    "custos": "custo",
    "da": "de",
    "das": "de",
    "de": "de",
    "do": "de",
    "dos": "de",
    "dada": "dada",
    "decreta": "promulgaVerb",
    "decreto": "decreto",
    "depende": "proibido",
    "despesa": "despesa",
    "diretrizes": "diretrizes",
    "dotacao": "fonteDireta",
    "dotacoes": "fonteDireta",
    "download": "download",
    "e": "e",
    "em": "em",
    "encerrada": "encerrada",
    "entra": "entra",
    "entrara": "entra",
    "equivalente": "refTetoAdj",
    "equivalenta": "refTetoAdj",
    "estabelecido": "refTetoAdj",
    "estabelecida": "refTetoAdj",
    "estipulado": "refTetoAdj",
    "erario": "fonteDireta",
    "eredito": "credito",
    "especial": "especial",
    "especiais": "especial",
    "esta": "esta",
    "estado": "origemRecurso",
    "estima": "estima",
    "excesso": "excesso",
    "exercicio": "exercicio",
    "extraordinario": "extraDireto",
    "extraordinaria": "extraDireto",
    "extraordinarios": "extraDireto",
    "extraordinarias": "extraDireto",
    "fazer": "fazer",
    "fica": "fica",
    "ficam": "fica",
    "financiado": "fonteDireta",
    "financiada": "fonteDireta",
    "financiados": "fonteDireta",
    "financiadas": "fonteDireta",
    "financiamento": "fonteDireta",
    "financiamentos": "fonteDireta",
    "fis": "fls",
    "fl": "fls",
    "fls": "fls",
    "fixa": "fixa",
    "fixada": "fixa",
    "fixado": "fixa",
    "fonte": "fonte",
    "fontes": "fonte",
    "frente": "frente",
    "fundo": "origemRecurso",
    "gabinete": "gabinete",
    "guerra": "extraDireto",
    "igual": "mesmo",
    "importancia": "valor",
    "indicara": "fonteDireta",
    "indique": "fonteDireta",
    "interna": "interna",
    "ldo": "loaDireto",
    "loa": "loaDireto",
    "lei": "lei",
    "limite": "limite",
    "maior": "maior",
    "maios": "maior",
    "mencionado": "refTetoAdj",
    "mencionados": "refTetoAdj",
    "mencionadas": "refTetoAdj",
    "mesmo": "mesmo",
    "minimo": "minimo",
    "minimos": "minimo",
    "ministerio": "origemRecurso",
    "multa": "origemRecurso",
    "multas": "origemRecurso",
    "municipal": "municipal",
    "na": "no",
    "no": "no",
    "nos": "no",
    "nao": "nao",
    "nova": "nova",
    "ocorrer": "frente",
    "operacao": "operacao",
    "operacoes": "operacao",
    "orcamentaria": "orcamentaria",
    "orcamentarias": "orcamentaria",
    "orcamento": "orcamento",
    "oredito": "credito",
    "oriundo": "oriundo",
    "oriundos": "oriundo",
    "ortn": "moedaOuIndice",
    "otn": "moedaOuIndice",
    "paco": "paco",
    "para": "para",
    "paragrafo": "paragrafo",
    "partir": "partir",
    "passa": "passa",
    "passam": "passa",
    "plano": "plano",
    "plurianual": "plurianual",
    "podera": "podera",
    "poderao": "podera",
    "por": "por",
    "ppa": "loaDireto",
    "prefeito": "prefeito",
    "prefeita": "prefeito",
    "presidente": "presidente",
    "previa": "previa",
    "previsto": "refTetoAdj",
    "prevista": "refTetoAdj",
    "previstos": "refTetoAdj",
    "previstas": "refTetoAdj",
    "produto": "produto",
    "proibido": "proibido",
    "proibida": "proibido",
    "proibidos": "proibido",
    "proibidas": "proibido",
    "promulga": "promulgaVerb",
    "promulgo": "promulgaVerb",
    "proveniente": "oriundo",
    "provenientes": "oriundo",
    "publica": "publica",
    "reais": "moedaOuIndice",
    "real": "moedaOuIndice",
    "receita": "origemRecurso",
    "receitas": "origemRecurso",
    "recurso": "fonteDireta",
    "recursos": "fonteDireta",
    "reducao": "fonteDireta",
    "redacao": "redacao",
    "referencia": "referencia",
    "referido": "refTetoAdj",
    "repasse": "fonteDireta",
    "repasses": "fonteDireta",
    "revogado": "inativoParen",
    "revogada": "inativoParen",
    "rizado": "rizado",
    "sala": "sala",
    "salario": "salario",
    "salarios": "salario",
    "sanciona": "promulgaVerb",
    "sanciono": "promulgaVerb",
    "segue": "segue",
    "seguinte": "seguinte",
    "sem": "sem",
    "servira": "servira",
    "servirao": "servira",
    "sessoes": "sessoes",
    "sm": "moedaOuIndice",
    "so": "somente",
    "somente": "somente",
    "subvencao": "fonteDireta",
    "subvencoes": "fonteDireta",
    "superavit": "fonteDireta",
    "suplementar": "suplementar",
    "suplementares": "suplementar",
    "suprimido": "inativoParen",
    "suprimida": "inativoParen",
    "tabela": "tabela",
    "tesouro": "fonteDireta",
    "texto": "texto",
    "total": "total",
    "transferencia": "fonteDireta",
    "transferencias": "fonteDireta",
    "ufir": "moedaOuIndice",
    "ufm": "moedaOuIndice",
    "upf": "moedaOuIndice",
    "urm": "moedaOuIndice",
    "uniao": "origemRecurso",
    "unidade": "unidade",
    "unidades": "unidade",
    "valor": "valor",
    "vedado": "proibido",
    "vedada": "proibido",
    "vedados": "proibido",
    "vedadas": "proibido",
    "verba": "fonteDireta",
    "verbas": "fonteDireta",
    "vetado": "inativoParen",
    "vetada": "inativoParen",
    "vigencia": "vigencia",
    "vigor": "vigor",
    "vigora": "vigora",
    "vigorar": "vigorar",
    "vr": "moedaOuIndice",
}

_AUS_ABBREVS = frozenset(
    {
        "art",
        "arte",
        "nr",
        "no",
        "fl",
        "fls",
        "fis",
        "inc",
        "par",
        "sr",
        "dr",
        "prof",
        "av",
        "tel",
        "obs",
    }
)


@dataclass(frozen=True)
class AuthAusenciaResumo:
    tipo: str  # "especial" | "suplementar"
    teto_kind: str  # "monetario" | "indefinidoFormula" | "ausenteConfirmado"
    moeda: str | None = None
    teto_centavos: int | None = None


@dataclass(frozen=True)
class CursorAusencia:
    char_count: int = 0
    newline_count: int = 0
    last_char_was_newline: bool = False
    cur_line_rev: tuple[str, ...] = ()
    pending_clause_rev: tuple[str, ...] = ()
    secao: str = "preambulo"  # "preambulo" | "operativo" | "posVigencia"
    enacting_found: bool = False
    vigencia_found: bool = False
    assinatura_found: bool = False
    tem_truncamento: bool = False
    tem_loa_no_texto: bool = False
    tem_extraordinario: bool = False
    tem_anexo_no_operativo: bool = False
    tem_fonte_no_operativo: bool = False
    tem_inativo_ou_aspas_no_operativo: bool = False
    tem_clausula_pos_vigencia: bool = False
    auth_invalida: bool = False
    auths_rev: tuple[AuthAusenciaResumo, ...] = ()


def _tokenize_aus_chars(s: str) -> list[tuple[str, str]]:
    """Tokenize identically to `BrLaw.Evidencia.tokenizarCharsAus`."""
    toks: list[tuple[str, str]] = []
    mode = "idle"
    buf: list[str] = []

    def _flush() -> None:
        nonlocal mode, buf
        if mode == "word":
            w = "".join(buf)
            kw = _AUS_KW_MAP.get(w)
            toks.append(("kw", kw) if kw is not None else ("other", ""))
        elif mode == "num":
            toks.append(("num", "".join(buf)))
        elif mode == "num_dot":
            toks.append(("num", "".join(buf)))
            toks.append(("sym", "."))
        mode = "idle"
        buf = []

    for raw_c in s:
        c = "2" if raw_c == "\u00b2" else raw_c
        folded = _fold_char_cred(c)
        is_space = c in (" ", "\t", "\n", "\r", "\u00a0")
        is_digit = "0" <= c <= "9"
        is_letter = "a" <= folded <= "z"
        if mode == "num_dot":
            if is_digit:
                buf.append(".")
                buf.append(c)
                mode = "num"
                continue
            _flush()
        elif mode == "num":
            if is_digit:
                buf.append(c)
                continue
            if c == ".":
                mode = "num_dot"
                continue
            _flush()
        elif mode == "word":
            if is_letter:
                buf.append(folded)
                continue
            _flush()

        if is_space:
            continue
        if is_digit:
            mode = "num"
            buf = [c]
        elif is_letter:
            mode = "word"
            buf = [folded]
        else:
            toks.append(("sym", c))
    _flush()
    return toks


def _casar_tipo_credito_aus(ts: list[tuple[str, str]], i: int) -> str | None:
    if i >= len(ts) or ts[i] != ("kw", "credito"):
        return None
    if i + 2 < len(ts) and ts[i + 1] == ("kw", "adicional"):
        if ts[i + 2] == ("kw", "especial"):
            return "especial"
        if ts[i + 2] == ("kw", "suplementar"):
            return "suplementar"
    if i + 1 < len(ts):
        if ts[i + 1] == ("kw", "especial"):
            return "especial"
        if ts[i + 1] == ("kw", "suplementar"):
            return "suplementar"
    return None


def _encontrar_autorizacoes_aus(ts: list[tuple[str, str]]) -> list[str]:
    n = len(ts)
    out: list[str] = []

    def _procurar_credito(start: int, fuel: int) -> str | None:
        end = min(n, start + fuel)
        for j in range(start, end):
            tipo = _casar_tipo_credito_aus(ts, j)
            if tipo is not None:
                return tipo
        return None

    def _procurar_a_abrir(start: int, fuel: int) -> int | None:
        end = min(n, start + fuel)
        for j in range(start, end):
            if j + 1 < n and ts[j] == ("kw", "a") and ts[j + 1] == ("kw", "abrir"):
                return j + 2
        return None

    i = 0
    while i < n:
        if ts[i] == ("kw", "autorizado"):
            after = _procurar_a_abrir(i + 1, 8)
            if after is not None:
                tipo = _procurar_credito(after, 18)
                if tipo is not None:
                    out.append(tipo)
            i += 1
        elif i + 1 < n and ts[i] == ("kw", "auto") and ts[i + 1] == ("kw", "rizado"):
            after = _procurar_a_abrir(i + 2, 8)
            if after is not None:
                tipo = _procurar_credito(after, 18)
                if tipo is not None:
                    out.append(tipo)
            i += 2
        elif i + 1 < n and ts[i] == ("kw", "fica") and ts[i + 1] == ("kw", "aberto"):
            tipo = _procurar_credito(i + 2, 10)
            if tipo is not None:
                out.append(tipo)
            i += 2
        else:
            i += 1
    return out


def _tem_citacao_entre_aspas_operativo(s: str) -> bool:
    in_straight = False
    straight_len = 0
    saw_open_curly = False
    saw_close_curly = False
    for c in s:
        if c == '"':
            if in_straight:
                if straight_len != 1:
                    return True
                in_straight = False
                straight_len = 0
            else:
                in_straight = True
                straight_len = 0
        elif in_straight:
            if _is_letter_cred(c) and straight_len == 0:
                straight_len = 1
            else:
                return True
        elif c == "“":
            saw_open_curly = True
        elif c == "”":
            saw_close_curly = True
    return in_straight or (saw_open_curly and saw_close_curly)


def _inspecionar_tokens_ausencia(ts: list[tuple[str, str]]) -> dict[str, bool]:
    trunc = loa = extra = promulga = vig = assin = anex = fnt = inat = auth_trig = False
    n = len(ts)
    for i, (kind, val) in enumerate(ts):
        if kind == "other":
            continue
        if kind == "sym":
            if val == "(" and i + 1 < n:
                t1 = ts[i + 1]
                t2 = ts[i + 2] if i + 2 < n else ("", "")
                if (
                    t1 == ("kw", "inativoParen")
                    or (t1 == ("kw", "redacao") and t2 == ("kw", "anterior"))
                    or (t1 == ("kw", "texto") and t2 == ("kw", "anterior"))
                    or (t1 == ("kw", "vigencia") and t2 == ("kw", "encerrada"))
                ):
                    inat = True
            continue
        if kind == "num":
            if (
                val in ("4.320", "4320")
                or _classificar_codigo_dotacao_economica(val) != "sem"
            ):
                fnt = True
            continue
        # kind == "kw"
        t1 = ts[i + 1] if i + 1 < n else ("", "")
        t2 = ts[i + 2] if i + 2 < n else ("", "")
        t3 = ts[i + 3] if i + 3 < n else ("", "")
        t4 = ts[i + 4] if i + 4 < n else ("", "")
        t5 = ts[i + 5] if i + 5 < n else ("", "")
        if val == "anexo":
            anex = True
        elif val == "credito":
            auth_trig = True
        elif val == "fonteDireta":
            fnt = True
        elif val == "loaDireto":
            loa = True
        elif val == "extraDireto":
            extra = True
        elif val == "presidente":
            assin = True
        elif val == "segue":
            if t1 == ("kw", "fls"):
                trunc = True
        elif val == "download":
            if t1 == ("kw", "anexo"):
                trunc = True
        elif val in ("lei", "diretrizes"):
            if t1 == ("kw", "orcamentaria"):
                loa = True
        elif val == "plano":
            if t1 == ("kw", "plurianual"):
                loa = True
        elif val == "estima":
            if t1 == ("kw", "a") and t2 == ("kw", "origemRecurso"):
                loa = True
        elif val == "fixa":
            if t1 == ("kw", "a") and t2 == ("kw", "despesa"):
                loa = True
        elif val == "orcamento":
            if not loa:
                win = ts[i + 1 : i + 9]
                for j in range(len(win) - 2):
                    if win[j] == ("kw", "para") and win[j + 2] == ("kw", "exercicio"):
                        loa = True
                        break
        elif val == "calamidade":
            if t1 == ("kw", "publica"):
                extra = True
        elif val == "comocao":
            if t1 == ("kw", "interna"):
                extra = True
        elif val == "art":
            if (t1 == ("sym", ".") and t2 == ("num", "43")) or t1 == ("num", "43"):
                fnt = True
            elif (t1 == ("sym", ".") and t2 == ("num", "167")) or t1 == ("num", "167"):
                r_start = i + 3 if t1 == ("sym", ".") else i + 2
                win = ts[r_start : r_start + 6]
                for j in range(len(win) - 1):
                    if win[j] in (("sym", "§"), ("kw", "paragrafo")) and win[j + 1] == (
                        "num",
                        "3",
                    ):
                        extra = True
                        break
        elif val == "promulgaVerb":
            if (
                t1 == ("kw", "a") and t2 == ("kw", "seguinte") and t3 == ("kw", "lei")
            ) or (
                t1 == ("kw", "e")
                and t2 == ("kw", "promulgaVerb")
                and t3 == ("kw", "a")
                and t4 == ("kw", "seguinte")
                and t5 == ("kw", "lei")
            ):
                promulga = True
        elif val == "decreto":
            if t1 == ("kw", "a") and t2 == ("kw", "seguinte") and t3 == ("kw", "lei"):
                promulga = True
        elif val == "esta":
            if (
                t1 == ("kw", "lei")
                and t2 == ("kw", "entra")
                and t3 == ("kw", "em")
                and t4 == ("kw", "vigor")
            ) or (
                t1 == ("kw", "lei")
                and t2 == ("kw", "vigora")
                and t3 == ("kw", "a")
                and t4 == ("kw", "partir")
            ):
                vig = True
        elif val == "gabinete":
            if t1 == ("kw", "de") and t2 in (("kw", "prefeito"), ("kw", "presidente")):
                assin = True
        elif val == "paco":
            if t1 == ("kw", "municipal"):
                assin = True
        elif val == "sala":
            if t1 == ("kw", "de") and t2 == ("kw", "sessoes"):
                assin = True
        elif val == "prefeito":
            if t1 == ("kw", "municipal"):
                assin = True
        elif val == "excesso":
            if t1 == ("kw", "de") and t2 == ("kw", "arrecadacao"):
                fnt = True
        elif val == "arrecadacao":
            if t1 == ("kw", "a") and t2 == ("kw", "maior"):
                fnt = True
        elif val == "operacao":
            if t1 == ("kw", "de") and t2 == ("kw", "credito"):
                fnt = True
        elif val in ("fonte", "servira"):
            if t1 == ("kw", "de"):
                fnt = True
        elif val in ("fazer", "para"):
            if t1 == ("kw", "frente"):
                fnt = True
        elif val == "correm":
            if t1 == ("kw", "a") and t2 == ("kw", "conta"):
                fnt = True
        elif val == "produto":
            if not fnt:
                for tok in ts[i + 1 : i + 5]:
                    if tok in (
                        ("kw", "origemRecurso"),
                        ("kw", "arrecadacao"),
                        ("kw", "operacao"),
                    ):
                        fnt = True
                        break
        elif val == "oriundo":
            if not fnt:
                for tok in ts[i + 1 : i + 6]:
                    if tok in (("kw", "origemRecurso"), ("kw", "arrecadacao")):
                        fnt = True
                        break
        elif val == "redacao":
            if t1 == ("kw", "dada"):
                inat = True
        elif val == "nova":
            if t1 == ("kw", "redacao"):
                inat = True
        elif val == "passa":
            if t1 == ("kw", "a") and t2 == ("kw", "vigorar"):
                inat = True

    return {
        "trunc": trunc,
        "loa": loa,
        "extra": extra,
        "promulga": promulga,
        "vigencia": vig,
        "assinatura": assin,
        "anexo": anex,
        "fonte": fnt,
        "inativo": inat,
        "tem_auth_trigger": auth_trig,
    }


def _tem_proibicao_ou_negacao_aus(ts: list[tuple[str, str]]) -> bool:
    for tok in ts:
        if tok == ("kw", "nao"):
            return True
        if tok == ("kw", "credito"):
            break
    n = len(ts)
    for i, tok in enumerate(ts):
        t1 = ts[i + 1] if i + 1 < n else ("", "")
        t2 = ts[i + 2] if i + 2 < n else ("", "")
        if tok == ("kw", "proibido"):
            return True
        if tok == ("kw", "nao") and t1 in (
            ("kw", "podera"),
            ("kw", "fica"),
            ("kw", "autorizado"),
            ("kw", "abrir"),
        ):
            return True
        if tok == ("kw", "somente") and t1 == ("kw", "podera"):
            return True
        if (
            tok == ("kw", "sem")
            and t1 == ("kw", "previa")
            and t2 == ("kw", "autorizacao")
        ):
            return True
    return False


def _tem_limite_loa_na_autorizacao_aus(ts: list[tuple[str, str]]) -> bool:
    n = len(ts)
    for i, tok in enumerate(ts):
        t1 = ts[i + 1] if i + 1 < n else ("", "")
        t2 = ts[i + 2] if i + 2 < n else ("", "")
        if (
            (tok == ("kw", "lei") and t1 == ("kw", "orcamentaria"))
            or (tok == ("kw", "de") and t1 == ("kw", "loaDireto"))
            or (tok == ("kw", "despesa") and t1 == ("kw", "fixa"))
            or (tok == ("kw", "por") and t1 == ("kw", "cento"))
            or tok == ("sym", "%")
        ):
            return True
        if tok == ("kw", "limite"):
            for wtok in ts[i + 1 : i + 7]:
                if wtok in (
                    ("kw", "orcamento"),
                    ("kw", "orcamentaria"),
                    ("kw", "loaDireto"),
                ):
                    return True
        if (
            tok in (("kw", "refTetoAdj"), ("kw", "fixa"), ("kw", "autorizado"))
            and t1 == ("kw", "no")
            and t2 == ("kw", "orcamento")
        ):
            return True
    return False


def _tem_indice_ou_moeda_aus(ts: list[tuple[str, str]]) -> bool:
    n = len(ts)
    for i, tok in enumerate(ts):
        t1 = ts[i + 1] if i + 1 < n else ("", "")
        t2 = ts[i + 2] if i + 2 < n else ("", "")
        if (
            tok[0] == "num"
            and t1 == ("sym", ",")
            and t2[0] == "num"
            and len(t2[1]) == 2
            and _is_digit_ascii(t2[1][0])
            and _is_digit_ascii(t2[1][1])
        ):
            return True
        if tok == ("kw", "moedaOuIndice"):
            return True
        if tok == ("kw", "salario") and t1 == ("kw", "minimo"):
            return True
        if tok == ("kw", "valor") and t1 == ("kw", "de") and t2 == ("kw", "referencia"):
            return True
        if tok == ("kw", "unidade") and t1 == ("kw", "de") and t2 == ("kw", "valor"):
            return True
    return False


def _tem_formula_ou_remissao_teto_aus(ts: list[tuple[str, str]]) -> bool:
    n = len(ts)
    for i, tok in enumerate(ts):
        t1 = ts[i + 1] if i + 1 < n else ("", "")
        t2 = ts[i + 2] if i + 2 < n else ("", "")
        t3 = ts[i + 3] if i + 3 < n else ("", "")
        if (
            (tok == ("kw", "valor") and t1 == ("kw", "refTetoAdj"))
            or (
                tok == ("kw", "valor")
                and t1 == ("kw", "de")
                and t2 in (("kw", "art"), ("kw", "custo"))
            )
            or (
                tok == ("kw", "valor")
                and t1 == ("kw", "total")
                and t2 == ("kw", "de")
                and t3 == ("kw", "custo")
            )
            or (tok == ("kw", "mesmo") and t1 == ("kw", "valor"))
            or (tok == ("kw", "conforme") and t1 == ("kw", "tabela"))
            or (
                tok == ("kw", "refTetoAdj")
                and t1 in (("kw", "no"), ("kw", "de"))
                and t2 == ("kw", "art")
            )
            or (
                tok in (("kw", "no"), ("kw", "de"))
                and t1 == ("kw", "art")
                and (
                    t2 == ("kw", "anterior")
                    or (t2 == ("sym", ".") and t3 == ("kw", "anterior"))
                )
            )
        ):
            return True
    return False


def _decodificar_autorizacao_ausencia(
    clause_s: str, ts: list[tuple[str, str]], data_opt: int | None
) -> AuthAusenciaResumo | None:
    if (
        _tem_proibicao_ou_negacao_aus(ts)
        or _tem_limite_loa_na_autorizacao_aus(ts)
        or _tem_aspas_de_citacao([clause_s])
    ):
        return None
    auths = _encontrar_autorizacoes_aus(ts)
    if len(auths) != 1:
        return None
    tipo = auths[0]
    split_res = _dividir_na_frase_credito(clause_s)
    if split_res is None:
        return None
    _, pos_credito_s = split_res
    vals_all = _escanear_valores_monetarios_cred(clause_s, data_opt)
    vals_pos = _escanear_valores_monetarios_cred(pos_credito_s, data_opt)
    if vals_all is None or vals_pos is None:
        return None
    if len(vals_all) == 1 and len(vals_pos) == 1:
        m_all, v_all = vals_all[0]
        m_pos, v_pos = vals_pos[0]
        if m_all == m_pos and v_all == v_pos and v_pos > 0:
            pos_toks = _tokenize_aus_chars(pos_credito_s)
            if _tem_formula_ou_remissao_teto_aus(pos_toks):
                return None
            return AuthAusenciaResumo(
                tipo=tipo, teto_kind="monetario", moeda=m_pos, teto_centavos=v_pos
            )
        return None
    if vals_all == [] and vals_pos == []:
        pos_toks = _tokenize_aus_chars(pos_credito_s)
        if _tem_indice_ou_moeda_aus(ts):
            return None
        if _tem_formula_ou_remissao_teto_aus(pos_toks):
            return AuthAusenciaResumo(tipo=tipo, teto_kind="indefinidoFormula")
        return AuthAusenciaResumo(tipo=tipo, teto_kind="ausenteConfirmado")
    return None


def _processar_clausula_ausencia(
    data_opt: int | None, st: CursorAusencia, clause_s: str
) -> CursorAusencia:
    trimmed = _strip_horiz_cred(clause_s)
    if not trimmed:
        return st
    ts = _tokenize_aus_chars(trimmed)
    info = _inspecionar_tokens_ausencia(ts)
    t_trunc = st.tem_truncamento or info["trunc"]
    t_loa = st.tem_loa_no_texto or info["loa"]
    t_extra = st.tem_extraordinario or info["extra"]
    if st.secao == "preambulo":
        if info["promulga"]:
            return replace(
                st,
                secao="operativo",
                enacting_found=True,
                tem_truncamento=t_trunc,
                tem_loa_no_texto=t_loa,
                tem_extraordinario=t_extra,
            )
        return replace(
            st,
            tem_truncamento=t_trunc,
            tem_loa_no_texto=t_loa,
            tem_extraordinario=t_extra,
        )
    if st.secao == "operativo":
        tem_inat = info["inativo"] or _tem_citacao_entre_aspas_operativo(trimmed)
        auths = _encontrar_autorizacoes_aus(ts) if info["tem_auth_trigger"] else []
        t_anex = st.tem_anexo_no_operativo or info["anexo"]
        t_fonte = st.tem_fonte_no_operativo or info["fonte"]
        t_inat = st.tem_inativo_ou_aspas_no_operativo or tem_inat
        if info["vigencia"]:
            if st.vigencia_found or auths or info["fonte"] or info["anexo"] or tem_inat:
                return replace(
                    st,
                    tem_truncamento=t_trunc,
                    tem_loa_no_texto=t_loa,
                    tem_extraordinario=t_extra,
                    tem_anexo_no_operativo=t_anex,
                    tem_fonte_no_operativo=t_fonte,
                    tem_inativo_ou_aspas_no_operativo=t_inat,
                    tem_clausula_pos_vigencia=True,
                )
            return replace(
                st,
                secao="posVigencia",
                vigencia_found=True,
                tem_truncamento=t_trunc,
                tem_loa_no_texto=t_loa,
                tem_extraordinario=t_extra,
            )
        if not auths:
            return replace(
                st,
                tem_truncamento=t_trunc,
                tem_loa_no_texto=t_loa,
                tem_extraordinario=t_extra,
                tem_anexo_no_operativo=t_anex,
                tem_fonte_no_operativo=t_fonte,
                tem_inativo_ou_aspas_no_operativo=t_inat,
                auth_invalida=st.auth_invalida or (("kw", "credito") in ts),
            )
        res = _decodificar_autorizacao_ausencia(trimmed, ts, data_opt)
        if res is not None:
            return replace(
                st,
                tem_truncamento=t_trunc,
                tem_loa_no_texto=t_loa,
                tem_extraordinario=t_extra,
                tem_anexo_no_operativo=t_anex,
                tem_fonte_no_operativo=t_fonte,
                tem_inativo_ou_aspas_no_operativo=t_inat,
                auths_rev=(res, *st.auths_rev),
            )
        return replace(
            st,
            tem_truncamento=t_trunc,
            tem_loa_no_texto=t_loa,
            tem_extraordinario=t_extra,
            tem_anexo_no_operativo=t_anex,
            tem_fonte_no_operativo=t_fonte,
            tem_inativo_ou_aspas_no_operativo=t_inat,
            auth_invalida=True,
        )
    # posVigencia
    tem_op_pos = (
        _classify_credito_heading_line(trimmed)[0] != "outro"
        or (info["tem_auth_trigger"] and bool(_encontrar_autorizacoes_aus(ts)))
        or (("kw", "credito") in ts)
        or info["fonte"]
        or info["anexo"]
        or info["vigencia"]
    )
    return replace(
        st,
        assinatura_found=st.assinatura_found or info["assinatura"],
        tem_truncamento=t_trunc,
        tem_loa_no_texto=t_loa,
        tem_extraordinario=t_extra,
        tem_clausula_pos_vigencia=st.tem_clausula_pos_vigencia or tem_op_pos,
    )


def _flush_pending_ausencia(data_opt: int | None, st: CursorAusencia) -> CursorAusencia:
    if not st.pending_clause_rev:
        return st
    clause_s = "".join(reversed(st.pending_clause_rev))
    return _processar_clausula_ausencia(
        data_opt, replace(st, pending_clause_rev=()), clause_s
    )


def _eh_abreviatura_antes_de_ponto(rev_chars: list[str]) -> bool:
    word_chars: list[str] = []
    for c in rev_chars:
        if _is_letter_cred(c):
            word_chars.append(_fold_char_cred(c))
        else:
            break
    word_chars.reverse()
    w = "".join(word_chars)
    return len(w) == 1 or w in _AUS_ABBREVS


def _linha_inicia_nova_clausula_ausencia(linha: str) -> bool:
    trimmed = _strip_horiz_cred(linha)
    if not trimmed:
        return False
    if _classify_credito_heading_line(trimmed)[0] != "outro":
        return True
    ts = _tokenize_aus_chars(trimmed[:64])
    if ts and ts[0] == ("sym", "§"):
        return True
    win12 = ts[:12]
    for i in range(len(win12)):
        if (
            i + 4 < len(win12)
            and win12[i] == ("kw", "esta")
            and win12[i + 1] == ("kw", "lei")
            and (
                (
                    win12[i + 2] == ("kw", "entra")
                    and win12[i + 3] == ("kw", "em")
                    and win12[i + 4] == ("kw", "vigor")
                )
                or (
                    win12[i + 2] == ("kw", "vigora")
                    and win12[i + 3] == ("kw", "a")
                    and win12[i + 4] == ("kw", "partir")
                )
            )
        ):
            return True
    win6 = ts[:6]
    for i in range(len(win6)):
        if i + 1 < len(win6) and (
            (win6[i] == ("kw", "gabinete") and win6[i + 1] == ("kw", "de"))
            or (win6[i] == ("kw", "paco") and win6[i + 1] == ("kw", "municipal"))
        ):
            return True
        if (
            i + 2 < len(win6)
            and win6[i] == ("kw", "sala")
            and win6[i + 1] == ("kw", "de")
            and win6[i + 2] == ("kw", "sessoes")
        ):
            return True
    return False


def _alimentar_chars_na_linha_ausencia(
    data_opt: int | None, st: CursorAusencia, line_s: str
) -> CursorAusencia:
    pend_rev = list(st.pending_clause_rev)
    cur = st
    n = len(line_s)
    for i, c in enumerate(line_s):
        if c == ":" and cur.secao == "preambulo":
            pend_rev.insert(0, c)
            clause_s = "".join(reversed(pend_rev))
            cur = _processar_clausula_ausencia(
                data_opt, replace(cur, pending_clause_rev=()), clause_s
            )
            pend_rev = []
        elif c == ".":
            fim_palavra = (i + 1 == n) or _is_horiz_space_cred(line_s[i + 1])
            if fim_palavra and not _eh_abreviatura_antes_de_ponto(pend_rev):
                pend_rev.insert(0, c)
                clause_s = "".join(reversed(pend_rev))
                cur = _processar_clausula_ausencia(
                    data_opt, replace(cur, pending_clause_rev=()), clause_s
                )
                pend_rev = []
            else:
                pend_rev.insert(0, c)
        else:
            pend_rev.insert(0, c)
    return replace(cur, pending_clause_rev=tuple(pend_rev))


def _processar_linha_ausencia(
    data_opt: int | None, st: CursorAusencia, raw_line: str
) -> CursorAusencia:
    clean_line = raw_line[:-1] if raw_line.endswith("\r") else raw_line
    trimmed = _strip_horiz_cred(clean_line)
    if not trimmed:
        if st.secao == "posVigencia":
            return _flush_pending_ausencia(data_opt, st)
        return st
    st0 = (
        _flush_pending_ausencia(data_opt, st)
        if _linha_inicia_nova_clausula_ausencia(trimmed)
        else st
    )
    pend = st0.pending_clause_rev
    if (
        len(pend) >= 2
        and pend[0] == "-"
        and _is_letter_cred(pend[1])
        and _is_letter_cred(trimmed[0])
    ):
        pend_adj = pend[1:]
    elif not pend:
        pend_adj = ()
    else:
        pend_adj = (" ", *pend)
    return _alimentar_chars_na_linha_ausencia(
        data_opt, replace(st0, pending_clause_rev=pend_adj), trimmed
    )


def escanear_parte_ausencia(
    data_opt: int | None, st: CursorAusencia, chunk: str
) -> CursorAusencia:
    """Scan one UTF-8 chunk identically to `BrLaw.Evidencia.escanearParteAusencia`."""
    n_chars = st.char_count
    n_lines = st.newline_count
    last_nl = st.last_char_was_newline
    line_rev = list(st.cur_line_rev)
    cur = st
    for c in chunk:
        n_chars += 1
        if c == "\n":
            n_lines += 1
            last_nl = True
            raw_line = "".join(reversed(line_rev))
            line_rev = []
            cur = _processar_linha_ausencia(
                data_opt,
                replace(
                    cur,
                    char_count=n_chars,
                    newline_count=n_lines,
                    last_char_was_newline=True,
                    cur_line_rev=(),
                ),
                raw_line,
            )
        else:
            last_nl = False
            line_rev.insert(0, c)
    return replace(
        cur,
        char_count=n_chars,
        newline_count=n_lines,
        last_char_was_newline=last_nl,
        cur_line_rev=tuple(line_rev),
    )


def finalizar_cursor_ausencia(
    data_opt: int | None, st: CursorAusencia
) -> CursorAusencia:
    st1 = (
        st
        if not st.cur_line_rev
        else _processar_linha_ausencia(
            data_opt,
            replace(st, cur_line_rev=()),
            "".join(reversed(st.cur_line_rev)),
        )
    )
    return _flush_pending_ausencia(data_opt, st1)


def trace_credito_ausencia_partes_strict(
    data_opt: int | None, partes: list[str]
) -> list[CursorAusencia] | None:
    """Return post-chunk `CursorAusencia` states for compositional Lean rendering."""
    if not partes or any(not p for p in partes):
        return None
    states: list[CursorAusencia] = []
    cur = CursorAusencia()
    for chunk in partes:
        cur = escanear_parte_ausencia(data_opt, cur, chunk)
        states.append(cur)
    return states


def decode_credito_ausencia_strict(
    *,
    tipo_sigla: str,
    ementa: str,
    data_sancao_yyyymmdd: int | None,
    full_text: str,
    norma_snapshot: str,
    norma_sha256: str,
    norma_inicio: int,
    norma_fim: int,
    norma_linha_inicio: int,
    norma_linha_fim: int,
    expected_fonte: str,
    expected_teto_centavos: int | None,
) -> dict[str, object] | None:
    """1:1 Python mirror of `BrLaw.Evidencia.checkCreditoAdicionalAusencia`."""
    if (
        expected_fonte != "ausente"
        or data_sancao_yyyymmdd is None
        or data_sancao_yyyymmdd < _DATA_MINIMA_CF88
        or tipo_sigla != "LO"
        or not norma_snapshot
        or not norma_sha256
        or norma_inicio != 0
        or norma_linha_inicio != 1
        or not full_text
    ):
        return None
    if _texto_eh_loa_ou_orcamento(ementa):
        return None
    if _tem_extraordinario_cred(_tokenize_cred_chars(ementa)):
        return None

    st_raw = escanear_parte_ausencia(data_sancao_yyyymmdd, CursorAusencia(), full_text)
    st = finalizar_cursor_ausencia(data_sancao_yyyymmdd, st_raw)
    expected_linha_fim = (
        st.newline_count if st.last_char_was_newline else st.newline_count + 1
    )
    if (
        st.char_count == 0
        or norma_fim != st.char_count
        or norma_linha_fim != expected_linha_fim
        or not st.enacting_found
        or not st.vigencia_found
        or not st.assinatura_found
        or st.secao != "posVigencia"
        or st.tem_truncamento
        or st.tem_loa_no_texto
        or st.tem_extraordinario
        or st.tem_anexo_no_operativo
        or st.tem_fonte_no_operativo
        or st.tem_inativo_ou_aspas_no_operativo
        or st.tem_clausula_pos_vigencia
        or st.auth_invalida
        or len(st.auths_rev) != 1
    ):
        return None

    auth = st.auths_rev[0]
    if auth.teto_kind == "monetario":
        if (
            auth.moeda is None
            or auth.teto_centavos is None
            or auth.teto_centavos <= 0
            or expected_teto_centavos != auth.teto_centavos
            or not _moeda_compativel_com_data(
                auth.moeda, data_sancao_yyyymmdd, auth.teto_centavos
            )
        ):
            return None
        return {
            "obs_kind": "fonteAusenteComTeto",
            "tipo_credito": auth.tipo,
            "data_sancao": data_sancao_yyyymmdd,
            "moeda": auth.moeda,
            "teto_centavos": auth.teto_centavos,
        }
    if auth.teto_kind == "indefinidoFormula":
        if expected_teto_centavos is not None:
            return None
        return {
            "obs_kind": "fonteAusenteTetoIndefinido",
            "tipo_credito": auth.tipo,
            "data_sancao": data_sancao_yyyymmdd,
            "moeda": None,
            "teto_centavos": None,
        }
    if auth.teto_kind == "ausenteConfirmado":
        if expected_teto_centavos is not None:
            return None
        return {
            "obs_kind": "fonteETetoAusentes",
            "tipo_credito": auth.tipo,
            "data_sancao": data_sancao_yyyymmdd,
            "moeda": None,
            "teto_centavos": None,
        }
    return None


def _find_verified_credito_spans(
    text: str,
    body_text: str,
    line_starts: list[int],
    auth_offset: int,
    expected_fonte: str,
) -> tuple[TextSpan, TextSpan, int] | None:
    """Locate strict contiguous `(credito_autorizacao, credito_fonte)` spans for kernel verification."""
    from scripts.parse_norma import _make_span

    if expected_fonte not in (
        "art43Especificada",
        "delegadaDecreto",
        "dotacaoGenerica",
    ):
        return None

    # Compute exact (start, end, content) for every line in body_text.
    raw_lines: list[tuple[int, int, str]] = []
    pos = 0
    for chunk in body_text.splitlines(keepends=True):
        end = pos + len(chunk)
        content = chunk.rstrip("\r\n")
        raw_lines.append((pos, end, content))
        pos = end
    if not raw_lines:
        return None

    headings = [_classify_credito_heading_line(content) for _, _, content in raw_lines]

    # Find line containing auth_offset.
    auth_line_idx = 0
    for idx, (st, en, _) in enumerate(raw_lines):
        if st <= auth_offset < en:
            auth_line_idx = idx
            break
    else:
        auth_line_idx = len(raw_lines) - 1

    # Walk backwards to the immediately enclosing `artigo` heading (no intervening headings).
    i_auth: int | None = None
    art_num = 0
    for idx in range(auth_line_idx, -1, -1):
        kind, num = headings[idx]
        if kind == "artigo":
            i_auth = idx
            art_num = num
            break
        if kind != "outro":
            return None
    if i_auth is None or art_num <= 0:
        return None

    # Find immediately following clause heading (`artigo` or `paragrafo_unico`).
    i_fonte: int | None = None
    for idx in range(i_auth + 1, len(raw_lines)):
        if headings[idx][0] != "outro":
            i_fonte = idx
            break
    if i_fonte is None:
        return None

    # Find next clause heading after i_fonte (closing boundary).
    i_next: int | None = None
    for idx in range(i_fonte + 1, len(raw_lines)):
        if headings[idx][0] != "outro":
            i_next = idx
            break

    auth_start = raw_lines[i_auth][0]
    fonte_start = raw_lines[i_fonte][0]

    if expected_fonte == "art43Especificada":
        if i_next is None or headings[i_next][0] != "artigo":
            return None
        fonte_end = raw_lines[i_next][1]
    else:
        if i_next is not None:
            fonte_end = raw_lines[i_next][0]
        else:
            fonte_end = len(body_text)
            for idx in range(i_fonte + 1, len(raw_lines)):
                if _RE_TRAILING_VERIFIED_STOP.search(raw_lines[idx][2]):
                    fonte_end = raw_lines[idx][0]
                    break

    if not (auth_start < fonte_start < fonte_end):
        return None

    auth_span = _make_span(text, line_starts, auth_start, fonte_start)
    fonte_span = _make_span(text, line_starts, fonte_start, fonte_end)
    return auth_span, fonte_span, art_num * 100


def _extract_clean_coverage_centavos(cov_block: str) -> int | None:
    """Return verified coverage total in centavos from an Art. 3º coverage block, or None if
    OCR corruption or unparsed resource modalities make the sum unreliable."""
    from scripts.parse_norma import (
        RE_BRL_VAL,
        RE_DOTACAO_CODE_ANY,
        RE_DOTACAO_LEAF,
        RE_OCR_CORRUPT_BRL,
        RE_TOTAL_LINE,
        _ptbr_to_scaled_int,
    )

    if RE_OCR_CORRUPT_BRL.search(cov_block):
        return None
    if re.search(r"R\$\s*\d[\d.]*,\s+\d|R\$\s*\d+(?:,\d{3})+,\d{2}", cov_block):
        return None
    has_dotacao_code = bool(RE_DOTACAO_CODE_ANY.search(cov_block))
    if has_dotacao_code:
        if re.search(
            r"\b(?:super[áa]vit\s+financeiro|excesso\s+de\s+arrecada[çc][ãa]o|opera[çc][õo]es?\s+de\s+cr[ée]dito)\b",
            cov_block,
            re.IGNORECASE,
        ):
            return None
        leaves = list(RE_DOTACAO_LEAF.finditer(cov_block))
        if not leaves:
            return None
        leaf_sum = 0
        for lm in leaves:
            vals = RE_BRL_VAL.findall(lm.group(0))
            if len(vals) != 1:
                return None
            leaf_sum += _ptbr_to_scaled_int(vals[0])
        tm = RE_TOTAL_LINE.search(cov_block)
        expected_brl_count = len(leaves) + (1 if tm is not None else 0)
        all_brl_vals = RE_BRL_VAL.findall(cov_block)
        if len(all_brl_vals) != expected_brl_count:
            return None
        if tm is not None:
            total_val = _ptbr_to_scaled_int(tm.group(1))
            if total_val != leaf_sum:
                return None
            return total_val
        for num_str in re.findall(r"\b(\d{1,3}(?:\.\d{3})*,\d{2})\b", cov_block):
            if _ptbr_to_scaled_int(num_str) > leaf_sum:
                return None
        for line in cov_block.splitlines():
            if RE_DOTACAO_CODE_ANY.search(line):
                if re.search(r"\b[34]\.\d\.\d{2}\.00\b", line):
                    continue
                if len(RE_BRL_VAL.findall(line)) != 1:
                    return None
        return leaf_sum if leaf_sum > 0 else None

    vals = [_ptbr_to_scaled_int(v) for v in RE_BRL_VAL.findall(cov_block)]
    if not vals:
        return None
    tm = RE_TOTAL_LINE.search(cov_block)
    if tm is not None:
        return _ptbr_to_scaled_int(tm.group(1))
    inciso_lines = [
        ln for ln in cov_block.splitlines() if re.match(r"^\s*[IVX]+\s*[-–—.)]", ln)
    ]
    if inciso_lines and len(vals) < len(inciso_lines):
        return None
    total = sum(vals)
    return total if total > 0 else None


def _coverage_referenced_articles(cov_header: str) -> set[int]:
    """Return article numbers explicitly referenced in a coverage clause header,
    ignoring external law citations such as 'art. 43, § 1º, da Lei 4.320/1964'."""
    refs: set[int] = set()
    for rm in RE_COV_ART_REF_GROUP.finditer(cov_header):
        tail = cov_header[rm.end() : rm.end() + 55]
        if re.search(r"da\s+lei\b|4\.320|constitui", tail, re.IGNORECASE):
            continue
        for num in re.findall(r"\d+", rm.group(1)):
            refs.add(int(num))
    return refs


def _find_attributed_coverage(
    body_text: str,
    auth_start: int,
    next_auth_art_start: int,
    artigo: int,
    auth_articles: set[int],
) -> tuple[int, int, str] | None:
    """Locate the coverage block attributable to the credit authorized at auth_start."""
    from scripts.parse_norma import RE_ARTIGO_HEAD, RE_COBERTURA_HEAD

    multi_credit = len(auth_articles) > 1
    art_num = artigo // 100 if artigo >= 100 else artigo
    auth_art_nums = {a // 100 if a >= 100 else a for a in auth_articles if a != 0}

    def _cov_slice(abs_start: int) -> tuple[int, int, str]:
        cov_next_art = RE_ARTIGO_HEAD.search(body_text, abs_start + 10)
        abs_end = min(
            cov_next_art.start() if cov_next_art else len(body_text),
            abs_start + 6000,
        )
        return abs_start, abs_end, body_text[abs_start:abs_end]

    for cm in RE_COBERTURA_HEAD.finditer(body_text, auth_start, next_auth_art_start):
        abs_start, abs_end, cov_block = _cov_slice(cm.start())
        header = cov_block[:240]
        ref_arts = _coverage_referenced_articles(header)
        if ref_arts:
            ref_auth = ref_arts & auth_art_nums
            if multi_credit:
                if art_num != 0 and ref_auth == {art_num}:
                    return abs_start, abs_end, cov_block
                continue
            if ref_auth and art_num != 0 and art_num not in ref_auth:
                continue
            return abs_start, abs_end, cov_block
        if multi_credit and re.search(r"\bdos\s+cr[ée]ditos\b", header, re.IGNORECASE):
            continue
        return abs_start, abs_end, cov_block

    if next_auth_art_start < len(body_text) and art_num != 0:
        for cm in RE_COBERTURA_HEAD.finditer(body_text, next_auth_art_start):
            abs_start, abs_end, cov_block = _cov_slice(cm.start())
            ref_arts = _coverage_referenced_articles(cov_block[:240])
            if (ref_arts & auth_art_nums) == {art_num} and len(ref_arts) == 1:
                return abs_start, abs_end, cov_block

    return None


def _extract_creditos_adicionais_legais(
    text: str,
    body_text: str,
    line_starts: list[int],
    artigos_ordem_spans: list[tuple[int, TextSpan]],
) -> list[ParsedCreditoLegal]:
    """Extract additional budget credit authorizations violating CF/88 art. 167, V/VII
    or Lei 4.320/1964 art. 43, § 1º (unlimited credit, missing/delegated/generic source,
    or insufficient declared coverage)."""
    from scripts.parse_norma import (
        RE_ARTIGO_HEAD,
        RE_CREDITO_ANY_SOURCE_WORD,
        RE_CREDITO_ART43_MODALIDADE,
        RE_CREDITO_CURRENCY_VAL,
        RE_CREDITO_DELEGADA_DECRETO,
        RE_CREDITO_DOTACAO_GENERICA,
        RE_CREDITO_EXTRAORDINARIO_CTX,
        RE_CREDITO_LEGAL_AUTH,
        RE_CREDITO_LOA_LIMIT_CTX,
        RE_CREDITO_OCR_TETO_VAL,
        RE_CREDITO_PROIBICAO_CTX,
        RE_CREDITO_VALUE_REF,
        RE_DOTACAO_CODE_ANY,
        RE_LOA_OR_BUDGET_LAW,
        ParsedCreditoLegal,
        _article_at_offset,
        _make_span,
        _ptbr_to_scaled_int,
        _snippet,
    )

    first_art_m = RE_ARTIGO_HEAD.search(body_text)
    preamble = body_text[: first_art_m.start()] if first_art_m else body_text[:1500]
    if RE_LOA_OR_BUDGET_LAW.search(preamble):
        return []

    auth_entries: list[tuple[re.Match[str], int, int]] = []
    for m in RE_CREDITO_LEGAL_AUTH.finditer(body_text):
        ctx_before = body_text[max(0, m.start() - 120) : m.start()]
        if RE_CREDITO_PROIBICAO_CTX.search(ctx_before):
            continue
        if re.search(r'["“][^"”]{0,80}$', ctx_before):
            continue

        next_art_m = RE_ARTIGO_HEAD.search(body_text, m.end())
        art_end = min(
            next_art_m.start() if next_art_m else len(body_text), m.end() + 1200
        )
        art_start = max(0, m.start() - 160)
        prev_art_matches = list(
            RE_ARTIGO_HEAD.finditer(body_text, art_start, m.start())
        )
        if prev_art_matches:
            art_start = prev_art_matches[-1].start()
        auth_entries.append((m, art_start, art_end))

    results: list[ParsedCreditoLegal] = []
    seen_articles: set[int] = set()
    auth_articles = {
        _article_at_offset(artigos_ordem_spans, m.start()) for m, _, _ in auth_entries
    }

    for idx, (m, art_start, art_end) in enumerate(auth_entries):
        art_clause = body_text[art_start:art_end]

        artigo = _article_at_offset(artigos_ordem_spans, m.start())
        if artigo in seen_articles and artigo != 0:
            continue

        if RE_CREDITO_EXTRAORDINARIO_CTX.search(art_clause):
            continue

        if RE_CREDITO_LOA_LIMIT_CTX.search(art_clause):
            continue

        teto_centavos: int | None = None
        has_bound_ref = False
        cur_m = RE_CREDITO_CURRENCY_VAL.search(body_text[m.start() : art_end])
        if cur_m:
            val = _ptbr_to_scaled_int(cur_m.group(1))
            if val > 0:
                teto_centavos = val
        if teto_centavos is None:
            ocr_m = RE_CREDITO_OCR_TETO_VAL.search(body_text[m.start() : art_end])
            if ocr_m:
                val = _ptbr_to_scaled_int(ocr_m.group(1))
                if val > 0:
                    teto_centavos = val
        if teto_centavos is None and RE_CREDITO_VALUE_REF.search(art_clause):
            has_bound_ref = True

        next_auth_art_start = len(body_text)
        for _, other_art_start, _ in auth_entries[idx + 1 :]:
            if other_art_start > art_start:
                next_auth_art_start = other_art_start
                break

        local_after = body_text[m.start() : next_auth_art_start]
        after_text = body_text[m.start() :]
        attributed = _find_attributed_coverage(
            body_text, m.start(), next_auth_art_start, artigo, auth_articles
        )
        source_chunks: list[tuple[int, str]] = [(m.start(), local_after)]
        if attributed is not None and attributed[0] >= next_auth_art_start:
            source_chunks.append((attributed[0], attributed[2]))
        has_source_dotacao = any(
            RE_DOTACAO_CODE_ANY.search(chunk) for _, chunk in source_chunks
        )

        def _search_source(
            pat: re.Pattern[str],
            chunks: list[tuple[int, str]] = source_chunks,
        ) -> tuple[int, re.Match[str]] | None:
            for base_off, chunk in chunks:
                hit = pat.search(chunk)
                if hit is not None:
                    return base_off, hit
            return None

        fonte: str | None = None
        cobertura_centavos: int | None = None
        fonte_span: TextSpan | None = None
        motivo = ""

        del_hit = _search_source(RE_CREDITO_DELEGADA_DECRETO)
        if del_hit is not None and not has_source_dotacao:
            del_base, del_m = del_hit
            fonte = "delegadaDecreto"
            fonte_span = _make_span(
                text, line_starts, del_base + del_m.start(), del_base + del_m.end()
            )
            motivo = (
                "Delega integralmente a Decreto a indicação da dotação orçamentária a reduzir "
                "(viola CF/88, art. 167, V e Lei Federal nº 4.320/1964, art. 43, § 1º)"
            )
        elif (
            _search_source(RE_CREDITO_ART43_MODALIDADE) is not None
            or has_source_dotacao
        ):
            fonte = "art43Especificada"
            if teto_centavos is not None:
                if attributed is not None:
                    cov_abs_start, cov_abs_end, cov_block = attributed
                    cov_val = _extract_clean_coverage_centavos(cov_block)
                    if cov_val is not None and cov_val < teto_centavos:
                        cobertura_centavos = cov_val
                        fonte_span = _make_span(
                            text,
                            line_starts,
                            cov_abs_start,
                            min(cov_abs_end, cov_abs_start + 300),
                        )
                        motivo = (
                            "Cobertura orçamentária indicada no art. 43 é inferior ao crédito "
                            "adicional autorizado (viola CF/88, art. 167, V e Lei 4.320/1964, art. 43)"
                        )
            elif not has_bound_ref:
                motivo = (
                    "Autoriza abertura de crédito adicional sem limite monetário "
                    "(crédito ilimitado, viola CF/88, art. 167, VII)"
                )
        elif (gen_hit := _search_source(RE_CREDITO_DOTACAO_GENERICA)) is not None:
            gen_base, gen_m = gen_hit
            fonte = "dotacaoGenerica"
            fonte_span = _make_span(
                text, line_starts, gen_base + gen_m.start(), gen_base + gen_m.end()
            )
            if teto_centavos is None and not has_bound_ref:
                motivo = (
                    "Autoriza crédito adicional sem teto monetário (CF/88, art. 167, VII) "
                    "e indica genericamente dotações sem modalidade do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)"
                )
            else:
                motivo = (
                    "Indica genericamente dotações sem especificar dotação anulada ou modalidade "
                    "do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)"
                )
        elif not RE_CREDITO_ANY_SOURCE_WORD.search(after_text):
            fonte = "ausente"
            if teto_centavos is None and not has_bound_ref:
                motivo = (
                    "Autoriza abertura de crédito adicional sem limite monetário (CF/88, art. 167, VII) "
                    "e sem indicação de fonte de recursos do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)"
                )
            else:
                motivo = (
                    "Autoriza abertura de crédito adicional sem indicação de fonte de recursos "
                    "do art. 43 da Lei 4.320/1964 (CF/88, art. 167, V)"
                )

        if fonte is None:
            continue
        if (
            fonte == "art43Especificada"
            and teto_centavos is not None
            and cobertura_centavos is None
        ):
            continue
        # Preserve ee888d2 suppression of cross-referenced / OCR-corrupted caps without parsed centavos
        if teto_centavos is None and has_bound_ref:
            continue

        auth_end = min(art_end, m.end() + 220)
        dot_pos = body_text.find(".", m.end(), auth_end)
        if dot_pos != -1:
            auth_end = dot_pos + 1
        auth_span = _make_span(text, line_starts, art_start, auth_end)
        verified_spans = _find_verified_credito_spans(
            text, body_text, line_starts, m.start(), fonte
        )
        seen_articles.add(artigo)
        results.append(
            ParsedCreditoLegal(
                artigo=artigo,
                eh_loa=False,
                eh_extraordinario=False,
                teto_centavos=teto_centavos,
                fonte=fonte,
                cobertura_centavos=cobertura_centavos,
                motivo=motivo,
                snippet=_snippet(body_text, art_start, auth_end),
                auth_span=auth_span,
                fonte_span=fonte_span,
                verified_auth_span=(
                    verified_spans[0] if verified_spans is not None else None
                ),
                verified_fonte_span=(
                    verified_spans[1] if verified_spans is not None else None
                ),
                verified_artigo=(
                    verified_spans[2] if verified_spans is not None else None
                ),
            )
        )

    return results
