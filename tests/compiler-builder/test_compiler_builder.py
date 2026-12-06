#!/usr/bin/env python3
"""Exercise the repository checks that the coverage inventory marks compiler-builder."""

from __future__ import annotations

import contextlib
import importlib.util
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import textwrap
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TESTS = ROOT / "tests"
SCRIPTS = ROOT / "scripts"
FLAKE_CHECKS = ROOT / "modules" / "flake" / "checks.nix"
SYSTEM_CHECKS = ROOT / "modules" / "backend" / "01-system" / "15-system-checks.nix"
OVERFLOW_CHECK = ROOT / "modules" / "backend" / "03-desktop" / "16-overflow-check.nix"
OVERFLOW_TEST = TESTS / "check-overflow-layout.sh"
BOOTORDER_TEST = TESTS / "check-bootorder.sh"
IGNORE = shutil.ignore_patterns(
    ".git",
    "result",
    "result-*",
    "__pycache__",
    ".direnv",
)


def load_module(path: Path, name: str):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def environment(extra: dict[str, str] | None = None) -> dict[str, str]:
    values = dict(os.environ)
    values.pop("PYTHONPATH", None)
    values["PYTHONNOUSERSITE"] = "1"
    if extra:
        values.update(extra)
    return values


def run_python(
    script: Path,
    *arguments: object,
    env: dict[str, str] | None = None,
    cwd: Path | None = None,
) -> subprocess.CompletedProcess:
    return subprocess.run(
        [sys.executable, str(script), *map(str, arguments)],
        cwd=cwd or ROOT,
        text=True,
        capture_output=True,
        env=environment(env),
    )


def run_bash(
    script: Path,
    *arguments: object,
    env: dict[str, str] | None = None,
    cwd: Path | None = None,
) -> subprocess.CompletedProcess:
    return subprocess.run(
        ["bash", str(script), *map(str, arguments)],
        cwd=cwd or ROOT,
        text=True,
        capture_output=True,
        env=environment(env),
    )


def nix_block(path: Path, name: str) -> str:
    text = path.read_text(encoding="utf-8")
    start = re.search(rf"\bchecks\.{re.escape(name)}\s*=", text)
    if start is None:
        raise AssertionError(f"checks.{name} not found in {path}")
    following = re.compile(r"\n\s*checks\.[a-z0-9-]+\s*=").search(text, start.end())
    end = following.start() if following else len(text)
    return text[start.start() : end]


def write_tree(root: Path, files: dict[str, str]) -> None:
    for relative, body in files.items():
        path = root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(textwrap.dedent(body).lstrip(), encoding="utf-8")


def make_writable(root: Path) -> None:
    for path in root.rglob("*"):
        path.chmod(0o755 if path.is_dir() else 0o644)


def copy_for_module_tree(root: Path) -> None:
    for name in ("modules", "scripts", "docs"):
        shutil.copytree(ROOT / name, root / name, ignore=IGNORE)
    make_writable(root)


def regenerated_module_tree() -> str:
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        copy_for_module_tree(root)
        result = subprocess.run(
            ["sh", str(root / "scripts" / "gen-module-tree.sh")],
            cwd=root,
            text=True,
            capture_output=True,
            env=environment(),
        )
        if result.returncode != 0:
            raise AssertionError(result.stderr)
        return (root / "docs" / "module-tree.md").read_text(encoding="utf-8")


def hardware_modules():
    checker = load_module(TESTS / "check-hardware-profile.py", "check_hardware_profile")
    generator = load_module(SCRIPTS / "regenerate-hardware.py", "regenerate_hardware")
    return checker, generator


def hardware_fixture(kind: str) -> dict:
    common = {"smbios": {"system": {"manufacturer": "Test", "product": "Test"}}}
    cards = {
        "dell-hybrid": [
            {
                "vendor": {"name": "Intel Corporation", "hex": "8086"},
                "sysfs_bus_id": "0000:00:02.0",
            },
            {
                "vendor": {"name": "NVIDIA Corporation", "hex": "10de"},
                "sysfs_bus_id": "0000:01:00.0",
            },
        ],
        "dell-intel": [
            {
                "vendor": {"name": "Intel Corporation", "hex": "8086"},
                "sysfs_bus_id": "0000:00:02.0",
            },
        ],
        "yoga": [
            {
                "vendor": {
                    "name": "Advanced Micro Devices, Inc. [AMD/ATI]",
                    "hex": "1002",
                },
                "sysfs_bus_id": "0000:05:00.0",
            }
        ],
    }
    fixtures = {
        "dell-hybrid": {
            "smbios": {
                "system": {"manufacturer": "Dell Inc.", "product": "XPS 15 9520"}
            },
            "hardware": {"graphics_card": cards["dell-hybrid"]},
        },
        "dell-intel": {
            "smbios": {
                "system": {"manufacturer": "Dell Inc.", "product": "XPS 15 9520"}
            },
            "hardware": {"graphics_card": cards["dell-intel"]},
        },
        "framework": {
            "smbios": {
                "system": {
                    "manufacturer": "Framework",
                    "product": "Laptop 12 (13th Gen Intel Core)",
                }
            },
            "hardware": {"graphics_card": cards["dell-intel"]},
        },
        "lenovo-version": {
            "smbios": {
                "system": {
                    "manufacturer": "LENOVO",
                    "product": "20QDCTO1WW",
                    "version": "ThinkPad X1 Carbon 7th",
                }
            }
        },
        "lenovo-t14": {
            "smbios": {
                "system": {
                    "manufacturer": "LENOVO",
                    "product": "20S0CTO1WW",
                    "version": "ThinkPad T14 Gen 1",
                }
            }
        },
        "yoga": {
            "smbios": {
                "system": {
                    "manufacturer": "LENOVO",
                    "product": "82N7CTO1WW",
                    "version": "Yoga 7 14ARH7",
                }
            },
            "hardware": {"graphics_card": cards["yoga"]},
        },
        "unknown": {
            "smbios": {"system": {"manufacturer": "Acme", "product": "Unknown 1"}}
        },
        "unsupported": {
            "smbios": {"system": {"manufacturer": "Samsung", "product": "NP900X3C"}}
        },
    }
    return fixtures[kind] if kind in fixtures else common


