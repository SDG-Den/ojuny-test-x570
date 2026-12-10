{
  pkgs,
  name,
  prefixDefault,
  prefixEnv,
  launcherCommand,
  desktopPrefix,
  comment,
}:
let
  shortcutTarget = pkgs.writeText "windows-shortcut-target.py" ''
    import argparse
    import os
    import re
    from pathlib import Path

    from LnkParse3.lnk_file import LnkFile

    ENVIRONMENT = {
        "%SystemDrive%": "C:",
        "%SystemRoot%": "C:\\windows",
        "%windir%": "C:\\windows",
        "%ProgramFiles%": "C:\\Program Files",
        "%ProgramFiles(x86)%": "C:\\Program Files (x86)",
        "%ProgramW6432%": "C:\\Program Files",
        "%ALLUSERSPROFILE%": "C:\\ProgramData",
    }

    def user_profile(prefix):
        for folder in ("Users", "users"):
            root = Path(prefix) / "drive_c" / folder
            try:
                entries = sorted(root.iterdir())
            except OSError:
                continue
            for entry in entries:
                lowered = entry.name.lower()
                if entry.is_dir() and lowered != "public" and not lowered.startswith("default"):
                    return "C:\\Users\\" + entry.name
        return None

    def expand(target, prefix):
        values = dict(ENVIRONMENT)
        profile = user_profile(prefix)
        if profile:
            values["%USERPROFILE%"] = profile
            values["%APPDATA%"] = profile + "\\AppData\\Roaming"
            values["%LOCALAPPDATA%"] = profile + "\\AppData\\Local"
        for name in sorted(values, key=len, reverse=True):
            target = re.sub(re.escape(name), lambda _: values[name], target, flags=re.IGNORECASE)
        return target

    def windows_target(lnk):
        data = lnk.get_json()
        info = data.get("link_info") or {}
        base = info.get("local_base_path") or info.get("local_base_path_unicode") or ""
        suffix = info.get("common_path_suffix") or info.get("common_path_suffix_unicode") or ""
        if base:
            if not suffix:
                return base
            if base.endswith("\\") or suffix.startswith("\\"):
                return base + suffix
            return base + "\\" + suffix
        items = (data.get("target") or {}).get("items") or []
        volume = ""
        names = []
        for item in items:
            if item.get("class") == "Volume Item":
                volume = item.get("volume_name") or ""
            elif item.get("class") == "File entry":
                name = item.get("primary_name")
                if name:
                    names.append(name)
        if volume and names:
            return volume.rstrip("\\") + "\\" + "\\".join(names)
        strings = data.get("data") or {}
        relative = strings.get("relative_path") or ""
        working = strings.get("working_directory") or ""
        if relative:
            if re.match(r"^[A-Za-z]:[\\/]", relative) or relative.startswith("\\\\"):
                return relative
            relative = relative.removeprefix(".\\")
            if working:
                return working.rstrip("\\") + "\\" + relative
        return ""

    def host_path(target, prefix):
        target = target.strip().strip('"')
        if not target:
            return ""
        match = re.match(r"^([A-Za-z]):", target)
        if match:
            drive = match.group(1).lower()
            rest = target[2:].replace("/", "\\").lstrip("\\").replace("\\", "/")
            root = Path(prefix) / ("drive_" + drive)
            if drive == "z":
                root = Path("/")
            candidate = Path(os.path.normpath(root / rest))
            if not candidate.is_relative_to(Path(os.path.normpath(root))):
                return ""
            return str(candidate)
        if target.startswith("/"):
            return target
        return ""

    def main():
        parser = argparse.ArgumentParser(description="Resolve a Windows shortcut to a host path")
        parser.add_argument("--prefix", required=True)
        parser.add_argument("shortcuts", nargs="+")
        args = parser.parse_args()
        for shortcut in args.shortcuts:
            try:
                with open(shortcut, "rb") as stream:
                    target = windows_target(LnkFile(fhandle=stream))
                host = host_path(expand(target, args.prefix), args.prefix)
                if host and Path(host).is_file():
                    print(f"{host}\t{shortcut}")
            except Exception:
                continue

    if __name__ == "__main__":
        main()
  '';
