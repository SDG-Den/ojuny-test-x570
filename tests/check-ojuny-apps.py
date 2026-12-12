#!/usr/bin/env python3
"""Check the Ojuny-owned application and desktop page shapes."""

import argparse
import pathlib
import sys


def require(text, needle, path, errors):
    if needle not in text:
        errors.append(f"{path}: missing {needle}")


def forbid(text, needle, path, errors):
    if needle in text:
        errors.append(f"{path}: must not contain {needle}")


def check(root):
    root = pathlib.Path(root)
    errors = []
    office = (root / "modules/05-applications/03-office.nix").read_text()
    vesktop = (root / "modules/05-applications/04-vesktop.nix").read_text()
    steam = (root / "modules/05-applications/05-steam.nix").read_text()
    screenshot = (root / "modules/05-applications/07-screenshot.nix").read_text()
    qr = (root / "scripts/ojuny-capture-qr").read_text()
    accessibility = (root / "modules/07-system/08-accessibility.nix").read_text()
    accessibility_backend = (root / "modules/backend/01-system/08-accessibility-backend.nix").read_text()
    fastfetch = (root / "modules/backend/02-core/08-terminal-backend.nix").read_text()
    terminal = (root / "modules/02-core/08-terminal.nix").read_text()
    raven = (root / "modules/backend/05-applications/08-appimage-raven-backend.nix").read_text()
    appimage = (root / "modules/05-applications/08-appimage.nix").read_text()
    wine = (root / "modules/backend/05-applications/08-appimage-wine-backend.nix").read_text()
    shortcuts = (root / "packages/windows-shortcuts.nix").read_text()
    mangosettings = (root / "modules/03-desktop/02-mangosettings.nix").read_text()

    forbid(office, "craftAll", "03-office.nix", errors)
    require(office, "figcraft.enable = false", "03-office.nix", errors)
    require(office, "craft-anything.enable = false", "03-office.nix", errors)
    require(office, 'itemType = "string"', "03-office.nix", errors)
    require(office, "apps.figcraft.enable", "03-office.nix", errors)
    require(office, "apps.craft-anything.enable", "03-office.nix", errors)

    require(vesktop, "autostart", "04-vesktop.nix", errors)
    require(vesktop, "vesktop --start-minimized", "04-vesktop.nix", errors)
    require(steam, "autostart", "05-steam.nix", errors)
    require(steam, "steam -silent", "05-steam.nix", errors)

    require(screenshot, '"SUPER"', "07-screenshot.nix", errors)
    require(screenshot, '"ALT"', "07-screenshot.nix", errors)
    require(screenshot, "Super+Alt+Q", "07-screenshot.nix", errors)
    forbid(qr, "--sensitive", "ojuny-capture-qr", errors)
    require(qr, "wl-copy", "ojuny-capture-qr", errors)

    require(accessibility, "ydotool click 0xC0", "08-accessibility.nix", errors)
    require(accessibility, "ydotool click 0xC1", "08-accessibility.nix", errors)
    require(accessibility, "ydotool click 0xC2", "08-accessibility.nix", errors)
    forbid(accessibility, "ydotool click 0x00", "08-accessibility.nix", errors)

    for label in ("Shell", "Terminal", "Terminal Font", "Disk", "Board"):
        marker = f'key = "'
        found = False
        for line in fastfetch.splitlines():
            if marker in line and label in line and "key =" in line:
                value = line.split('"')[1]
                found = any(ord(char) > 127 for char in value)
                break
        if not found:
            errors.append(f"08-terminal-backend.nix: {label} key has no icon glyph")
    require(fastfetch, "├󰓡 Swap", "08-terminal-backend.nix", errors)
    require(fastfetch, "├󰌽 Kernel", "08-terminal-backend.nix", errors)
    require(fastfetch, "Local Repo", "08-terminal-backend.nix", errors)
    require(fastfetch, "Remote Repo", "08-terminal-backend.nix", errors)
    require(fastfetch, "Ojuny Base", "08-terminal-backend.nix", errors)
    require(fastfetch, 'text = "git -C', "08-terminal-backend.nix", errors)
    forbid(fastfetch, 'command = "git -C', "08-terminal-backend.nix", errors)
    require(fastfetch, "cudaSupport = true", "08-terminal-backend.nix", errors)
    require(fastfetch, 'show_gpu_info = "On"', "08-terminal-backend.nix", errors)
    require(fastfetch, 'if [ "$EUID" -eq 0 ]', "08-terminal-backend.nix", errors)
    require(fastfetch, 'exec ${pkgs.coreutils}/bin/rm "$@"', "08-terminal-backend.nix", errors)
    require(fastfetch, 'rm = "${rmShim}/bin/rm";', "08-terminal-backend.nix", errors)
    forbid(fastfetch, 'rm = "rmtrash";', "08-terminal-backend.nix", errors)

    require(mangosettings, 'itemType = "string"', "02-mangosettings.nix", errors)
    require(terminal, "lib.getExe shell", "08-terminal.nix", errors)
    forbid(terminal, '/bin/${lib.getName shell}', "08-terminal.nix", errors)
    browser = (root / "modules/backend/02-core/06-browser-backend.nix").read_text()
    require(browser, "seed-firefox-extension-storage", "06-browser-backend.nix", errors)
    require(browser, "seed-extension-storage", "06-browser-backend.nix", errors)
    firefox_storage = (root / "scripts/seed-firefox-extension-storage.sh").read_text()
    require(
        firefox_storage,
        "browser-extension-data/sponsorBlocker@ajay.app",
        "seed-firefox-extension-storage.sh",
        errors,
    )
    require(
        firefox_storage,
        '"alreadyInstalled":true',
        "seed-firefox-extension-storage.sh",
        errors,
    )
    chromium_storage = (root / "scripts/seed-extension-storage.cc").read_text()
    require(chromium_storage, '"alreadyInstalled"', "seed-extension-storage.cc", errors)
    require(chromium_storage, '"userID"', "seed-extension-storage.cc", errors)
    accessibility = (root / "modules/07-system/08-accessibility.nix").read_text()
    tray = (root / "scripts/ojuny-osk-tray.py").read_text()
    require(accessibility, "services.ojuny-wvkbd", "08-accessibility.nix", errors)
    require(accessibility, "colors = self.colors config.lib.stylix.colors", "08-accessibility.nix", errors)
    require(accessibility, "maxWidth = osk.maxWidth", "08-accessibility.nix", errors)
    require(accessibility, "triggerApps = osk.triggerApps", "08-accessibility.nix", errors)
    development = (root / "modules/patches/patch-development.nix").read_text()
    require(development, '"directory":"${flakeRoot}"', "patch-development.nix", errors)
    require(accessibility, "ojuny-osk-toggle", "08-accessibility.nix", errors)
    require(tray, 'IconName = "input-keyboard"', "ojuny-osk-tray.py", errors)
    require(tray, "IconPixmap = status_icon_pixmaps()", "ojuny-osk-tray.py", errors)
    require(accessibility, "ojuny.accessibility.onScreenKeyboard.enable = false;", "08-accessibility.nix", errors)
    require(accessibility, "ojuny.accessibility.onScreenKeyboard.auto = false;", "08-accessibility.nix", errors)
    require(
        accessibility_backend,
        'default = false;\n            description = "Install and run the themed wvkbd on-screen keyboard.";',
        "08-accessibility-backend.nix",
        errors,
    )
    require(
        accessibility_backend,
        'default = false;\n            description = "Show the keyboard when a text field takes focus',
        "08-accessibility-backend.nix",
        errors,
    )
    contract = (root / "docs/12-flake-module-contract.md").read_text()
    require(contract, "nix-connect is not Ojuny-specific", "12-flake-module-contract.md", errors)
    require(contract, "Matching-ISO fallback when absent", "12-flake-module-contract.md", errors)
    require(contract, "bundled `ojuny-bootorder` helper", "12-flake-module-contract.md", errors)
    require(contract, "Omni-compatibility is not guaranteed", "12-flake-module-contract.md", errors)
    require(raven, "--execution=native --exit-code-fd=3", "08-appimage-raven-backend.nix", errors)
    require(raven, "Guest exit code:", "08-appimage-raven-backend.nix", errors)
    require(raven, "cfg = config.ojuny.windows;", "08-appimage-raven-backend.nix", errors)
    require(raven, 'cfg.engine == "raven"', "08-appimage-raven-backend.nix", errors)
    require(appimage, 'choices = [ "none" "wine" "raven" ]', "08-appimage.nix", errors)
    require(appimage, 'ojuny.windows.engine = "none";', "08-appimage.nix", errors)
    require(appimage, 'ojuny.windows.vstAsio = false;', "08-appimage.nix", errors)
    require(wine, "wineWow64Packages.stableFull", "08-appimage-wine-backend.nix", errors)
    require(wine, "WINEARCH=win64", "08-appimage-wine-backend.nix", errors)
    require(wine, "WINEFSYNC=1", "08-appimage-wine-backend.nix", errors)
    require(wine, "dosdevices/z:", "08-appimage-wine-backend.nix", errors)
    require(wine, "dosdevices/d:", "08-appimage-wine-backend.nix", errors)
    require(wine, 'ln -sfn "$HOME" "$profile"', "08-appimage-wine-backend.nix", errors)
    require(wine, "winetricks", "08-appimage-wine-backend.nix", errors)
    require(wine, "quicktime72", "08-appimage-wine-backend.nix", errors)
    require(wine, "setup_dxvk.sh install", "08-appimage-wine-backend.nix", errors)
    require(wine, "d3d12core.dll", "08-appimage-wine-backend.nix", errors)
    require(wine, "syswow64", "08-appimage-wine-backend.nix", errors)
    require(wine, "wineasio", "08-appimage-wine-backend.nix", errors)
    require(wine, "pipewire.jack", "08-appimage-wine-backend.nix", errors)
    require(wine, ".ojuny-deps", "08-appimage-wine-backend.nix", errors)
    require(wine, "ojuny-wine-cmd", "08-appimage-wine-backend.nix", errors)
    require(wine, "ojuny-wine-powershell", "08-appimage-wine-backend.nix", errors)
    require(wine, "ojuny-wine-regedit", "08-appimage-wine-backend.nix", errors)
    require(wine, "ojuny-wine-restart", "08-appimage-wine-backend.nix", errors)
    require(wine, "snd-virmidi", "08-appimage-wine-backend.nix", errors)
    require(wine, "ojuny-wine-refresh", "08-appimage-wine-backend.nix", errors)
    require(wine, "winemenubuilder.exe=d", "08-appimage-wine-backend.nix", errors)
    require(wine, "msvcp140=b", "08-appimage-wine-backend.nix", errors)
    require(shortcuts, "Start Menu/Programs", "windows-shortcuts.nix", errors)
    require(shortcuts, "wrestool", "windows-shortcuts.nix", errors)
    forbid(wine, "ojuny-raven-report", "08-appimage-wine-backend.nix", errors)
    if "dms ipc call virtualKeyboard toggle" in accessibility:
        errors.append("08-accessibility.nix: the DMS virtual keyboard bind is still present")
    return errors


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", required=True)
    args = parser.parse_args()
    errors = check(args.root)
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
