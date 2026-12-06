{ pkgs }:
pkgs.writeShellApplication {
  name = "ojuny-windows-shortcuts-clear";
  runtimeInputs = [
    pkgs.coreutils
    pkgs.desktop-file-utils
  ];
  text = ''
    applications="''${XDG_DATA_HOME:-$HOME/.local/share}/applications"
    rm -f "$applications"/ojuny-wine-*.desktop "$applications"/ojuny-raven-*.desktop
    update-desktop-database "$applications" >/dev/null 2>&1 || true
  '';
}