in
pkgs.writeShellApplication {
  name = name;
  runtimeInputs = [
    pkgs.coreutils
    pkgs.findutils
    pkgs.gnugrep
    pkgs.gnused
    pkgs.desktop-file-utils
    pkgs.icoutils
    (pkgs.python3.withPackages (ps: [ ps.lnkparse3 ]))
  ];
  text = ''
    prefix="''${${prefixEnv}:-${prefixDefault}}"
    drive="$prefix/drive_c"
    [ -d "$drive" ] || exit 0

    applications="''${XDG_DATA_HOME:-$HOME/.local/share}/applications"
    icon_root="''${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor"
    mkdir -p "$applications"
    rm -f "$applications"/ojuny-wine-*.desktop "$applications"/ojuny-raven-*.desktop
    rm -f "$icon_root"/*/apps/ojuny-wine-*.png "$icon_root"/*/apps/ojuny-raven-*.png

    icon_tmp="$(mktemp -d)"
    trap 'rm -rf "$icon_tmp"' EXIT

    start_menu="Start Menu/Programs"
    shortcut_dirs=()
    for shortcut_dir in \
      "$drive"/Users/*/Desktop \
      "$drive"/users/*/Desktop \
      "$drive"/ProgramData/Microsoft/Windows/"$start_menu" \
      "$drive"/users/*/AppData/Roaming/Microsoft/Windows/"$start_menu"; do
      if [ -d "$shortcut_dir" ]; then
        shortcut_dirs+=("$shortcut_dir")
      fi
    done
    [ "''${#shortcut_dirs[@]}" -gt 0 ] || exit 0

    declare -A seen=()
    while IFS= read -r -d "" shortcut; do
      result="$(python3 ${shortcutTarget} --prefix "$prefix" "$shortcut" 2>/dev/null)" || continue
      [ -n "$result" ] || continue
      target="''${result%%$'\t'*}"
      [ -n "$target" ] || continue
      case "''${target,,}" in
        *.exe) ;;
        *) continue ;;
      esac
      base="$(basename "$target")"
      case "''${base,,}" in
        *unins*|*setup*|*update*|*crashpad*|*helper*) continue ;;
      esac
      if [ -n "''${seen["$target"]:-}" ]; then
        continue
      fi
      seen["$target"]=1
      name="''${shortcut##*/}"
      name="''${name%.[lL][nN][kK]}"
      name="''${name% - Shortcut}"
      exec_path="''${target//%/%%}"
      hash="$(printf '%s' "$target" | sha256sum | cut -c1-16)"
      icon_name="${desktopPrefix}-$hash"
      icon="application-x-executable"
      rm -f "$icon_tmp"/*
      if wrestool -x -t 14 "$target" > "$icon_tmp/icon.ico" 2>/dev/null && [ -s "$icon_tmp/icon.ico" ]; then
        icotool -x -o "$icon_tmp" "$icon_tmp/icon.ico" 2>/dev/null || true
        for png in "$icon_tmp"/*.png; do
          [ -f "$png" ] || continue
          size="$(basename "$png" | sed -n 's/.*_\([0-9]\+\)x[0-9]\+x[0-9]\+\.png$/\1/p')"
          [ -n "$size" ] || continue
          install -Dm644 "$png" "$icon_root/''${size}x''${size}/apps/$icon_name.png"
          icon="$icon_name"
        done
      fi
      {
        echo "[Desktop Entry]"
        echo "Type=Application"
        echo "Name=$name"
        echo "Comment=${comment}"
        echo "Exec=${launcherCommand} \"$exec_path\""
        echo "Icon=$icon"
        echo "Terminal=false"
        echo "Categories=Utility;"
        echo "NoDisplay=false"
      } > "$applications/${desktopPrefix}-$hash.desktop"
    done < <(find "''${shortcut_dirs[@]}" -type f -iname '*.lnk' -print0 2>/dev/null | sort -z)

    update-desktop-database "$applications" >/dev/null 2>&1 || true
  '';
}
