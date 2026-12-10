{ pkgs }:
pkgs.writeShellApplication {
  name = "ojuny-windows-shortcuts-clear";
  runtimeInputs = [
    pkgs.coreutils
    pkgs.desktop-file-utils
  ];
  text = ''
    applications="''${XDG_DATA_HOME:-$HOME/.local/share}/applications"
    icon_root="''${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor"
    rm -f "$applications"/ojuny-wine-*.desktop "$applications"/ojuny-raven-*.desktop
    rm -f "$icon_root"/*/apps/ojuny-wine-*.png "$icon_root"/*/apps/ojuny-raven-*.png
    update-desktop-database "$applications" >/dev/null 2>&1 || true
  '';
}
