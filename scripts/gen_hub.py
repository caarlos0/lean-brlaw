"""Generate the lean.caarlos0.dev multi-city hub static site."""

from __future__ import annotations

import argparse
import json
from dataclasses import dataclass
from html import escape as html_escape
from pathlib import Path
from string import Template

from scripts.city_config import (
    DEFAULT_REPO_URL,
    CityConfig,
    PlannedCity,
    load_registry,
)
from scripts.gen_site import (
    CITY_FLAG_EXTENSIONS,
    CITY_FLAGS_DIR,
    HUB_SWITCHER_LABEL,
    LEAN_URL,
    SITE_SOCIAL_IMAGE_HEIGHT,
    SITE_SOCIAL_IMAGE_WIDTH,
    SITE_SWITCHER_JS_PATH,
    _extract_theme_bg_colors,
    _resolve_out_dir,
    _write_versioned_bytes,
    bundle_site_styles,
    render_city_switcher,
    render_pipeline_diagram,
    resolve_flag_asset,
    write_site_static_assets,
)
from scripts.legislaturas import parse_strict_iso_date
from scripts.site_footer import (
    feedback_mailto_url,
    render_hub_methodology_slot,
    render_site_footer,
)
from scripts.site_shell import (
    PageSocialMeta,
    render_not_found_content,
    render_site_shell,
)

HUB_TITLE = "Auditoria formal de legislação municipal em Lean 4"
HUB_DESCRIPTION = (
    "Pesquisa de leis municipais e auditoria formal automatizada com "
    "proposições verificadas pelo kernel do Lean 4."
)
HUB_FAVICON_LABEL = "Auditoria formal de legislação municipal"
HUB_SOCIAL_IMAGE_ALT = (
    f"{HUB_TITLE}: catálogo de municípios auditados e verificação formal "
    "das legislações municipais."
)
HUB_PIPELINE_CAPTION_HTML = (
    "Na auditoria formal, o <strong>Sistema da Prefeitura</strong> fornece "
    "PDFs para extração de texto (passando pelo parser em Python e pelas "
    "regras) e metadados que seguem pelo atalho direto até as regras. Nas "
    "execuções verificadas, o kernel do Lean 4 (<code>decide +kernel</code>) "
    "checa proposições em todas as categorias antes da publicação no painel "
    "público."
)

HUB_ASSETS_DIR = Path(__file__).resolve().parent / "site" / "hub"
HUB_TEMPLATE_PATH = HUB_ASSETS_DIR / "index.html"
HUB_STYLES_PATH = HUB_ASSETS_DIR / "styles.css"
HUB_FLAGS_DIR = CITY_FLAGS_DIR
HUB_FLAG_EXTENSIONS = CITY_FLAG_EXTENSIONS
HUB_STATIC_ROOT_FILES = (
    "site.webmanifest",
    "apple-touch-icon.png",
    "icon-192.png",
    "icon-512.png",
)


@dataclass(frozen=True)
class ActiveCitySummary:
    city: CityConfig
    normas_no_catalogo: int
    normas_com_texto: int
    total_achados: int
    dados_ate: str | None
    kernel_verified_count: int | None
    achados_count: int | None


@dataclass(frozen=True)
class HubBuildSummary:
    out_dir: Path
    active_count: int
    planned_count: int
    total_norms: int
    total_findings: int


def _fmt_int(value: int) -> str:
    return f"{value:,}".replace(",", ".")


def _fmt_pct(numerator: int, denominator: int) -> str:
    if denominator <= 0:
        return "0%"
    pct = (numerator / denominator) * 100
    return f"{pct:.1f}%".replace(".", ",")


def _fmt_iso_date_br(raw: object) -> str:
    parsed = parse_strict_iso_date(raw) if isinstance(raw, str) else None
    if parsed is None:
        return "Não informado"
    return f"{parsed.day:02d}/{parsed.month:02d}/{parsed.year:04d}"


