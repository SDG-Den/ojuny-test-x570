#!/usr/bin/env python3
"""Check that prepare-repo can prepare a custom clone in place."""

import pathlib
import subprocess
import sys
import tempfile


def main():
    repo = pathlib.Path(__file__).resolve().parent.parent
    script = repo / "scripts" / "prepare-repo.py"

    with tempfile.TemporaryDirectory() as directory:
        root = pathlib.Path(directory)
        (root / "flake.nix").write_text("{ outputs = _: { }; }\n", encoding="utf-8")
        subprocess.run(
            [
                sys.executable,
                str(script),
                "--root",
                str(root),
                "--username",
                "friend",
                "--hostname",
                "friend-pc",
                "--state-version",
                "26.11",
                "--non-interactive",
                "--force",
            ],
            check=True,
        )

        flake = (root / "flake.nix").read_text(encoding="utf-8")
        host = (root / "modules/00-host.nix").read_text(encoding="utf-8")
        user = (root / "modules/00-user.nix").read_text(encoding="utf-8")
        configuration = (root / "modules/00-configuration.nix").read_text(encoding="utf-8")
        imports = (root / "modules/00-imports.nix").read_text(encoding="utf-8")

        if "flake.nixosConfigurations.friend-pc =" not in flake + host:
            raise SystemExit("the in-place preparation did not add the host")
        if "users.users = {" not in user or "\n        friend = {" not in user:
            raise SystemExit("the in-place preparation did not add the user")
        if "shell = pkgs.zsh;" not in user:
            raise SystemExit("the in-place preparation did not default the user shell to zsh")
        if 'networking.hostName = "friend-pc";' not in configuration:
            raise SystemExit("the in-place preparation did not set the hostname")
        if "system-configuration" not in imports or "users" not in imports:
            raise SystemExit("the in-place preparation did not add the imports")

    with tempfile.TemporaryDirectory() as directory:
        root = pathlib.Path(directory)
        (root / "flake.nix").write_text("{ outputs = _: { }; }\n", encoding="utf-8")
        subprocess.run(
            [
                sys.executable,
                str(script),
                "--root",
                str(root),
                "--username",
                "friend",
                "--hostname",
                "friend-pc",
                "--state-version",
                "26.11",
                "--shell",
                "bash",
                "--non-interactive",
                "--force",
            ],
            check=True,
        )
        user = (root / "modules/00-user.nix").read_text(encoding="utf-8")
        if "shell = pkgs.bash;" in user or "shell = pkgs." in user:
            raise SystemExit("prepare-repo wrote a shell line for bash")

    print("ok: prepare-repo prepares a custom clone in place")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
