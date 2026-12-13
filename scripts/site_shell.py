"""Canonical HTML page shell and shared 404 renderer for hub and city sites."""

from __future__ import annotations

from dataclasses import dataclass
from html import escape as html_escape
from pathlib import Path
from string import Template

SITE_ASSETS_DIR = Path(__file__).resolve().parent / "site"
SITE_SHELL_TEMPLATE_PATH = SITE_ASSETS_DIR / "shell.html"
SITE_NOT_FOUND_TEMPLATE_PATH = SITE_ASSETS_DIR / "not-found.html"


@dataclass(frozen=True)
class PageSocialMeta:
    """Optional SEO and social-card head metadata for indexable pages."""

    description: str
    canonical_url: str
    site_name: str
    title: str
    image_url: str
    image_width: int
    image_height: int
    image_alt: str


def _render_head_html(
    *,
    theme_color_light: str,
    theme_color_dark: str,
    favicon_url: str | None = None,
    apple_touch_icon_url: str | None = None,
    manifest_url: str | None = None,
    styles_css_url: str | None = None,
    social_meta: PageSocialMeta | None = None,
    head_extra_html: str = "",
) -> str:
    parts: list[str] = []
    if social_meta is not None:
        escaped_desc = html_escape(social_meta.description, quote=True)
        escaped_canonical = html_escape(social_meta.canonical_url, quote=True)
        parts.append(f'<meta name="description" content="{escaped_desc}" />')
        parts.append(f'<link rel="canonical" href="{escaped_canonical}" />')

    parts.append(
        '<meta name="theme-color" media="(prefers-color-scheme: light)" '
        f'content="{html_escape(theme_color_light, quote=True)}" />'
    )
    parts.append(
        '<meta name="theme-color" media="(prefers-color-scheme: dark)" '
        f'content="{html_escape(theme_color_dark, quote=True)}" />'
    )

    if favicon_url is not None:
        parts.append(
            f'<link rel="icon" href="{html_escape(favicon_url, quote=True)}" '
            'type="image/svg+xml" />'
        )
    if apple_touch_icon_url is not None:
        parts.append(
            '<link rel="apple-touch-icon" sizes="180x180" '
            f'href="{html_escape(apple_touch_icon_url, quote=True)}" />'
        )
    if manifest_url is not None:
        parts.append(
            f'<link rel="manifest" href="{html_escape(manifest_url, quote=True)}" />'
        )

    if social_meta is not None:
        escaped_site_name = html_escape(social_meta.site_name, quote=True)
        escaped_title = html_escape(social_meta.title, quote=True)
        escaped_desc = html_escape(social_meta.description, quote=True)
        escaped_url = html_escape(social_meta.canonical_url, quote=True)
        escaped_img = html_escape(social_meta.image_url, quote=True)
        escaped_alt = html_escape(social_meta.image_alt, quote=True)
        parts.extend(
            [
                '<meta property="og:type" content="website" />',
                f'<meta property="og:site_name" content="{escaped_site_name}" />',
                '<meta property="og:locale" content="pt_BR" />',
                f'<meta property="og:title" content="{escaped_title}" />',
                f'<meta property="og:description" content="{escaped_desc}" />',
                f'<meta property="og:url" content="{escaped_url}" />',
                f'<meta property="og:image" content="{escaped_img}" />',
                '<meta property="og:image:type" content="image/png" />',
                f'<meta property="og:image:width" content="{social_meta.image_width}" />',
                f'<meta property="og:image:height" content="{social_meta.image_height}" />',
                f'<meta property="og:image:alt" content="{escaped_alt}" />',
                '<meta name="twitter:card" content="summary_large_image" />',
                f'<meta name="twitter:title" content="{escaped_title}" />',
                f'<meta name="twitter:description" content="{escaped_desc}" />',
                f'<meta name="twitter:image" content="{escaped_img}" />',
                f'<meta name="twitter:image:alt" content="{escaped_alt}" />',
            ]
        )

    if styles_css_url is not None:
        parts.append(
            f'<link rel="stylesheet" href="{html_escape(styles_css_url, quote=True)}" />'
        )
    if head_extra_html:
        parts.append(head_extra_html.strip())

    return "\n    ".join(parts)


def render_not_found_content(
    *,
    lead: str,
    home_href: str,
    mount_href: str | None = None,
) -> str:
    """Render the shared 404 main section with an escaped home action."""
    escaped_home = html_escape(home_href, quote=True)
    mount_attr = (
        f' data-mount-href="{html_escape(mount_href, quote=True)}"'
        if mount_href is not None
        else ""
    )
    home_action_html = (
        f'<a class="not-found-cta" href="{escaped_home}"{mount_attr}>'
        "Voltar para o início</a>"
    )
    template = Template(SITE_NOT_FOUND_TEMPLATE_PATH.read_text(encoding="utf-8"))
    return template.substitute(
        lead=html_escape(lead, quote=True),
        home_action_html=home_action_html,
    )


def render_site_shell(
    *,
    title: str,
    theme_color_light: str,
    theme_color_dark: str,
    city_switcher_html: str,
    nav_links_html: str,
    main_html: str,
    site_footer_html: str,
    favicon_url: str | None = None,
    apple_touch_icon_url: str | None = None,
    manifest_url: str | None = None,
    styles_css_url: str | None = None,
    social_meta: PageSocialMeta | None = None,
    head_extra_html: str = "",
    after_shell_html: str = "",
) -> str:
    """Render a full HTML document through the single canonical page shell."""
    head_html = _render_head_html(
        theme_color_light=theme_color_light,
        theme_color_dark=theme_color_dark,
        favicon_url=favicon_url,
        apple_touch_icon_url=apple_touch_icon_url,
        manifest_url=manifest_url,
        styles_css_url=styles_css_url,
        social_meta=social_meta,
        head_extra_html=head_extra_html,
    )
    template = Template(SITE_SHELL_TEMPLATE_PATH.read_text(encoding="utf-8"))
    return template.substitute(
        title=html_escape(title, quote=True),
        head_html=head_html,
        city_switcher_html=city_switcher_html.strip(),
        nav_links_html=nav_links_html.strip(),
        main_html=main_html.strip(),
        site_footer_html=site_footer_html.strip(),
        after_shell_html=after_shell_html.strip(),
    )
