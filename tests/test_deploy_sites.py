"""Unit tests for scripts.deploy_sites and colon-separated Taskfile deploy/build tasks."""

from __future__ import annotations

import contextlib
import io
import os
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from scripts import deploy_sites
from scripts.city_config import load_registry
from tests.test_multi_city_site_and_hub import (
    REGISTRY_TEXT,
    _alt_city_toml,
    _planned_city_toml,
)

REPO_ROOT = Path(__file__).resolve().parent.parent


def _write_multi_city_registry(path: Path) -> Path:
    path.write_text(
        REGISTRY_TEXT
        + "\n"
        + _alt_city_toml()
        + "\n"
        + _planned_city_toml(slug="pln", name="Cidade Planejada", ibge=4199998),
        encoding="utf-8",
    )
    return path


def _touch(path: Path, content: str = "{}") -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")


class TestDeploySites(unittest.TestCase):
    def test_deploys_active_cities_in_registry_order_then_hub_and_skips_planned_and_stale(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = _write_multi_city_registry(root / "cities.toml")
            sites_dir = root / "build" / "sites"

            _touch(sites_dir / "mcr" / "laws.json")
            _touch(sites_dir / "gua" / "laws.json")
            _touch(sites_dir / "sth" / "laws.json")
            _touch(sites_dir / "mer" / "laws.json")
            _touch(sites_dir / "ero" / "laws.json")
            _touch(sites_dir / "nsr" / "laws.json")
            _touch(sites_dir / "tol" / "laws.json")
            _touch(sites_dir / "cac" / "laws.json")
            _touch(sites_dir / "mis" / "laws.json")
            _touch(sites_dir / "foz" / "laws.json")
            _touch(sites_dir / "pbg" / "laws.json")
            _touch(sites_dir / "ido" / "laws.json")
            _touch(sites_dir / "alt" / "laws.json")
            _touch(sites_dir / "hub" / "index.html", "<html></html>")
            # Planned city and stale directory with complete files must be ignored.
            _touch(sites_dir / "pln" / "laws.json")
            _touch(sites_dir / "pln" / "index.html", "<html></html>")
            _touch(sites_dir / "stale-city" / "laws.json")
            _touch(sites_dir / "stale-city" / "index.html", "<html></html>")

            completed = subprocess.CompletedProcess(args=[], returncode=0)
            stdout = io.StringIO()
            stderr = io.StringIO()
            with (
                mock.patch.dict(os.environ, {}, clear=True),
                mock.patch.object(
                    deploy_sites.subprocess, "run", return_value=completed
                ) as mock_run,
                contextlib.redirect_stdout(stdout),
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main([], repo_root=root, registry_path=reg_path)

            self.assertEqual(rc, 0, stderr.getvalue())
            self.assertEqual(stderr.getvalue(), "")
            self.assertEqual(
                [call.args[0] for call in mock_run.call_args_list],
                [
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "mcr"),
                        "--project-name=mcr-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "gua"),
                        "--project-name=gua-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "sth"),
                        "--project-name=sth-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "mer"),
                        "--project-name=mer-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "ero"),
                        "--project-name=ero-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "nsr"),
                        "--project-name=nsr-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "tol"),
                        "--project-name=tol-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "cac"),
                        "--project-name=cac-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "mis"),
                        "--project-name=mis-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "foz"),
                        "--project-name=foz-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "pbg"),
                        "--project-name=pbg-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "ido"),
                        "--project-name=ido-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "alt"),
                        "--project-name=alt-law-lean",
                    ],
                    [
                        "npx",
                        "wrangler",
                        "pages",
                        "deploy",
                        str(sites_dir / "hub"),
                        "--project-name=lean-caarlos0-dev",
                    ],
                ],
            )

    def test_hub_project_override_via_env_and_cli_arg(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            sites_dir = root / "build" / "sites"
            for active_city in load_registry().active_cities():
                _touch(sites_dir / active_city.slug / "laws.json")
            _touch(sites_dir / "hub" / "index.html", "<html></html>")

            completed = subprocess.CompletedProcess(args=[], returncode=0)

            with (
                mock.patch.dict(
                    os.environ, {"HUB_CF_PROJECT": "env-hub-proj"}, clear=True
                ),
                mock.patch.object(
                    deploy_sites.subprocess, "run", return_value=completed
                ) as mock_run,
                contextlib.redirect_stdout(io.StringIO()),
            ):
                rc = deploy_sites.main([], repo_root=root)

            self.assertEqual(rc, 0)
            self.assertEqual(
                mock_run.call_args_list[-1].args[0][-1],
                "--project-name=env-hub-proj",
            )

            with (
                mock.patch.dict(
                    os.environ, {"HUB_CF_PROJECT": "env-hub-proj"}, clear=True
                ),
                mock.patch.object(
                    deploy_sites.subprocess, "run", return_value=completed
                ) as mock_run,
                contextlib.redirect_stdout(io.StringIO()),
            ):
                rc = deploy_sites.main(
                    ["--hub-project", "cli-hub-proj"], repo_root=root
                )

            self.assertEqual(rc, 0)
            self.assertEqual(
                mock_run.call_args_list[-1].args[0][-1],
                "--project-name=cli-hub-proj",
            )

    def test_preflight_missing_city_laws_json_blocks_all_uploads(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = _write_multi_city_registry(root / "cities.toml")
            sites_dir = root / "build" / "sites"

            _touch(sites_dir / "mcr" / "laws.json")
            _touch(sites_dir / "gua" / "laws.json")
            _touch(sites_dir / "sth" / "laws.json")
            _touch(sites_dir / "mer" / "laws.json")
            _touch(sites_dir / "ero" / "laws.json")
            _touch(sites_dir / "nsr" / "laws.json")
            _touch(sites_dir / "tol" / "laws.json")
            _touch(sites_dir / "cac" / "laws.json")
            _touch(sites_dir / "mis" / "laws.json")
            _touch(sites_dir / "foz" / "laws.json")
            _touch(sites_dir / "pbg" / "laws.json")
            _touch(sites_dir / "ido" / "laws.json")
            # alt has index.html but is missing laws.json.
            _touch(sites_dir / "alt" / "index.html", "<html></html>")
            _touch(sites_dir / "hub" / "index.html", "<html></html>")

            stderr = io.StringIO()
            with (
                mock.patch.object(deploy_sites.subprocess, "run") as mock_run,
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main([], repo_root=root, registry_path=reg_path)

            self.assertEqual(rc, 1)
            mock_run.assert_not_called()
            self.assertIn("Missing catalog bundle for alt", stderr.getvalue())
            self.assertIn("task build:alt", stderr.getvalue())

    def test_preflight_missing_hub_index_blocks_all_uploads(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = _write_multi_city_registry(root / "cities.toml")
            sites_dir = root / "build" / "sites"

            _touch(sites_dir / "mcr" / "laws.json")
            _touch(sites_dir / "gua" / "laws.json")
            _touch(sites_dir / "sth" / "laws.json")
            _touch(sites_dir / "mer" / "laws.json")
            _touch(sites_dir / "ero" / "laws.json")
            _touch(sites_dir / "nsr" / "laws.json")
            _touch(sites_dir / "tol" / "laws.json")
            _touch(sites_dir / "cac" / "laws.json")
            _touch(sites_dir / "mis" / "laws.json")
            _touch(sites_dir / "foz" / "laws.json")
            _touch(sites_dir / "pbg" / "laws.json")
            _touch(sites_dir / "ido" / "laws.json")
            _touch(sites_dir / "alt" / "laws.json")

            stderr = io.StringIO()
            with (
                mock.patch.object(deploy_sites.subprocess, "run") as mock_run,
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main([], repo_root=root, registry_path=reg_path)

            self.assertEqual(rc, 1)
            mock_run.assert_not_called()
            self.assertIn("Missing hub bundle", stderr.getvalue())
            self.assertIn("task build:hub", stderr.getvalue())

    def test_preflight_reports_all_missing_targets_together(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = _write_multi_city_registry(root / "cities.toml")

            stderr = io.StringIO()
            with (
                mock.patch.object(deploy_sites.subprocess, "run") as mock_run,
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main([], repo_root=root, registry_path=reg_path)

            self.assertEqual(rc, 1)
            mock_run.assert_not_called()
            err = stderr.getvalue()
            self.assertIn("Missing catalog bundle for mcr", err)
            self.assertIn("Missing catalog bundle for gua", err)
            self.assertIn("Missing catalog bundle for sth", err)
            self.assertIn("Missing catalog bundle for mer", err)
            self.assertIn("Missing catalog bundle for ero", err)
            self.assertIn("Missing catalog bundle for nsr", err)
            self.assertIn("Missing catalog bundle for tol", err)
            self.assertIn("Missing catalog bundle for cac", err)
            self.assertIn("Missing catalog bundle for mis", err)
            self.assertIn("Missing catalog bundle for foz", err)
            self.assertIn("Missing catalog bundle for alt", err)
            self.assertIn("Missing hub bundle", err)

    def test_rejects_invalid_hub_project_before_any_upload(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            sites_dir = root / "build" / "sites"
            for active_city in load_registry().active_cities():
                _touch(sites_dir / active_city.slug / "laws.json")
            _touch(sites_dir / "hub" / "index.html", "<html></html>")

            stderr = io.StringIO()
            with (
                mock.patch.object(deploy_sites.subprocess, "run") as mock_run,
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main(["--hub-project", "bad name"], repo_root=root)

            self.assertEqual(rc, 1)
            mock_run.assert_not_called()
            self.assertIn(
                "Invalid Cloudflare Pages hub project name", stderr.getvalue()
            )

    def test_rejects_hub_project_colliding_with_active_city_before_upload(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            sites_dir = root / "build" / "sites"
            for active_city in load_registry().active_cities():
                _touch(sites_dir / active_city.slug / "laws.json")
            _touch(sites_dir / "hub" / "index.html", "<html></html>")

            stderr = io.StringIO()
            with (
                mock.patch.object(deploy_sites.subprocess, "run") as mock_run,
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main(
                    ["--hub-project", "mcr-law-lean"], repo_root=root
                )

            self.assertEqual(rc, 1)
            mock_run.assert_not_called()
            self.assertIn("collides with an active city project", stderr.getvalue())

    def test_fail_fast_stops_remaining_deploys_on_first_wrangler_error(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = _write_multi_city_registry(root / "cities.toml")
            sites_dir = root / "build" / "sites"

            _touch(sites_dir / "mcr" / "laws.json")
            _touch(sites_dir / "gua" / "laws.json")
            _touch(sites_dir / "sth" / "laws.json")
            _touch(sites_dir / "mer" / "laws.json")
            _touch(sites_dir / "ero" / "laws.json")
            _touch(sites_dir / "nsr" / "laws.json")
            _touch(sites_dir / "tol" / "laws.json")
            _touch(sites_dir / "cac" / "laws.json")
            _touch(sites_dir / "mis" / "laws.json")
            _touch(sites_dir / "foz" / "laws.json")
            _touch(sites_dir / "pbg" / "laws.json")
            _touch(sites_dir / "ido" / "laws.json")
            _touch(sites_dir / "alt" / "laws.json")
            _touch(sites_dir / "hub" / "index.html", "<html></html>")

            results = [
                subprocess.CompletedProcess(args=[], returncode=0),
                subprocess.CompletedProcess(args=[], returncode=2),
                subprocess.CompletedProcess(args=[], returncode=0),
                subprocess.CompletedProcess(args=[], returncode=0),
                subprocess.CompletedProcess(args=[], returncode=0),
                subprocess.CompletedProcess(args=[], returncode=0),
            ]
            stderr = io.StringIO()
            with (
                mock.patch.object(
                    deploy_sites.subprocess, "run", side_effect=results
                ) as mock_run,
                contextlib.redirect_stdout(io.StringIO()),
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main([], repo_root=root, registry_path=reg_path)

            self.assertEqual(rc, 2)
            self.assertEqual(mock_run.call_count, 2)
            self.assertEqual(
                [call.args[0][-1] for call in mock_run.call_args_list],
                ["--project-name=mcr-law-lean", "--project-name=gua-law-lean"],
            )
            self.assertIn("Wrangler deploy failed with exit code 2", stderr.getvalue())

    def test_fail_fast_when_npx_missing(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = _write_multi_city_registry(root / "cities.toml")
            sites_dir = root / "build" / "sites"

            _touch(sites_dir / "mcr" / "laws.json")
            _touch(sites_dir / "gua" / "laws.json")
            _touch(sites_dir / "sth" / "laws.json")
            _touch(sites_dir / "mer" / "laws.json")
            _touch(sites_dir / "ero" / "laws.json")
            _touch(sites_dir / "nsr" / "laws.json")
            _touch(sites_dir / "tol" / "laws.json")
            _touch(sites_dir / "cac" / "laws.json")
            _touch(sites_dir / "mis" / "laws.json")
            _touch(sites_dir / "foz" / "laws.json")
            _touch(sites_dir / "pbg" / "laws.json")
            _touch(sites_dir / "ido" / "laws.json")
            _touch(sites_dir / "alt" / "laws.json")
            _touch(sites_dir / "hub" / "index.html", "<html></html>")

            stderr = io.StringIO()
            with (
                mock.patch.object(
                    deploy_sites.subprocess,
                    "run",
                    side_effect=FileNotFoundError("npx not found"),
                ) as mock_run,
                contextlib.redirect_stdout(io.StringIO()),
                contextlib.redirect_stderr(stderr),
            ):
                rc = deploy_sites.main([], repo_root=root, registry_path=reg_path)

            self.assertEqual(rc, 1)
            self.assertEqual(mock_run.call_count, 1)
            self.assertIn("npx not found", stderr.getvalue())


class TestTaskfileColonNamingAndDryRun(unittest.TestCase):
    def test_no_dash_separated_task_names_in_taskfile(self) -> None:
        taskfile = (REPO_ROOT / "Taskfile.yaml").read_text(encoding="utf-8")
        tasks_section = taskfile.split("\ntasks:\n", 1)[1]
        task_names = re.findall(r"(?m)^  ([a-zA-Z0-9:*_-]+):\s*$", tasks_section)
        self.assertGreater(len(task_names), 0)
        dashed = [name for name in task_names if "-" in name]
        self.assertEqual(dashed, [], f"Dash-separated tasks remain: {dashed}")

    def test_taskfile_dry_run_colon_and_wildcard_tasks(self) -> None:
        task_bin = shutil.which("task")
        if not task_bin:
            self.skipTest("task CLI not installed")

        cases = (
            (
                ["deploy:all"],
                (
                    "scripts.gen_site --all-cities --out-dir build/sites",
                    "scripts.gen_hub --out-dir build/sites/hub",
                    "scripts.deploy_sites --hub-project lean-caarlos0-dev",
                ),
            ),
            (
                ["build:all"],
                (
                    "scripts.gen_site --all-cities --out-dir build/sites",
                    "scripts.gen_hub --out-dir build/sites/hub",
                ),
            ),
            (
                ["build:mcr"],
                ("scripts.gen_site --city mcr --out-dir build/sites/mcr",),
            ),
            (
                ["build:cac"],
                ("scripts.gen_site --city cac --out-dir build/sites/cac",),
            ),
            (
                ["build:mis"],
                ("scripts.gen_site --city mis --out-dir build/sites/mis",),
            ),
            (
                ["deploy:mcr"],
                (
                    "scripts.gen_site --city mcr --out-dir build/sites/mcr",
                    "build/sites/mcr/laws.json",
                    "npx wrangler pages deploy build/sites/mcr --project-name=mcr-law-lean",
                ),
            ),
            (
                ["deploy:alt"],
                (
                    "scripts.gen_site --city alt --out-dir build/sites/alt",
                    "build/sites/alt/laws.json",
                    "npx wrangler pages deploy build/sites/alt --project-name=alt-law-lean",
                ),
            ),
            (
                ["deploy:hub"],
                (
                    "scripts.gen_hub --out-dir build/sites/hub",
                    "npx wrangler pages deploy build/sites/hub --project-name=lean-caarlos0-dev",
                ),
            ),
            (
                ["build"],
                ("lake --fail-fast build",),
            ),
            (
                ["deploy"],
                (
                    "scripts.gen_site --city mcr",
                    "npx wrangler pages deploy docs --project-name=mcr-law-lean",
                ),
            ),
        )
        for task_args, expected_snippets in cases:
            with self.subTest(task=task_args):
                proc = subprocess.run(
                    [task_bin, "--dry", *task_args],
                    cwd=REPO_ROOT,
                    capture_output=True,
                    text=True,
                    check=False,
                )
                combined = proc.stdout + proc.stderr
                self.assertEqual(proc.returncode, 0, combined)
                for snippet in expected_snippets:
                    self.assertIn(snippet, combined)


if __name__ == "__main__":
    unittest.main()