def _require_non_negative_int(resumo: dict, field: str, path: Path) -> int:
    value = resumo.get(field)
    if type(value) is not int or value < 0:
        raise ValueError(f"{path}: invalid or missing integer field {field!r}")
    return value


def _load_active_city_summary(city: CityConfig, repo_root: Path) -> ActiveCitySummary:
    res_dir = city.resultados_dir(repo_root)
    resumo_path = res_dir / "resumo.json"
    if not resumo_path.is_file():
        raise FileNotFoundError(
            f"Active city {city.slug!r} is missing required summary: {resumo_path}"
        )
    try:
        resumo = json.loads(resumo_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise ValueError(
            f"Active city {city.slug!r} has unreadable summary {resumo_path}: {exc}"
        ) from exc
    if not isinstance(resumo, dict):
        raise ValueError(f"{resumo_path}: expected a JSON object")

    normas_no_catalogo = _require_non_negative_int(
        resumo, "normas_no_catalogo", resumo_path
    )
    normas_com_texto = _require_non_negative_int(
        resumo, "normas_com_texto", resumo_path
    )
    total_achados = _require_non_negative_int(resumo, "total_achados", resumo_path)

    leg = resumo.get("achados_por_legislatura")
    dados_ate = leg.get("dados_ate") if isinstance(leg, dict) else None
    if not isinstance(dados_ate, str) or not dados_ate.strip():
        dados_ate = None

    kernel_verified_count: int | None = None
    achados_count: int | None = None
    achados_path = res_dir / "achados.json"
    if achados_path.is_file():
        try:
            achados = json.loads(achados_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            achados = None
        if isinstance(achados, list):
            achados_count = len(achados)
            kernel_verified_count = sum(
                1
                for item in achados
                if isinstance(item, dict) and item.get("evidencia") == "kernel_verified"
            )

    return ActiveCitySummary(
        city=city,
        normas_no_catalogo=normas_no_catalogo,
        normas_com_texto=normas_com_texto,
        total_achados=total_achados,
        dados_ate=dados_ate,
        kernel_verified_count=kernel_verified_count,
        achados_count=achados_count,
    )


def _kernel_status_badge(summary: ActiveCitySummary) -> tuple[str, str]:
    if (
        summary.achados_count is not None
        and summary.achados_count != summary.total_achados
    ):
        return ("badge-neutral", "Verificação inconsistente nos artefatos")
    if summary.total_achados == 0:
        return ("badge-neutral", "Sem achados registrados")
    if summary.kernel_verified_count is None or summary.achados_count is None:
        return ("badge-neutral", "Verificação no kernel indisponível")
    if summary.kernel_verified_count == summary.total_achados:
        return ("badge-verified", "Verificada no kernel do Lean 4")
    if summary.kernel_verified_count > 0:
        return (
            "badge-partial",
            f"{_fmt_int(summary.kernel_verified_count)} de "
            f"{_fmt_int(summary.total_achados)} verificados no kernel",
        )
    return ("badge-neutral", "Sem verificação no kernel registrada")


def _render_source_line(label: str, url: str) -> str:
    escaped_label = html_escape(label, quote=True)
    escaped_url = html_escape(url, quote=True)
    return (
        '<p class="city-source">'
        '<span class="city-source-label">Fonte:</span>'
        f'<a class="city-source-link" href="{escaped_url}" '
        'target="_blank" rel="noopener noreferrer">'
        f"{escaped_label}</a>"
        "</p>"
    )


def _render_flag_img(flag_url: str) -> str:
    return (
        f'<img class="city-flag" src="{html_escape(flag_url, quote=True)}" '
        'alt="" width="44" height="30" loading="lazy" decoding="async" />'
    )


def _render_active_card(summary: ActiveCitySummary, flag_url: str) -> str:
    city = summary.city
    badge_cls, badge_text = _kernel_status_badge(summary)
    coverage = _fmt_pct(summary.normas_com_texto, summary.normas_no_catalogo)
    dados_ate = _fmt_iso_date_br(summary.dados_ate)
    name = html_escape(city.name, quote=True)
    uf = html_escape(city.uf, quote=True)
    hostname = html_escape(city.hostname, quote=True)
    site_url = html_escape(city.site_url, quote=True)
    return (
        f'<article class="city-card city-card-active" data-city="{html_escape(city.slug, quote=True)}">'
        '<div class="city-card-head">'
        '<div class="city-identity">'
        f"{_render_flag_img(flag_url)}"
        "<div>"
        f'<h4 class="city-name">{name} ({uf})</h4>'
        f'<p class="city-meta">IBGE {city.ibge} · {hostname}</p>'
        "</div>"
        "</div>"
        '<span class="badge badge-active">Ativo</span>'
        "</div>"
        f"{_render_source_line(city.source_label, city.source_url)}"
        '<dl class="city-metrics">'
        '<div class="city-metric">'
        "<dt>Normas no catálogo</dt>"
        f"<dd>{html_escape(_fmt_int(summary.normas_no_catalogo), quote=True)}</dd>"
        "</div>"
        '<div class="city-metric">'
        "<dt>Cobertura de texto</dt>"
        f"<dd>{html_escape(coverage, quote=True)}</dd>"
        "</div>"
        '<div class="city-metric">'
        "<dt>Achados</dt>"
        f"<dd>{html_escape(_fmt_int(summary.total_achados), quote=True)}</dd>"
        "</div>"
        '<div class="city-metric">'
        "<dt>Dados até</dt>"
        f"<dd>{html_escape(dados_ate, quote=True)}</dd>"
        "</div>"
        "</dl>"
        '<div class="city-card-footer">'
        f'<span class="badge {badge_cls}">{html_escape(badge_text, quote=True)}</span>'
        f'<a class="city-link" href="{site_url}">Abrir painel</a>'
        "</div>"
        "</article>"
    )


def _render_planned_card(city: PlannedCity, flag_url: str) -> str:
    name = html_escape(city.name, quote=True)
    uf = html_escape(city.uf, quote=True)
    return (
        f'<article class="city-card city-card-planned" data-city="{html_escape(city.slug, quote=True)}">'
        '<div class="city-card-head">'
        '<div class="city-identity">'
        f"{_render_flag_img(flag_url)}"
        "<div>"
        f'<h4 class="city-name">{name} ({uf})</h4>'
        f'<p class="city-meta">IBGE {city.ibge}</p>'
        "</div>"
        "</div>"
        '<span class="badge badge-planned">Planejado</span>'
        "</div>"
        f"{_render_source_line(city.source_label, city.source_url)}"
        '<p class="city-planned-note">Auditoria planejada; painel ainda não publicado.</p>'
        "</article>"
    )


def _render_hub_nav_links(*, section_prefix: str, repo_url: str) -> str:
    escaped_prefix = html_escape(section_prefix, quote=True)
    escaped_repo = html_escape(repo_url, quote=True)
    return "\n".join(
        [
            f'<a class="nav-link" href="{escaped_prefix}#como-funciona">Como funciona</a>',
            f'<a class="nav-link" href="{escaped_prefix}#municipios">Municípios</a>',
            (
                f'<a class="nav-link" href="{escaped_repo}" '
                'target="_blank" rel="noopener noreferrer">Código-fonte</a>'
            ),
        ]
    )


def _render_hub_404(
    *,
    theme_color_light: str,
    theme_color_dark: str,
    styles_css_url: str,
    city_switcher_html: str,
    city_switcher_js_url: str,
    repo_url: str,
    site_footer_html: str,
) -> str:
    escaped_switcher_js = html_escape(city_switcher_js_url, quote=True)
    return render_site_shell(
        title=f"Página não encontrada · {HUB_TITLE}",
        theme_color_light=theme_color_light,
        theme_color_dark=theme_color_dark,
        favicon_url="/favicon.svg",
        apple_touch_icon_url="/apple-touch-icon.png",
        manifest_url="/site.webmanifest",
        styles_css_url=styles_css_url,
        city_switcher_html=city_switcher_html,
        nav_links_html=_render_hub_nav_links(section_prefix="/", repo_url=repo_url),
        main_html=render_not_found_content(
            lead="O endereço solicitado não existe neste portal.",
            home_href="/",
        ),
        site_footer_html=site_footer_html,
        after_shell_html=f'<script src="{escaped_switcher_js}"></script>',
    )


def generate_hub(
    out_dir: Path,
    *,
    repo_root: Path | None = None,
    registry_path: Path | None = None,
    flags_dir: Path | None = None,
) -> HubBuildSummary:
    """Build the lean.caarlos0.dev hub site from the city registry and active summaries."""
    repo_root = (
        repo_root if repo_root is not None else Path(__file__).resolve().parent.parent
    )
    resolved_flags_dir = flags_dir if flags_dir is not None else HUB_FLAGS_DIR
    registry = load_registry(path=registry_path)
    active_summaries = [
        _load_active_city_summary(city, repo_root) for city in registry.active_cities()
    ]
    planned_cities = registry.planned_cities()

    flag_paths = {
        slug: resolve_flag_asset(slug, resolved_flags_dir, required=True)
        for slug in registry.order
    }
    static_root_bytes: dict[str, bytes] = {}
    for filename in HUB_STATIC_ROOT_FILES:
        src = HUB_ASSETS_DIR / filename
        if not src.is_file():
            raise FileNotFoundError(f"Missing required hub asset: {src}")
        static_root_bytes[filename] = src.read_bytes()

    styles_css, styles_bytes = bundle_site_styles(HUB_STYLES_PATH)
    theme_color_light, theme_color_dark = _extract_theme_bg_colors(styles_css)
    switcher_js_bytes = SITE_SWITCHER_JS_PATH.read_bytes()

    out_dir.mkdir(parents=True, exist_ok=True)
    styles_hash = _write_versioned_bytes(
        out_dir / "assets" / "styles.css", styles_bytes
    )
    switcher_hash = _write_versioned_bytes(
        out_dir / "assets" / "city-switcher.js", switcher_js_bytes
    )
    write_site_static_assets(out_dir, aria_label=HUB_FAVICON_LABEL, slug="hub")
    for filename, payload in static_root_bytes.items():
        (out_dir / filename).write_bytes(payload)

    flag_urls: dict[str, str] = {}
    root_flag_urls: dict[str, str] = {}
    for slug, src_flag in flag_paths.items():
        flag_hash = _write_versioned_bytes(
            out_dir / "assets" / "flags" / src_flag.name,
            src_flag.read_bytes(),
        )
        flag_urls[slug] = f"./assets/flags/{src_flag.name}?v={flag_hash}"
        root_flag_urls[slug] = f"/assets/flags/{src_flag.name}?v={flag_hash}"

    switcher_entries = (*registry.active_cities(), *planned_cities)
    city_switcher_html = render_city_switcher(
        trigger_label=HUB_SWITCHER_LABEL,
        trigger_flag_url=None,
        hub_url="./",
        hub_is_current=True,
        entries=switcher_entries,
        current_slug=None,
        flag_urls=flag_urls,
    )
    fallback_switcher_html = render_city_switcher(
        trigger_label=HUB_SWITCHER_LABEL,
        trigger_flag_url=None,
        hub_url="/",
        hub_is_current=False,
        entries=switcher_entries,
        current_slug=None,
        flag_urls=root_flag_urls,
    )

    total_norms = sum(item.normas_no_catalogo for item in active_summaries)
    total_findings = sum(item.total_achados for item in active_summaries)
    active_cards_html = "\n".join(
        _render_active_card(item, flag_urls[item.city.slug])
        for item in active_summaries
    )
    planned_cards_html = (
        "\n".join(
            _render_planned_card(city, flag_urls[city.slug]) for city in planned_cities
        )
        if planned_cities
        else '<p class="section-note">Nenhum município planejado no momento.</p>'
    )

    feedback_mailto = feedback_mailto_url("Hub")
    site_footer_html = render_site_footer(
        repo_url=DEFAULT_REPO_URL,
        feedback_mailto=feedback_mailto,
        context_item_html=render_hub_methodology_slot(LEAN_URL),
    )
    content_template = Template(HUB_TEMPLATE_PATH.read_text(encoding="utf-8"))
    main_html = content_template.substitute(
        repo_url=html_escape(DEFAULT_REPO_URL, quote=True),
        pipeline_diagram_html=render_pipeline_diagram(HUB_PIPELINE_CAPTION_HTML),
        active_count=html_escape(_fmt_int(len(active_summaries)), quote=True),
        planned_count=html_escape(_fmt_int(len(planned_cities)), quote=True),
        total_norms=html_escape(_fmt_int(total_norms), quote=True),
        total_findings=html_escape(_fmt_int(total_findings), quote=True),
        active_cards_html=active_cards_html,
        planned_cards_html=planned_cards_html,
    )
    social_meta = PageSocialMeta(
        description=HUB_DESCRIPTION,
        canonical_url=registry.hub_url,
        site_name=HUB_TITLE,
        title=HUB_TITLE,
        image_url=f"{registry.hub_url}social-card.png",
        image_width=SITE_SOCIAL_IMAGE_WIDTH,
        image_height=SITE_SOCIAL_IMAGE_HEIGHT,
        image_alt=HUB_SOCIAL_IMAGE_ALT,
    )
    switcher_js_url = html_escape(
        f"./assets/city-switcher.js?v={switcher_hash}", quote=True
    )
    html = render_site_shell(
        title=HUB_TITLE,
        theme_color_light=theme_color_light,
        theme_color_dark=theme_color_dark,
        favicon_url="./favicon.svg",
        apple_touch_icon_url="./apple-touch-icon.png",
        manifest_url="./site.webmanifest",
        styles_css_url=f"./assets/styles.css?v={styles_hash}",
        social_meta=social_meta,
        city_switcher_html=city_switcher_html,
        nav_links_html=_render_hub_nav_links(
            section_prefix="", repo_url=DEFAULT_REPO_URL
        ),
        main_html=main_html,
        site_footer_html=site_footer_html,
        after_shell_html=f'<script src="{switcher_js_url}"></script>',
    )
    (out_dir / "index.html").write_text(html, encoding="utf-8")
    (out_dir / "404.html").write_text(
        _render_hub_404(
            theme_color_light=theme_color_light,
            theme_color_dark=theme_color_dark,
            styles_css_url=f"/assets/styles.css?v={styles_hash}",
            city_switcher_html=fallback_switcher_html,
            city_switcher_js_url=f"/assets/city-switcher.js?v={switcher_hash}",
            repo_url=DEFAULT_REPO_URL,
            site_footer_html=site_footer_html,
        ),
        encoding="utf-8",
    )
    return HubBuildSummary(
        out_dir=out_dir,
        active_count=len(active_summaries),
        planned_count=len(planned_cities),
        total_norms=total_norms,
        total_findings=total_findings,
    )


def main(
    argv: list[str] | None = None,
    *,
    repo_root: Path | None = None,
    registry_path: Path | None = None,
) -> None:
    parser = argparse.ArgumentParser(
        description="Generate the lean.caarlos0.dev multi-city hub site."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        help="Destination directory for the hub build (default: build/sites/hub).",
    )
    args = parser.parse_args(argv)
    repo_root = (
        repo_root if repo_root is not None else Path(__file__).resolve().parent.parent
    )
    out_dir = _resolve_out_dir(
        args.out_dir, repo_root / "build" / "sites" / "hub", repo_root
    )
    summary = generate_hub(out_dir, repo_root=repo_root, registry_path=registry_path)
    print(
        f"Generated {out_dir / 'index.html'} with "
        f"{summary.active_count} active and {summary.planned_count} planned cities."
    )


if __name__ == "__main__":
    main()
