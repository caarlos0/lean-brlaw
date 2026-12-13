"""Shared footer HTML and CSS helpers for city sites, hub, and 404 pages."""

from __future__ import annotations

from html import escape as html_escape
from pathlib import Path
from urllib.parse import quote

FEEDBACK_EMAIL = "carlos+lean@becker.software"
FEEDBACK_LINK_TEXT = "Reportar problemas ou sugestões"
MAINTAINER_NAME = "Carlos Becker"
MAINTAINER_URL = "https://caarlos0.dev"

SITE_FOOTER_CSS_PATH = Path(__file__).resolve().parent / "site" / "footer.css"


def feedback_mailto_url(scope: str) -> str:
    """Build a mailto URL for reporting problems or suggestions scoped to a site."""
    subject = quote(f"Problemas ou sugestões - {scope}", safe="")
    return f"mailto:{FEEDBACK_EMAIL}?subject={subject}"


def load_footer_css(path: Path | None = None) -> str:
    """Read the shared footer stylesheet source."""
    css_path = path if path is not None else SITE_FOOTER_CSS_PATH
    return css_path.read_text(encoding="utf-8")


def append_footer_css(
    base_css: str | bytes, *, footer_css_path: Path | None = None
) -> bytes:
    """Append the shared footer stylesheet to a site stylesheet before hashing."""
    base_text = base_css.decode("utf-8") if isinstance(base_css, bytes) else base_css
    footer_css = load_footer_css(footer_css_path).strip()
    return f"{base_text.rstrip()}\n\n{footer_css}\n".encode()


def render_city_glossary_slot() -> str:
    """Render the city-only closed glossary disclosure slot for the footer."""
    return (
        '<details class="glossary-disclosure">\n'
        '  <summary class="glossary-summary">\n'
        '    <span class="glossary-summary-main">\n'
        '      <span class="glossary-summary-title">O que significa cada categoria</span>\n'
        '      <span class="glossary-summary-meta">'
        '<span id="glossary-count"></span>'
        '<cite><abbr title="Lei Complementar">LC</abbr> 95/1998</cite> · '
        "<cite>LC 107/2001</cite></span>\n"
        "    </span>\n"
        "  </summary>\n"
        '  <div class="glossary" id="glossary"></div>\n'
        "</details>"
    )


def render_city_source_slot(
    sapl_url: str | None,
    *,
    source_url: str | None = None,
    city_name: str | None = None,
    source_label: str | None = None,
    is_sapl_only: bool = True,
) -> str:
    """Render the city-only source footer item."""
    if not sapl_url:
        href = source_url or ""
        label = source_label or (
            f"Prefeitura de {city_name}" if city_name else "Fonte oficial"
        )
        escaped_href = html_escape(href, quote=True)
        escaped_label = html_escape(label, quote=True)
        return (
            "<span>Fonte: "
            f'<a href="{escaped_href}" target="_blank" rel="noopener noreferrer">'
            f"{escaped_label}</a></span>"
        )
    escaped_sapl = html_escape(sapl_url, quote=True)
    sapl_link = (
        f'<a href="{escaped_sapl}" target="_blank" rel="noopener noreferrer">'
        '<abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr> '
        "da Câmara Municipal</a>"
    )
    if is_sapl_only or not source_url or not city_name:
        return f"<span>Fonte: {sapl_link}</span>"
    escaped_pref = html_escape(source_url, quote=True)
    escaped_city = html_escape(city_name, quote=True)
    return (
        "<span>Fonte: "
        f'<a href="{escaped_pref}" target="_blank" rel="noopener noreferrer">'
        f"Prefeitura de {escaped_city}</a> + {sapl_link}</span>"
    )


def render_hub_methodology_slot(lean_url: str) -> str:
    """Render the hub-only Lean 4 / methodology footer item."""
    escaped_lean = html_escape(lean_url, quote=True)
    return (
        "<span>Metodologia: provas formais verificadas com "
        f'<a href="{escaped_lean}" target="_blank" rel="noopener noreferrer">'
        "Lean 4</a></span>"
    )


def render_site_footer(
    *,
    repo_url: str,
    feedback_mailto: str,
    lead_slot_html: str = "",
    context_item_html: str = "",
) -> str:
    """Render the unified footer frame."""
    escaped_repo = html_escape(repo_url, quote=True)
    escaped_mailto = html_escape(feedback_mailto, quote=True)
    escaped_maintainer_url = html_escape(MAINTAINER_URL, quote=True)
    escaped_maintainer_name = html_escape(MAINTAINER_NAME, quote=True)
    escaped_feedback_text = html_escape(FEEDBACK_LINK_TEXT, quote=True)

    meta_items: list[str] = []
    if context_item_html:
        meta_items.append(context_item_html)
    meta_items.extend(
        [
            (
                "<span>Código: "
                f'<a href="{escaped_repo}" target="_blank" rel="noopener noreferrer">'
                "GitHub</a></span>"
            ),
            (
                "<span>Por "
                f'<a href="{escaped_maintainer_url}" target="_blank" rel="noopener noreferrer">'
                f"{escaped_maintainer_name}</a></span>"
            ),
            f'<span><a href="{escaped_mailto}">{escaped_feedback_text}</a></span>',
        ]
    )

    parts: list[str] = ['<footer class="site-foot">']
    if lead_slot_html:
        parts.append(lead_slot_html)
    parts.append('<div class="site-foot-meta">')
    parts.extend(meta_items)
    parts.append("</div>")
    parts.append("</footer>")
    return "\n".join(parts)
