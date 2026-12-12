"""Preflight and deploy all active city sites and the hub to Cloudflare Pages."""

from __future__ import annotations

import argparse
import os
import subprocess
import sys
from collections.abc import Sequence
from dataclasses import dataclass
from pathlib import Path

from scripts.city_config import load_active_cities

DEFAULT_HUB_CF_PROJECT = "lean-caarlos0-dev"


@dataclass(frozen=True)
class DeployTarget:
    slug: str
    site_dir: Path
    project_name: str
    required_file: Path


def _resolve_sites_dir(raw: Path | None, repo_root: Path) -> Path:
    if raw is None:
        return repo_root / "build" / "sites"
    return raw if raw.is_absolute() else repo_root / raw


def _validate_hub_project(hub_project: str) -> str:
    if (
        not isinstance(hub_project, str)
        or not hub_project
        or hub_project.strip() != hub_project
        or any(ch.isspace() for ch in hub_project)
    ):
        raise ValueError(f"Invalid Cloudflare Pages hub project name: {hub_project!r}")
    return hub_project


def resolve_targets(
    sites_dir: Path,
    *,
    hub_project: str = DEFAULT_HUB_CF_PROJECT,
    registry_path: Path | None = None,
) -> tuple[DeployTarget, ...]:
    """Return active city deploy targets in registry order, followed by the hub."""
    validated_hub = _validate_hub_project(hub_project)
    targets = [
        DeployTarget(
            slug=city.slug,
            site_dir=sites_dir / city.slug,
            project_name=f"{city.slug}-law-lean",
            required_file=sites_dir / city.slug / "laws.json",
        )
        for city in load_active_cities(path=registry_path)
    ]
    hub_dir = sites_dir / "hub"
    city_projects = {target.project_name for target in targets}
    if validated_hub in city_projects:
        raise ValueError(
            f"Hub Cloudflare Pages project {validated_hub!r} collides with an active city project"
        )
    targets.append(
        DeployTarget(
            slug="hub",
            site_dir=hub_dir,
            project_name=validated_hub,
            required_file=hub_dir / "index.html",
        )
    )
    return tuple(targets)


def preflight_targets(targets: Sequence[DeployTarget]) -> None:
    """Verify every required build artifact exists before uploading any site."""
    missing: list[str] = []
    for target in targets:
        if not target.required_file.is_file():
            if target.slug == "hub":
                missing.append(
                    f"Missing hub bundle ({target.required_file}); "
                    "run 'task build:hub' first."
                )
            else:
                missing.append(
                    f"Missing catalog bundle for {target.slug} "
                    f"({target.required_file}); run 'task fetch CITY={target.slug}' "
                    f"and 'task build:{target.slug}' first."
                )
    if missing:
        raise FileNotFoundError("\n".join(missing))


def wrangler_command(target: DeployTarget) -> list[str]:
    return [
        "npx",
        "wrangler",
        "pages",
        "deploy",
        str(target.site_dir),
        f"--project-name={target.project_name}",
    ]


def deploy_all_sites(
    sites_dir: Path,
    *,
    hub_project: str = DEFAULT_HUB_CF_PROJECT,
    registry_path: Path | None = None,
) -> tuple[DeployTarget, ...]:
    """Preflight all active city sites and the hub, then deploy them in order."""
    targets = resolve_targets(
        sites_dir, hub_project=hub_project, registry_path=registry_path
    )
    preflight_targets(targets)
    for target in targets:
        cmd = wrangler_command(target)
        print(
            f"Deploying {target.slug} ({target.site_dir}) "
            f"to Cloudflare Pages project {target.project_name}..."
        )
        completed = subprocess.run(cmd, check=False)
        if completed.returncode != 0:
            raise subprocess.CalledProcessError(completed.returncode, cmd)
    return targets


def main(
    argv: list[str] | None = None,
    *,
    repo_root: Path | None = None,
    registry_path: Path | None = None,
) -> int:
    parser = argparse.ArgumentParser(
        description=(
            "Preflight and deploy all active city sites and the hub to "
            "Cloudflare Pages."
        )
    )
    parser.add_argument(
        "--sites-dir",
        type=Path,
        help="Directory holding <slug>/ and hub/ builds (default: build/sites).",
    )
    parser.add_argument(
        "--hub-project",
        help=(
            "Cloudflare Pages project name for the hub "
            f"(default: HUB_CF_PROJECT env var or {DEFAULT_HUB_CF_PROJECT})."
        ),
    )
    args = parser.parse_args(argv)
    resolved_root = (
        repo_root if repo_root is not None else Path(__file__).resolve().parent.parent
    )
    sites_dir = _resolve_sites_dir(args.sites_dir, resolved_root)
    hub_project = (
        args.hub_project
        if args.hub_project is not None
        else (os.environ.get("HUB_CF_PROJECT") or DEFAULT_HUB_CF_PROJECT)
    )
    try:
        deployed = deploy_all_sites(
            sites_dir, hub_project=hub_project, registry_path=registry_path
        )
    except (ValueError, FileNotFoundError, OSError) as exc:
        print(str(exc), file=sys.stderr)
        return 1
    except subprocess.CalledProcessError as exc:
        print(
            f"Wrangler deploy failed with exit code {exc.returncode}: "
            f"{' '.join(str(part) for part in exc.cmd)}",
            file=sys.stderr,
        )
        return exc.returncode or 1
    print(f"Deployed {len(deployed)} site(s): {', '.join(t.slug for t in deployed)}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
