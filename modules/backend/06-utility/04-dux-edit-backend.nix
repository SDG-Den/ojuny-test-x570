{ ... }: {

  flake.modules.nixos.desktop-dux-edit-backend =
    { lib, ... }:
    {
      options.ojuny.tools.duxEdit = {
        viewMode = lib.mkOption {
          type = lib.types.enum [ "simple" "advanced" ];
          default = "advanced";
          description = "Dux Edit view mode.";
        };
        useMonospace = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Use the monospace font for the editor.";
        };
        fontFamily = lib.mkOption {
          type = lib.types.str;
          default = "";
          description = "Editor font family. Empty uses the theme font.";
        };
        fontSize = lib.mkOption {
          type = lib.types.int;
          default = 14;
          description = "Editor font size.";
        };
        showLineNumbers = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show line numbers.";
        };
        highlightCurrentLine = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Highlight the current line.";
        };
        showMinimap = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Show the minimap.";
        };
        wrapMode = lib.mkOption {
          type = lib.types.enum [ "auto" "on" "off" ];
          default = "auto";
          description = "Line wrapping mode.";
        };
        tabWidth = lib.mkOption {
          type = lib.types.int;
          default = 4;
          description = "Tab width in columns.";
        };
        insertSpaces = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Insert spaces instead of tabs.";
        };
        vimKeys = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enable Vim-style navigation keys.";
        };
        autoSave = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Save changed files automatically.";
        };
        restoreSession = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Restore the previous session on start.";
        };
        closeBehavior = lib.mkOption {
          type = lib.types.enum [ "quit" "background" ];
          default = "quit";
          description = "What closing the window does.";
        };
        spellcheckEnabled = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enable spellcheck.";
        };
        spellcheckLanguage = lib.mkOption {
          type = lib.types.str;
          default = "auto";
          description = "Spellcheck language code, or auto to follow the system locale.";
        };
        spellcheckStrings = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Spellcheck inside strings.";
        };
        highlightEnabled = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enable syntax highlighting.";
        };
        markdownPreviewMode = lib.mkOption {
          type = lib.types.enum [ "off" "split" "stack" "full" ];
          default = "off";
          description = "Markdown preview layout.";
        };
        formatToolbarAdvanced = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show the formatting toolbar in advanced mode.";
        };
        formatToolbarSimple = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Show the formatting toolbar in simple mode.";
        };
        formatToolbar = lib.mkOption {
          type = lib.types.enum [ "toolbar" "top" "bottom" "left" "right" ];
          default = "toolbar";
          description = "Formatting toolbar placement.";
        };
        formatToolbarSearch = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show the formatting toolbar search.";
        };
        themeMode = lib.mkOption {
          type = lib.types.enum [ "auto" "light" "dark" ];
          default = "auto";
          description = "Dux Edit theme mode.";
        };
        interfaceStyle = lib.mkOption {
          type = lib.types.enum [ "expressive" "classic" ];
          default = "expressive";
          description = "Dux Edit interface style.";
        };
        density = lib.mkOption {
          type = lib.types.enum [ "spacious" "comfortable" "compact" "dense" ];
          default = "comfortable";
          description = "Dux Edit interface density.";
        };
      };
    };

  flake.modules.homeManager.dux-edit =
    {
      lib,
      pkgs,
      osConfig ? { },
      ...
    }:
    let
      duxEdit = (osConfig.ojuny.tools or { }).duxEdit or { };
      duxEditPolicy = {
        viewMode = duxEdit.viewMode or "advanced";
        useMonospace = duxEdit.useMonospace or true;
        fontFamily = duxEdit.fontFamily or "";
        fontSize = duxEdit.fontSize or 14;
        showLineNumbers = duxEdit.showLineNumbers or true;
        highlightCurrentLine = duxEdit.highlightCurrentLine or true;
        showMinimap = duxEdit.showMinimap or false;
        wrapMode = duxEdit.wrapMode or "auto";
        tabWidth = duxEdit.tabWidth or 4;
        insertSpaces = duxEdit.insertSpaces or false;
        vimKeys = duxEdit.vimKeys or false;
        autoSave = duxEdit.autoSave or false;
        restoreSession = duxEdit.restoreSession or true;
        closeBehavior = duxEdit.closeBehavior or "quit";
        spellcheckEnabled = duxEdit.spellcheckEnabled or true;
        spellcheckLanguage = duxEdit.spellcheckLanguage or "auto";
        spellcheckStrings = duxEdit.spellcheckStrings or false;
        highlightEnabled = duxEdit.highlightEnabled or true;
        markdownPreviewMode = duxEdit.markdownPreviewMode or "off";
        formatToolbarAdvanced = duxEdit.formatToolbarAdvanced or true;
        formatToolbarSimple = duxEdit.formatToolbarSimple or false;
        formatToolbar = duxEdit.formatToolbar or "toolbar";
        formatToolbarSearch = duxEdit.formatToolbarSearch or true;
        themeMode = duxEdit.themeMode or "auto";
        interfaceStyle = duxEdit.interfaceStyle or "expressive";
        density = duxEdit.density or "comfortable";
      };
    in
    {
      config.home.activation.duxEditSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        DUX_EDIT_POLICY=${lib.escapeShellArg (builtins.toJSON duxEditPolicy)} \
          ${pkgs.python3}/bin/python3 - <<'PY'
        import json
        import os
        import pathlib
        import stat
        import sys
        import tempfile

        config_home = os.environ.get("XDG_CONFIG_HOME") or str(pathlib.Path(os.environ["HOME"]) / ".config")
        path = pathlib.Path(config_home) / "dux/edit/settings.json"
        policy = json.loads(os.environ["DUX_EDIT_POLICY"])
        try:
            with path.open() as handle:
                settings = json.load(handle)
        except FileNotFoundError:
            settings = {}
        except (OSError, json.JSONDecodeError) as error:
            print(f"dux-edit: keeping {path}: {error}", file=sys.stderr)
            raise SystemExit(0)

        if not isinstance(settings, dict):
            print(f"dux-edit: keeping {path}: not a JSON object", file=sys.stderr)
            raise SystemExit(0)

        settings.update(policy)
        path.parent.mkdir(parents=True, exist_ok=True)
        mode = stat.S_IMODE(path.stat().st_mode) if path.exists() and not path.is_symlink() else 0o600
        mode |= stat.S_IWUSR
        descriptor, temporary = tempfile.mkstemp(dir=path.parent, prefix=path.name + ".", suffix=".tmp")
        try:
            with os.fdopen(descriptor, "w") as handle:
                json.dump(settings, handle, indent=2, sort_keys=True)
                handle.write("\n")
            os.chmod(temporary, mode)
            os.replace(temporary, path)
        except BaseException:
            os.unlink(temporary)
            raise
        PY
      '';
    };

}
