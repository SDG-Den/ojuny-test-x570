{ pkgs, duxIconsSrc, tileColor, glyphColor, dataDirs ? [ ] }:
let
  duxIcons = pkgs.buildGoModule {
    pname = "dux-icons";
    version = "0.4.2-unstable-2026-12-18";
    src = duxIconsSrc;
    vendorHash = null;
    subPackages = [ "cmd/dux-icons" ];

    meta = {
      description = "Icon theme generator that follows Material colors";
      homepage = "https://github.com/duxlabs-dev/dux-icons";
      license = pkgs.lib.licenses.mit;
      mainProgram = "dux-icons";
      platforms = pkgs.lib.platforms.linux;
    };
  };
in
pkgs.runCommand "dux-icons-theme" {
  nativeBuildInputs = [ duxIcons ];
  XDG_DATA_DIRS = pkgs.lib.concatStringsSep ":" (map toString dataDirs);
} ''
  export HOME="$TMPDIR/home"
  export XDG_DATA_HOME="$TMPDIR/data"
  export XDG_CACHE_HOME="$TMPDIR/cache"
  mkdir -p "$HOME" "$XDG_DATA_HOME" "$XDG_CACHE_HOME"
  mkdir -p "$out/share/icons"
  ${duxIcons}/bin/dux-icons --out "$out/share/icons/dux-icons" \
    --tile ${pkgs.lib.escapeShellArg tileColor} --glyph ${pkgs.lib.escapeShellArg glyphColor}
''