class CompilerBuilderTests(unittest.TestCase):
    overflow_result: subprocess.CompletedProcess | None = None
    bootorder_result: subprocess.CompletedProcess | None = None

    def run_overflow(self) -> subprocess.CompletedProcess:
        if self.overflow_result is None:
            type(self).overflow_result = run_bash(
                OVERFLOW_TEST,
                ROOT / "modules" / "backend" / "03-desktop" / "overflow-layout.sh",
            )
        result = self.overflow_result
        self.assertEqual(result.returncode, 0, result.stderr)
        return result

    def run_bootorder(self) -> subprocess.CompletedProcess:
        if self.bootorder_result is None:
            type(self).bootorder_result = run_bash(
                BOOTORDER_TEST,
                env={
                    "SCRIPT": str(
                        ROOT / "modules" / "backend" / "01-system" / "bootorder.sh"
                    )
                },
            )
        result = self.bootorder_result
        self.assertEqual(result.returncode, 0, result.stderr)
        return result

    # INVENTORY: flake.14.1
    def test_hardware_profile_check_runs_the_python_gate_with_root(self):
        block = nix_block(SYSTEM_CHECKS, "hardware-profile")
        self.assertIn("tests/check-hardware-profile.py", block)
        self.assertIn("--root ${source}", block)
        result = run_python(TESTS / "check-hardware-profile.py", "--root", ROOT)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("check-hardware-profile: ok", result.stdout)

    # INVENTORY: flake.14.2
    def test_hardware_profile_check_touches_its_output_after_the_script(self):
        block = nix_block(SYSTEM_CHECKS, "hardware-profile")
        self.assertLess(
            block.index("tests/check-hardware-profile.py"), block.index("touch $out")
        )

    # INVENTORY: flake.15.3
    def test_bind_args_check_passes_on_the_checked_in_plain_strings(self):
        result = run_python(TESTS / "check-bind-args.py", "--root", ROOT)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertTrue((ROOT / "modules" / "02-core" / "03-binds.nix").is_file())

    # INVENTORY: flake.15.4
    def test_bind_args_check_touches_its_output_after_the_script(self):
        block = nix_block(FLAKE_CHECKS, "bind-args")
        self.assertLess(
            block.index("tests/check-bind-args.py"), block.index("touch $out")
        )

    # INVENTORY: flake.16.3
    def test_settings_options_check_scans_every_nix_file_recursively(self):
        checker = load_module(
            TESTS / "check-settings-options.py", "check_settings_nested"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_tree(
                root,
                {"modules/a/b/deep.nix": """
                        /* @option widget = "packages"; label = "Packages"; */
                        environment.systemPackages = [ pkgs.git ] ++ extra;
                    """},
            )
            errors = checker.check(root)
        self.assertTrue(any("deep.nix" in error for error in errors), errors)
        self.assertIn(
            'rglob("*.nix")', (TESTS / "check-settings-options.py").read_text()
        )

    # INVENTORY: flake.16.5
    def test_settings_options_check_touches_its_output_on_success(self):
        block = nix_block(FLAKE_CHECKS, "settings-options")
        self.assertLess(
            block.index("tests/check-settings-options.py"), block.index("touch $out")
        )

    # INVENTORY: flake.17.1
    def test_overflow_check_runs_the_script_with_its_path(self):
        block = nix_block(OVERFLOW_CHECK, "overflow-layout")
        self.assertIn("tests/check-overflow-layout.sh", block)
        self.assertIn("modules/backend/03-desktop/overflow-layout.sh", block)
        result = self.run_overflow()
        self.assertIn("overflow layout check ok", result.stdout)

    # INVENTORY: flake.17.2
    def test_overflow_check_supplies_bash_coreutils_and_jq(self):
        block = nix_block(OVERFLOW_CHECK, "overflow-layout")
        self.assertIn("pkgs.bash", block)
        self.assertIn("pkgs.coreutils", block)
        self.assertIn("pkgs.jq", block)

    # INVENTORY: flake.17.3
    def test_overflow_mock_keeps_floating_windows_out_of_the_count(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn("OJUNY_TEST_FLOATING", text)
        self.assertIn('"is_floating":true', text)

    # INVENTORY: flake.17.4
    def test_overflow_below_threshold_writes_no_cache_or_dispatch(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn('[ ! -f "$cache" ]', text)
        self.assertIn('[ ! -s "$tmp/dispatch" ]', text)

    # INVENTORY: flake.17.5
    def test_overflow_at_threshold_switches_and_caches_the_previous_layout(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn("setlayout,monocle", text)
        self.assertIn('[ "$(cat "$cache")" = "tile" ]', text)

    # INVENTORY: flake.17.6
    def test_overflow_drop_restores_the_layout_and_removes_the_cache(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn("setlayout,tile", text)
        self.assertIn('[ ! -f "$cache" ]', text)

    # INVENTORY: flake.18.1
    def test_bootorder_check_passes_the_script_through_the_environment(self):
        block = nix_block(SYSTEM_CHECKS, "bootorder")
        self.assertIn(
            "SCRIPT=${source}/modules/backend/01-system/bootorder.sh bash ${source}/tests/check-bootorder.sh",
            block,
        )
        result = self.run_bootorder()
        self.assertIn("all scenarios passed", result.stdout)

    # INVENTORY: flake.18.2
    def test_bootorder_check_harness_supplies_bash_and_coreutils_only(self):
        block = nix_block(SYSTEM_CHECKS, "bootorder")
        self.assertIn("pkgs.bash", block)
        self.assertIn("pkgs.coreutils", block)
        self.assertNotIn("pkgs.jq", block)
        self.assertNotIn("pkgs.python3", block)

    # INVENTORY: flake.18.3
    def test_bootorder_simulation_keeps_external_entries_in_place(self):
        self.run_bootorder()
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        self.assertIn('"UEFI: SanDisk"', text)
        self.assertIn('"UEFI: PXE"', text)
        self.assertIn('"Firmware Update"', text)
        self.assertIn("U | N | X | S)", text)

    # INVENTORY: flake.18.4
    def test_bootorder_flake_check_second_run_writes_no_new_order(self):
        result = self.run_bootorder()
        self.assertIn("all scenarios passed", result.stdout)
        self.assertIn("second run reordered again", BOOTORDER_TEST.read_text())

    # INVENTORY: flake.19.1
    def test_flake_structure_check_runs_against_the_repository_source(self):
        block = nix_block(FLAKE_CHECKS, "flake-structure")
        self.assertIn("tests/check-flake-structure.py", block)
        result = run_python(TESTS / "check-flake-structure.py")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("flake structure contract: ok", result.stdout)

    # INVENTORY: flake.19.2
    def test_flake_structure_builds_a_canonical_temporary_layout(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_canonical"
        )
        root = contract.canonical()
        try:
            self.assertTrue((root / "modules" / "07-system").is_dir())
            self.assertTrue((root / "modules" / "01-users").is_dir())
            self.assertTrue((root / "modules" / "07-system" / "00-host.nix").is_file())
        finally:
            shutil.rmtree(root, ignore_errors=True)

    # INVENTORY: flake.19.3
    def test_flake_structure_finds_modules_and_hosts_by_name(self):
        contract = load_module(TESTS / "check-flake-structure.py", "check_flake_lookup")
        root = contract.canonical()
        try:
            self.assertEqual(
                contract.flake_structure.find_modules(root, "users"),
                [root / "modules" / "01-users" / "01-user.nix"],
            )
            self.assertEqual(
                contract.flake_structure.find_host(root, "alpha"),
                [root / "modules" / "07-system" / "00-host.nix"],
            )
        finally:
            shutil.rmtree(root, ignore_errors=True)

    # INVENTORY: flake.19.4
    def test_flake_structure_rewrites_hostname_and_state_version(self):
        contract = load_module(TESTS / "check-flake-structure.py", "check_flake_config")
        root = contract.canonical()
        try:
            contract.flake_structure.ensure_configuration(
                root,
                {
                    "hostname": "alpha",
                    "state_version": "26.11",
                    "timezone": "Europe/Amsterdam",
                },
                interactive=False,
            )
            text = (root / "modules" / "07-system" / "01-configuration.nix").read_text()
            self.assertIn('networking.hostName = "alpha";', text)
            self.assertIn('system.stateVersion = "26.11";', text)
        finally:
            shutil.rmtree(root, ignore_errors=True)

    # INVENTORY: flake.19.5
    def test_flake_structure_multiboot_flips_false_to_true(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_multiboot"
        )
        root = contract.canonical()
        try:
            self.assertFalse(
                contract.flake_structure.ensure_multiboot(root, interactive=False)
            )
            contract.write(
                root / "modules" / "07-system" / "00-secureboot.nix",
                """
                    { ... }: { config = { ojuny.multiboot.enable = false; }; }
                """,
            )
            self.assertTrue(
                contract.flake_structure.ensure_multiboot(root, interactive=False)
            )
            text = (root / "modules" / "07-system" / "00-secureboot.nix").read_text()
            self.assertIn("ojuny.multiboot.enable = true;", text)
        finally:
            shutil.rmtree(root, ignore_errors=True)

    # INVENTORY: flake.19.6
    def test_flake_structure_writes_user_and_import_fallbacks(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_fallbacks"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.assertEqual(contract.flake_structure.find_modules(root, "users"), [])
            contract.flake_structure.ensure_users(
                root, "{ ... }: { }\n", interactive=False
            )
            contract.flake_structure.ensure_imports(
                root, ["users", "system-hardware"], interactive=False
            )
            self.assertTrue((root / "modules" / "00-user.nix").is_file())
            imports = (root / "modules" / "00-imports.nix").read_text()
            self.assertIn("self.modules.nixos.users", imports)
            self.assertIn("self.modules.nixos.system-hardware", imports)

    # INVENTORY: flake.19.7
    def test_flake_structure_writes_the_facter_report(self):
        contract = load_module(TESTS / "check-flake-structure.py", "check_flake_facter")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            contract.flake_structure.ensure_facter(root, "{}\n", interactive=False)
            self.assertTrue((root / "modules" / "facter.json").is_file())

    # INVENTORY: flake.20.5
    def test_fixed_paths_gate_prints_ok_when_the_tree_is_clean(self):
        result = run_python(TESTS / "check-fixed-paths.py")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.strip(), "fixed-path gate: ok")

    # INVENTORY: flake.21.4
    def test_runtime_deps_gate_prints_ok_on_success(self):
        result = run_python(TESTS / "check-runtime-deps.py")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.strip(), "runtime-deps gate: ok")

    # INVENTORY: flake.22.1
    def test_module_tree_check_copies_the_source_into_a_writable_work_dir(self):
        block = nix_block(FLAKE_CHECKS, "module-tree-current")
        self.assertIn("cp -r ${source} work", block)
        self.assertIn("chmod -R u+w work", block)

    # INVENTORY: flake.22.2
    def test_module_tree_check_regenerates_the_document(self):
        block = nix_block(FLAKE_CHECKS, "module-tree-current")
        self.assertIn("sh scripts/gen-module-tree.sh", block)
        regenerated = regenerated_module_tree()
        self.assertTrue(
            regenerated.startswith(
                "<!-- Generated by scripts/gen-module-tree.sh. Do not edit by hand. -->"
            )
        )

    # INVENTORY: flake.22.3
    def test_module_tree_check_diffs_the_regenerated_document(self):
        block = nix_block(FLAKE_CHECKS, "module-tree-current")
        self.assertIn(
            "diff -u ${source}/docs/module-tree.md docs/module-tree.md", block
        )
        self.assertEqual(
            regenerated_module_tree(),
            (ROOT / "docs" / "module-tree.md").read_text(encoding="utf-8"),
        )

    # INVENTORY: tests.1.1
    def test_hardware_check_loads_the_generator_and_compares_tables(self):
        checker, generator = hardware_modules()
        text = (
            ROOT / "modules" / "backend" / "01-system" / "10-hardware-profile.nix"
        ).read_text()
        self.assertEqual(checker.parse_table(text), generator.HARDWARE_PROFILES)
        self.assertEqual(checker.parse_gpu_profiles(text), generator.GPU_PROFILES)
        self.assertEqual(checker.parse_aliases(text), generator.VENDOR_ALIASES)

    # INVENTORY: tests.1.8
    def test_hardware_dropdown_starts_with_auto_and_lists_supported_profiles(self):
        checker, _ = hardware_modules()
        text = (
            ROOT / "modules" / "backend" / "01-system" / "10-hardware-profile.nix"
        ).read_text()
        page = (ROOT / "modules" / "07-system" / "09-facter.nix").read_text()
        rows = checker.parse_table(text)
        gpu = checker.parse_gpu_profiles(text)
        supported = checker.supported_profiles(rows, gpu)
        synthetic = (
            '# @option widget = "facter"; label = "Hardware profile"; choices = [ %s ];\n'
            % " ".join(f'"{value}"' for value in ["auto", *supported])
        )
        choices = checker.parse_choices(synthetic)
        self.assertEqual(choices[0], "auto")
        self.assertEqual(choices[1:], supported)
        self.assertIsNone(checker.parse_choices(page))
        self.assertIn('widget = "facter"', page)
        self.assertIn('ojuny.hardware.profile = "auto"', page)

    # INVENTORY: tests.1.9
    def test_hardware_surface_go_fixture_selects_the_untested_profile(self):
        _, generator = hardware_modules()
        fixture = json.loads(
            (ROOT / "tests" / "fixtures" / "facter-surface-go.json").read_text()
        )
        surface = generator.detect_profile(fixture)
        self.assertEqual(surface["vendor"], "microsoft")
        self.assertEqual(surface["profile"], "microsoft-surface-go")
        self.assertEqual(surface["state"], "untested")

    # INVENTORY: tests.1.10
    def test_hardware_gpu_fixtures_and_missing_cards(self):
        checker, generator = hardware_modules()
        for name, (cards, expected) in checker.GPU_FIXTURES.items():
            detection = generator.detect_profile(checker.gpu_report(cards))
            self.assertEqual(detection["gpu"]["layout"], expected, name)
        for cards in (None, []):
            detection = generator.detect_profile(checker.gpu_report(cards))
            self.assertEqual(detection["gpu"]["layout"], "unknown")

    # INVENTORY: tests.1.11
    def test_hardware_dell_hybrid_selects_the_nvidia_variant(self):
        _, generator = hardware_modules()
        dell = generator.detect_profile(hardware_fixture("dell-hybrid"))
        self.assertEqual(dell["profile"], "dell-xps-15-9520-nvidia")
        self.assertTrue(dell["gpu"]["managed"])
        self.assertEqual(dell["gpu"]["busIds"]["nvidia"], "PCI:1:0:0")

    # INVENTORY: tests.1.12
    def test_hardware_dell_intel_only_selects_the_base_profile(self):
        _, generator = hardware_modules()
        dell = generator.detect_profile(hardware_fixture("dell-intel"))
        self.assertEqual(dell["profile"], "dell-xps-15-9520")

    # INVENTORY: tests.1.13
    def test_hardware_framework_and_lenovo_fixtures_detect_as_recorded(self):
        _, generator = hardware_modules()
        self.assertEqual(
            generator.detect_profile(hardware_fixture("framework"))["profile"],
            "framework-12-13th-gen-intel",
        )
        self.assertEqual(
            generator.detect_profile(hardware_fixture("lenovo-t14"))["profile"],
            "lenovo-thinkpad-t14-intel-gen1",
        )
        self.assertEqual(
            generator.detect_profile(hardware_fixture("yoga"))["profile"],
            "lenovo-yoga-7-14ARH7-amdgpu",
        )
        self.assertEqual(
            generator.detect_profile(hardware_fixture("lenovo-version"))["vendor"],
            "lenovo",
        )

    # INVENTORY: tests.1.14
    def test_hardware_unknown_product_and_auto_skips_unsupported(self):
        _, generator = hardware_modules()
        unknown = generator.detect_profile(hardware_fixture("unknown"))
        self.assertEqual(unknown["profile"], "unmatched")
        self.assertEqual(unknown["state"], "unmatched")
        unsupported = hardware_fixture("unsupported")
        self.assertIsNone(generator.selected_profile(unsupported, "auto"))
        self.assertEqual(
            generator.selected_profile(unsupported, "samsung-np900x3c"),
            "samsung-np900x3c",
        )

    # INVENTORY: tests.1.15
    def test_hardware_check_prints_the_summary_on_success(self):
        result = run_python(TESTS / "check-hardware-profile.py", "--root", ROOT)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertRegex(
            result.stdout,
            r"check-hardware-profile: ok \(\d+ rows, \d+ supported, Surface Go -> microsoft-surface-go\)",
        )

    # INVENTORY: tests.2.1
    def test_bind_args_check_reads_the_binds_module_line_by_line(self):
        checker = load_module(TESTS / "check-bind-args.py", "check_bind_lines")
        self.assertTrue((ROOT / "modules" / "02-core" / "03-binds.nix").is_file())
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_tree(
                root,
                {"modules/02-core/03-binds.nix": 'args = "spawn";\n'},
            )
            self.assertEqual(checker.check(root), [])

    # INVENTORY: tests.2.4
    def test_bind_args_plain_strings_pass(self):
        checker = load_module(TESTS / "check-bind-args.py", "check_bind_plain")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_tree(
                root,
                {"modules/02-core/03-binds.nix": 'args = "--class foo";\n'},
            )
            self.assertEqual(checker.check(root), [])

    # INVENTORY: tests.3.1
    def test_settings_options_scans_nested_module_files(self):
        checker = load_module(
            TESTS / "check-settings-options.py", "check_settings_tree"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_tree(
                root,
                {"modules/nested/deeper/control.nix": """
                        /* @option widget = "packages"; label = "Packages"; */
                        environment.systemPackages = [ pkgs.git ] ++ extra;
                    """},
            )
            errors = checker.check(root)
        self.assertTrue(any("control.nix" in error for error in errors), errors)

    # INVENTORY: tests.3.4
    def test_settings_options_plain_package_list_passes(self):
        checker = load_module(
            TESTS / "check-settings-options.py", "check_settings_packages"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_tree(
                root,
                {"modules/control.nix": """
                        /* @option widget = "packages"; label = "Packages"; */
                        environment.systemPackages = [ pkgs.git ];
                    """},
            )
            self.assertEqual(checker.check(root), [])

    # INVENTORY: tests.3.5
    def test_settings_options_explicit_unit_passes_any_label(self):
        checker = load_module(
            TESTS / "check-settings-options.py", "check_settings_unit"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_tree(
                root,
                {"modules/control.nix": """
                        /* @option widget = "spin"; label = "Mystery"; unit = "s"; */
                    """},
            )
            self.assertEqual(checker.check(root), [])

    # INVENTORY: tests.4.1
    def test_overflow_mock_answers_the_five_queries(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        for query in (
            "get all-monitors",
            "get tags",
            "get all-clients",
            "get layouts",
            "watch all-tags",
        ):
            self.assertIn(query, text)

    # INVENTORY: tests.4.2
    def test_overflow_mock_records_dispatches_and_updates_state(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn("OJUNY_TEST_DISPATCH_LOG", text)
        self.assertIn("\"setlayout,tile\") printf 'T\\n'", text)

    # INVENTORY: tests.4.3
    def test_overflow_below_threshold_asserts_no_cache_and_no_dispatch(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn('[ ! -f "$cache" ]', text)
        self.assertIn('[ ! -s "$tmp/dispatch" ]', text)

    # INVENTORY: tests.4.4
    def test_overflow_threshold_asserts_cached_layout_and_one_dispatch(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn('[ "$(cat "$cache")" = "tile" ]', text)
        self.assertIn('[ "$(tail -n 1 "$tmp/dispatch")" = "setlayout,monocle" ]', text)

    # INVENTORY: tests.4.5
    def test_overflow_drop_asserts_restore_dispatch_and_cache_removal(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn('[ "$(tail -n 1 "$tmp/dispatch")" = "setlayout,tile" ]', text)
        self.assertIn('[ ! -f "$cache" ]', text)

    # INVENTORY: tests.4.6
    def test_overflow_floating_clients_do_not_change_the_result(self):
        self.run_overflow()
        text = OVERFLOW_TEST.read_text(encoding="utf-8")
        self.assertIn("OJUNY_TEST_FLOATING=2", text)
        self.assertIn("is_floating", text)

    # INVENTORY: tests.5.1
    def test_bootorder_simulates_firmware_tools_from_a_temporary_path(self):
        self.run_bootorder()
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        for tool in ("efibootmgr", "findmnt", "lsblk", "blkid"):
            self.assertIn(f"bin/{tool}", text)
        self.assertIn('export PATH="$WORK/bin:$PATH"', text)

    # INVENTORY: tests.5.2
    def test_bootorder_puts_both_ojuny_entries_first_for_every_permutation(self):
        result = self.run_bootorder()
        self.assertIn("all scenarios passed", result.stdout)
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        self.assertIn('run_scenario "windows, ojuny, recovery" WOR ORW', text)
        self.assertIn('run_scenario "recovery before ojuny" ROW ORW', text)

    # INVENTORY: tests.5.3
    def test_bootorder_keeps_external_entries_in_their_positions(self):
        self.run_bootorder()
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        self.assertIn("U | N | X | S)", text)
        self.assertIn("moved from position", text)

    # INVENTORY: tests.5.4
    def test_bootorder_second_run_writes_no_new_order(self):
        self.run_bootorder()
        self.assertIn(
            "second run reordered again", BOOTORDER_TEST.read_text(encoding="utf-8")
        )

    # INVENTORY: tests.5.5
    def test_bootorder_inserts_and_reports_entries_missing_from_the_order(self):
        self.run_bootorder()
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        self.assertIn("Ojuny entries missing from BootOrder", text)
        self.assertIn('grep -qF "Ojuny entries missing from BootOrder"', text)

    # INVENTORY: tests.5.6
    def test_bootorder_reports_and_drops_stale_entries(self):
        self.run_bootorder()
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        self.assertIn("dropping missing entries: $stale", text)
        self.assertIn('run_stale_scenario "stale entry in BootOrder"', text)

    # INVENTORY: tests.5.7
    def test_bootorder_install_mode_restores_and_inserts_above_internal(self):
        self.run_bootorder()
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        self.assertIn("OJUNY_BOOTORDER_MODE=install", text)
        self.assertIn('run_install_scenario "install: new entry at top"', text)

    # INVENTORY: tests.5.8
    def test_bootorder_recovery_disabled_scenarios_ignore_recovery(self):
        self.run_bootorder()
        text = BOOTORDER_TEST.read_text(encoding="utf-8")
        self.assertIn(
            'run_scenario "recovery disabled, windows, ojuny, usb" WOU OWU false', text
        )

    # INVENTORY: tests.5.9
    def test_bootorder_prints_the_success_line(self):
        result = self.run_bootorder()
        self.assertEqual(result.stdout.strip().splitlines()[-1], "all scenarios passed")

    # INVENTORY: tests.6.1
    def test_flake_structure_creates_canonical_and_flat_repositories(self):
        contract = load_module(TESTS / "check-flake-structure.py", "check_flake_trees")
        root = contract.canonical()
        try:
            self.assertTrue(
                (root / "modules" / "07-system" / "00-imports.nix").is_file()
            )
            self.assertTrue(
                (root / "modules" / "07-system" / "01-configuration.nix").is_file()
            )
            self.assertTrue((root / "modules" / "01-users" / "01-user.nix").is_file())
        finally:
            shutil.rmtree(root, ignore_errors=True)
        with tempfile.TemporaryDirectory() as directory:
            flat = Path(directory)
            contract.write(flat / "modules" / "sample.nix", "{ ... }: { }\n")
            self.assertTrue((flat / "modules" / "sample.nix").is_file())

    # INVENTORY: tests.6.2
    def test_flake_structure_lookup_returns_users_and_host_files(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_lookup2"
        )
        root = contract.canonical()
        try:
            users = contract.flake_structure.find_modules(root, "users")
            host = contract.flake_structure.find_host(root, "alpha")
            self.assertEqual(users, [root / "modules" / "01-users" / "01-user.nix"])
            self.assertEqual(host, [root / "modules" / "07-system" / "00-host.nix"])
        finally:
            shutil.rmtree(root, ignore_errors=True)

    # INVENTORY: tests.6.3
    def test_flake_structure_rewrites_configuration_in_place(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_config2"
        )
        root = contract.canonical()
        try:
            path = root / "modules" / "07-system" / "01-configuration.nix"
            contract.flake_structure.ensure_configuration(
                root,
                {
                    "hostname": "alpha",
                    "state_version": "26.11",
                    "timezone": "Europe/Amsterdam",
                },
                interactive=False,
            )
            text = path.read_text()
            self.assertIn('networking.hostName = "alpha";', text)
            self.assertIn('system.stateVersion = "26.11";', text)
        finally:
            shutil.rmtree(root, ignore_errors=True)

    # INVENTORY: tests.6.4
    def test_flake_structure_ensure_facter_writes_the_report(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_facter2"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            contract.flake_structure.ensure_facter(root, "{}\n", interactive=False)
            self.assertTrue((root / "modules" / "facter.json").is_file())

    # INVENTORY: tests.6.5
    def test_flake_structure_ensure_host_writes_a_new_host_file(self):
        contract = load_module(TESTS / "check-flake-structure.py", "check_flake_host")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            contract.flake_structure.ensure_host(
                root, "beta", "/home/user/repos/nix-flake", interactive=False
            )
            path = root / "modules" / "00-host.nix"
            self.assertTrue(path.is_file())
            self.assertIn("flake.nixosConfigurations.beta", path.read_text())

    # INVENTORY: tests.6.6
    def test_flake_structure_multiboot_returns_false_then_true(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_multiboot2"
        )
        root = contract.canonical()
        try:
            self.assertFalse(
                contract.flake_structure.ensure_multiboot(root, interactive=False)
            )
            contract.write(
                root / "modules" / "07-system" / "00-secureboot.nix",
                "{ ... }: { config = { ojuny.multiboot.enable = false; }; }\n",
            )
            self.assertTrue(
                contract.flake_structure.ensure_multiboot(root, interactive=False)
            )
        finally:
            shutil.rmtree(root, ignore_errors=True)

    # INVENTORY: tests.6.7
    def test_flake_structure_ensure_users_writes_the_fallback(self):
        contract = load_module(TESTS / "check-flake-structure.py", "check_flake_users")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            contract.flake_structure.ensure_users(
                root, "{ ... }: { }\n", interactive=False
            )
            self.assertTrue((root / "modules" / "00-user.nix").is_file())

    # INVENTORY: tests.6.8
    def test_flake_structure_ensure_imports_inserts_both_references(self):
        contract = load_module(
            TESTS / "check-flake-structure.py", "check_flake_imports"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            contract.flake_structure.ensure_imports(
                root, ["users", "system-hardware"], interactive=False
            )
            text = (root / "modules" / "00-imports.nix").read_text()
            self.assertIn("self.modules.nixos.users", text)
            self.assertIn("self.modules.nixos.system-hardware", text)

    # INVENTORY: tests.6.9
    def test_flake_structure_prints_the_contract_line(self):
        result = run_python(TESTS / "check-flake-structure.py")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.strip(), "flake structure contract: ok")

    # INVENTORY: tests.7.1
    def test_fixed_paths_scans_every_python_and_shell_script(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "tests").mkdir()
            shutil.copy2(
                TESTS / "check-fixed-paths.py", root / "tests" / "check-fixed-paths.py"
            )
            write_tree(
                root,
                {
                    "scripts/first.py": "modules/07-system\n",
                    "scripts/second.sh": "modules/01-users\n",
                },
            )
            result = run_python(root / "tests" / "check-fixed-paths.py", cwd=root)
            self.assertEqual(result.returncode, 1)
            self.assertIn("scripts/first.py:1: modules/07-system", result.stderr)
            self.assertIn("scripts/second.sh:1: modules/01-users", result.stderr)

    # INVENTORY: tests.7.3
    def test_fixed_paths_exempts_lines_naming_the_ssh_test_module(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "tests").mkdir()
            shutil.copy2(
                TESTS / "check-fixed-paths.py", root / "tests" / "check-fixed-paths.py"
            )
            write_tree(
                root,
                {"scripts/exempt.sh": "modules/07-system 00-ssh-test.nix\n"},
            )
            result = run_python(root / "tests" / "check-fixed-paths.py", cwd=root)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("fixed-path gate: ok", result.stdout)

    # INVENTORY: tests.7.5
    def test_fixed_paths_exits_one_on_failure_and_prints_ok_otherwise(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "tests").mkdir()
            shutil.copy2(
                TESTS / "check-fixed-paths.py", root / "tests" / "check-fixed-paths.py"
            )
            write_tree(root, {"scripts/bad.sh": "12-multiboot.nix\n"})
            failed = run_python(root / "tests" / "check-fixed-paths.py", cwd=root)
            self.assertEqual(failed.returncode, 1)
            self.assertIn("Fixed template paths are not allowed", failed.stderr)
        result = run_python(TESTS / "check-fixed-paths.py")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("fixed-path gate: ok", result.stdout)

    # INVENTORY: tests.8.1
    def test_runtime_deps_finds_wrappers_and_matches_their_braces(self):
        checker = load_module(TESTS / "check-runtime-deps.py", "check_runtime_blocks")
        sample = (
            "pkgs.writeShellApplication {\n"
            '  name = "first";\n'
            "  text = ''\n"
            "    echo { inside a string }\n"
            "  '';\n"
            "}\n"
            "pkgs.writeShellApplication {\n"
            '  name = "second";\n'
            "  text = ''echo }\n"
            "  '';\n"
            "}\n"
        )
        blocks = checker.wrapper_blocks(sample)
        self.assertEqual(len(blocks), 2)
        self.assertLess(blocks[0][0], blocks[0][1])
        self.assertLess(blocks[1][0], blocks[1][1])
        self.assertEqual(checker.wrapper_blocks((ROOT / "flake.nix").read_text()), [])

    # INVENTORY: tests.8.4
    def test_runtime_deps_wrapper_declaring_pkgs_python3_passes(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "tests").mkdir()
            shutil.copy2(
                TESTS / "check-runtime-deps.py",
                root / "tests" / "check-runtime-deps.py",
            )
            write_tree(
                root,
                {
                    "scripts/uses-python.sh": "#!/bin/sh\npython3 -V\n",
                    "flake.nix": """
                        {
                          outputs = { self, pkgs }: {
                            packages.x86_64-linux.sample = pkgs.writeShellApplication {
                              name = "sample";
                              runtimeInputs = [ pkgs.python3 ];
                              text = ''
                                ${builtins.readFile ./scripts/uses-python.sh}
                              '';
                            };
                          };
                        }
                    """,
                },
            )
            result = run_python(root / "tests" / "check-runtime-deps.py", cwd=root)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("runtime-deps gate: ok", result.stdout)

    # INVENTORY: tests.8.5
    def test_runtime_deps_skips_python_scripts_read_through_readfile(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "tests").mkdir()
            shutil.copy2(
                TESTS / "check-runtime-deps.py",
                root / "tests" / "check-runtime-deps.py",
            )
            write_tree(
                root,
                {
                    "scripts/helper.py": "import sys\n",
                    "flake.nix": """
                        {
                          outputs = { self, pkgs }: {
                            packages.x86_64-linux.sample = pkgs.writeShellApplication {
                              name = "sample";
                              text = ''
                                ${builtins.readFile ./scripts/helper.py}
                              '';
                            };
                          };
                        }
                    """,
                },
            )
            result = run_python(root / "tests" / "check-runtime-deps.py", cwd=root)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("runtime-deps gate: ok", result.stdout)

    # INVENTORY: tests.8.7
    def test_runtime_deps_prints_the_success_line(self):
        result = run_python(TESTS / "check-runtime-deps.py")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.strip(), "runtime-deps gate: ok")

    # INVENTORY: docs.7.3
    def test_settings_options_check_accepts_every_checked_in_module(self):
        result = run_python(TESTS / "check-settings-options.py", "--root", ROOT)
        self.assertEqual(result.returncode, 0, result.stderr)

    # INVENTORY: docs.15.3
    def test_module_tree_listing_matches_the_checked_in_tree(self):
        self.assertEqual(
            regenerated_module_tree(),
            (ROOT / "docs" / "module-tree.md").read_text(encoding="utf-8"),
        )


if __name__ == "__main__":
    unittest.main()
