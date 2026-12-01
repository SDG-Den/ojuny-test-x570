/*
  @menu
  displayname = "Terminal";
  icon = "utilities-terminal-symbolic";
  order = 80;
  description = "Terminal emulator and multiplexer";
  category = "02-Core";
*/

{ self, inputs, ... }: {

  flake.modules.nixos.applications-terminal =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ self.modules.nixos.applications-terminal-backend ];

      config = {
        ojuny.apps.terminal.enable = true;

        # @option widget = "switch"; label = "Powerlevel10k prompt"; group = "Shell"; groupOrder = 20; order = 5; description = "Load the powerlevel10k prompt theme. The package stays installed when disabled.";
        ojuny.apps.terminal.p10k = true;

        # @option widget = "switch"; label = "Custom fastfetch logo"; group = "Fastfetch"; groupOrder = 25; order = 10; description = "Use a custom image for the fastfetch logo instead of the default NixOS logo.";
        ojuny.apps.terminal.fastfetch.customLogo = false;

        # @option widget = "file"; fileDir = "./logos"; fileExtensions = [ ".png" ".jpg" ".jpeg" ".webp" ]; label = "Fastfetch logo image"; group = "Fastfetch"; groupOrder = 25; order = 20; nullable = true; visibleWhen.path = "ojuny.apps.terminal.fastfetch.customLogo"; visibleWhen.equals = true; description = "Image used as the fastfetch logo. Only used when the custom logo switch is on.";
        ojuny.apps.terminal.fastfetch.customLogoPath = null;

        # @option widget = "packages"; label = "Packages"; group = "Packages"; groupOrder = 30; description = "Multiplexers, shell prompt and command line tools.";
        environment.systemPackages = with pkgs; [
          zellij
          tmux
          zsh-powerlevel10k
          zoxide
          eza
          fzf
          bat
          ripgrep
          fd
          rmtrash
          trash-cli
          tldr
          yt-dlp
          try
          fastfetch
        ];

        # Shell
        programs.zsh.enable = lib.any (
          user:
          let
            shell = user.shell or pkgs.bash;
          in
          shell != null && lib.getName shell == "zsh"
        ) (lib.attrValues config.users.users);

        # @option widget = "switch"; label = "Autosuggestions"; group = "Shell"; groupOrder = 20; order = 10; visibleWhen.path = "programs.zsh.enable"; visibleWhen.equals = true;
        programs.zsh.autosuggestions.enable = true;

        # @option widget = "switch"; label = "Async suggestions"; group = "Shell"; order = 20; visibleWhen.path = "programs.zsh.autosuggestions.enable"; visibleWhen.equals = true;
        programs.zsh.autosuggestions.async = true;

        # @option widget = "switch"; label = "Syntax highlighting"; group = "Shell"; order = 30; visibleWhen.path = "programs.zsh.enable"; visibleWhen.equals = true;
        programs.zsh.syntaxHighlighting.enable = true;

        # @option widget = "switch"; label = "oh-my-zsh"; group = "Shell"; order = 40; visibleWhen.path = "programs.zsh.enable"; visibleWhen.equals = true;
        programs.zsh.ohMyZsh.enable = true;

        # @option widget = "list"; label = "oh-my-zsh plugins"; group = "Shell"; order = 50; visibleWhen.path = "programs.zsh.ohMyZsh.enable"; visibleWhen.equals = true;
        programs.zsh.ohMyZsh.plugins = [
          "git"
          "sudo"
        ];

        # @option widget = "spin"; label = "History size"; group = "Shell"; order = 60; step = 1000; unit = "lines"; visibleWhen.path = "programs.zsh.enable"; visibleWhen.equals = true;
        programs.zsh.histSize = 10000;

        # @option widget = "switch"; label = "Safe rm"; group = "Aliases"; groupOrder = 50; order = 1; description = "Move deletions to the freedesktop trash. The rm alias and a session PATH shim send external rm calls from user sessions to rmtrash, including scripts started from a terminal.";
        ojuny.apps.terminal.safeRm = true;

        # Aliases
        # @option widget = "table-attrset"; label = "Aliases"; group = "Aliases"; groupOrder = 50; columns = [ "enable" "value" ]; columnTypes = [ "bool" "str" ];
        ojuny.apps.terminal.aliases = {
          # @table-item label = "ls";
          ls = {
            enable = true;
            value = "eza -al --color=always --group-directories-first --icons=always";
          };
          # @table-item label = "la";
          la = {
            enable = true;
            value = "eza -a --color=always --group-directories-first --icons=always";
          };
          # @table-item label = "ll";
          ll = {
            enable = true;
            value = "eza -l --color=always --group-directories-first --icons=always";
          };
          # @table-item label = "lt";
          lt = {
            enable = true;
            value = "eza -aT --level=4 --color=always --group-directories-first --icons=always";
          };
          # @table-item label = "l.";
          "l." = {
            enable = true;
            value = "eza -a | grep -e '^\\.'";
          };
          # @table-item label = "reloaddux";
          reloaddux = {
            enable = true;
            value = "/run/current-system/sw/bin/ojuny-config --links-only && dms kill && mmsg dispatch spawn_shell,dms run --session";
          };
          # @table-item label = "reloaddms";
          reloaddms = {
            enable = true;
            value = "/run/current-system/sw/bin/ojuny-config --links-only && dms kill && mmsg dispatch spawn_shell,dms run --session";
          };
          # @table-item label = "find";
          find = {
            enable = true;
            value = "fzf --layout=reverse --preview='bat {}'";
          };
          # @table-item label = "..";
          ".." = {
            enable = true;
            value = "cd ..";
          };
          # @table-item label = "...";
          "..." = {
            enable = true;
            value = "cd ../..";
          };
          # @table-item label = "....";
          "...." = {
            enable = true;
            value = "cd ../../..";
          };
          # @table-item label = ".....";
          "....." = {
            enable = true;
            value = "cd ../../../..";
          };
          # @table-item label = "......";
          "......" = {
            enable = true;
            value = "cd ../../../../..";
          };
          # @table-item label = "dir";
          dir = {
            enable = true;
            value = "dir --color=auto";
          };
          # @table-item label = "vdir";
          vdir = {
            enable = true;
            value = "vdir --color=auto";
          };
          # @table-item label = "grep";
          grep = {
            enable = true;
            value = "grep --color=auto";
          };
          # @table-item label = "fgrep";
          fgrep = {
            enable = true;
            value = "fgrep --color=auto";
          };
          # @table-item label = "egrep";
          egrep = {
            enable = true;
            value = "egrep --color=auto";
          };
        };

        # Multiplexer
        # @option widget = "dropdown"; label = "Type"; group = "Multiplexer"; groupOrder = 58; order = 10; choices = [ "tmux" "zellij" "herdr" ]; description = "Backend used by the session list."; applyCommand = "dms ipc call settings set muxType %%val%%";
        desktop.ojuny.dux.settings.muxType = "zellij";

        # @option widget = "switch"; label = "Use custom command"; group = "Multiplexer"; groupOrder = 58; order = 20; applyCommand = "dms ipc call settings set muxUseCustomCommand %%val%%";
        desktop.ojuny.dux.settings.muxUseCustomCommand = false;

        # @option widget = "text"; label = "Custom command"; group = "Multiplexer"; groupOrder = 58; order = 30; visibleWhen.path = "desktop.ojuny.dux.settings.muxUseCustomCommand"; visibleWhen.equals = true; description = "Receives the session name as the first argument."; applyCommand = "dms ipc call settings set muxCustomCommand %%val%%";
        desktop.ojuny.dux.settings.muxCustomCommand = "";

        # @option widget = "text"; label = "Session filter"; group = "Multiplexer"; groupOrder = 58; order = 40; description = "Comma-separated session names to hide. Wrap in slashes for regex."; applyCommand = "dms ipc call settings set muxSessionFilter %%val%%";
        desktop.ojuny.dux.settings.muxSessionFilter = "";

      };
    };

  flake.modules.homeManager.applications-terminal-btop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      # @option widget = "switch"; label = "enable btop"; group = "TUIs"; groupOrder = 56; order = 10;
      programs.btop.enable = true;

      # @option widget = "spin"; label = "Update interval"; group = "TUIs"; groupOrder = 56; order = 20; min = 500; max = 10000; step = 100; unit = "ms"; visibleWhen.path = "programs.btop.enable"; visibleWhen.equals = true;
      programs.btop.settings.update_ms = 1500;

      # @option widget = "switch"; label = "Show GPU"; group = "TUIs"; groupOrder = 56; order = 30; visibleWhen.path = "programs.btop.enable"; visibleWhen.equals = true;
      programs.btop.settings.show_gpu = true;

      stylix.targets.btop.enable = true;
    };

  flake.modules.homeManager.applications-terminal-tuis =
    {
      config,
      lib,
      osConfig ? { },
      ...
    }:
    {
      config = lib.mkIf (osConfig.ojuny.apps.terminal.enable or false) {
        programs.bat.enable = true;
        programs.fzf.enable = true;

        # @option widget = "switch"; label = "lazygit"; group = "TUIs"; groupOrder = 56; order = 40;
        programs.lazygit.enable = true;

        # @option widget = "switch"; label = "Nerd Font icons"; group = "TUIs"; groupOrder = 56; order = 50; visibleWhen.path = "programs.lazygit.enable"; visibleWhen.equals = true;
        programs.lazygit.settings.gui.nerdFonts = true;

        # @option widget = "switch"; label = "Show file tree"; group = "TUIs"; groupOrder = 56; order = 60; visibleWhen.path = "programs.lazygit.enable"; visibleWhen.equals = true;
        programs.lazygit.settings.gui.showFileTree = true;

        # @option widget = "switch"; label = "Auto fetch"; group = "TUIs"; groupOrder = 56; order = 70; visibleWhen.path = "programs.lazygit.enable"; visibleWhen.equals = true;
        programs.lazygit.settings.git.autoFetch = true;

        # @option widget = "switch"; label = "yazi"; group = "TUIs"; groupOrder = 56; order = 80;
        programs.yazi.enable = true;

        # @option widget = "switch"; label = "Show hidden files"; group = "TUIs"; groupOrder = 56; order = 90; visibleWhen.path = "programs.yazi.enable"; visibleWhen.equals = true;
        programs.yazi.settings.mgr.show_hidden = false;

        # @option widget = "switch"; label = "Show symlinks"; group = "TUIs"; groupOrder = 56; order = 100; visibleWhen.path = "programs.yazi.enable"; visibleWhen.equals = true;
        programs.yazi.settings.mgr.show_symlink = false;

        # @option widget = "spin"; label = "Preview width"; group = "TUIs"; groupOrder = 56; order = 110; min = 10; max = 100; unit = "%"; visibleWhen.path = "programs.yazi.enable"; visibleWhen.equals = true;
        programs.yazi.settings.preview.max_width = 70;

        # @option widget = "spin"; label = "Preview height"; group = "TUIs"; groupOrder = 56; order = 120; min = 10; max = 100; unit = "%"; visibleWhen.path = "programs.yazi.enable"; visibleWhen.equals = true;
        programs.yazi.settings.preview.max_height = 70;

        # @option widget = "switch"; label = "zsh integration"; group = "TUIs"; groupOrder = 56; order = 130;
        programs.fzf.enableZshIntegration = true;

        # @option widget = "list"; label = "fzf default options"; group = "TUIs"; groupOrder = 56; order = 140; itemLabel = "Option"; addLabel = "Add option";
        programs.fzf.defaultOptions = [
          "--height=40%"
          "--layout=reverse"
          "--border"
          "--history-size=10000"
        ];

        stylix.targets.bat.enable = true;
        stylix.targets.fzf.enable = true;
        stylix.targets.lazygit.enable = true;
        stylix.targets.yazi.enable = true;
      };
    };

  # Ghostty is installed and configured through home-manager, gated by the
  # system switch above. Every leaf carries an @option so the settings GUI can
  # render and edit it.
  flake.modules.homeManager.applications-terminal-ghostty =
    {
      config,
      lib,
      pkgs,
      osConfig ? { },
      ...
    }:
    {
      config = lib.mkIf (osConfig.ojuny.apps.terminal.enable or false) {
        programs.ghostty = {
          # Derived, no @option: mirrors the system switch.
          enable = true;

          # @option widget = "switch"; label = "bat syntax"; group = "Ghostty"; groupOrder = 60;
          installBatSyntax = true;

          # @option widget = "switch"; label = "zsh integration"; group = "Ghostty";
          enableZshIntegration = true;

          # @option widget = "switch"; label = "Keep default keybinds"; group = "Ghostty";
          clearDefaultKeybinds = false;

          # @option widget = "switch"; label = "systemd service"; group = "Ghostty";
          systemd.enable = true;

          settings = {
            # @option widget = "text"; label = "Command"; group = "Ghostty"; hidden = true;
            command =
              let
                shell = osConfig.users.users.${config.home.username}.shell or pkgs.zsh;
              in
              if lib.isDerivation shell then lib.getExe shell else toString shell;

            # @option widget = "spin"; label = "Scrollback limit"; group = "Ghostty"; min = 0; max = 2000000000; unit = "lines";
            scrollback-limit = 1048576000;

            # @option widget = "slider"; label = "Background opacity"; group = "Ghostty"; min = 0.0; max = 1.0; step = 0.05;
            background-opacity = 0.5;

            # @option widget = "switch"; label = "Clickable links"; group = "Ghostty";
            link-url = true;

            # @option widget = "switch"; label = "Link previews"; group = "Ghostty";
            link-previews = true;

            # @option widget = "switch"; label = "Focus follows mouse"; group = "Ghostty";
            focus-follows-mouse = true;

            # @option widget = "switch"; label = "New windows start in home"; group = "Ghostty";
            window-inherit-working-directory = false;

            # @option widget = "switch"; label = "New tabs inherit directory"; group = "Ghostty";
            tab-inherit-working-directory = true;

            # @option widget = "switch"; label = "New splits inherit directory"; group = "Ghostty";
            split-inherit-working-directory = true;

            # @option widget = "text"; label = "Font family"; group = "Ghostty";
            font-family = "CaskaydiaCove Nerd Font Mono";

            # @option widget = "dropdown"; label = "Window decoration"; group = "Ghostty"; choices = [ "auto" "client" "server" "none" ];
            window-decoration = "none";

            # @option widget = "switch"; label = "Confirm close"; group = "Ghostty";
            confirm-close-surface = false;

            # @option widget = "switch"; label = "GTK single instance"; group = "Ghostty";
            gtk-single-instance = false;

            # @option widget = "dropdown"; label = "Clipboard read"; group = "Ghostty"; choices = [ "ask" "allow" "deny" ];
            clipboard-read = "allow";

            # @option widget = "dropdown"; label = "Clipboard write"; group = "Ghostty"; choices = [ "ask" "allow" "deny" ];
            clipboard-write = "allow";

            # @option widget = "list"; label = "Keybindings"; group = "Ghostty";
            keybind = [
              "alt+up=new_split:up"
              "alt+down=new_split:down"
              "alt+left=new_split:left"
              "alt+right=new_split:right"
              "ctrl+alt+r=reload_config"
              "ctrl+shift+r=reset"
              "ctrl+shift+c=copy_to_clipboard"
              "ctrl+shift+v=paste_from_clipboard"
              "ctrl+a=select_all"
              "shift+left=adjust_selection:left"
              "shift+right=adjust_selection:right"
              "shift+up=adjust_selection:up"
              "shift+down=adjust_selection:down"
            ];
          };
        };
      };
    };

}
