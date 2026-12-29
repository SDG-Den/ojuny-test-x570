{ inputs, ... }:
{
  flake.legacyPackages = inputs.nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
    system:
    import inputs.nixpkgs {
      inherit system;
      overlays = [ inputs.nixpkgs-fexwrapped.overlays.default ];
    }
  );

  perSystem = { pkgs, system, ... }:
    let
      platform = import ../../packages/platform-package.nix { inherit inputs pkgs; };
    in
    {
      packages = {
      prepare-repo = pkgs.writeShellApplication {
        name = "prepare-repo";
        runtimeInputs = [ pkgs.python3 ];
        text = ''
          export PYTHONPATH=${../../scripts}''${PYTHONPATH:+:$PYTHONPATH}
          exec python3 ${../../scripts/prepare-repo.py} "$@"
        '';
      };

      seed-home = pkgs.writeShellApplication {
        name = "seed-home";
        runtimeInputs = [
          pkgs.python3
          pkgs.coreutils
        ];
        text = ''
          exec python3 ${../../scripts/seed-home.py} "$@"
        '';
      };

      regenerate-hardware = pkgs.writeShellApplication {
        name = "regenerate-hardware";
        runtimeInputs = [
          pkgs.python3
          pkgs.nixos-install-tools
          pkgs.nixos-facter
          pkgs.util-linux
          pkgs.coreutils
          pkgs.gnused
          pkgs.gnugrep
        ];
        text = ''
          export PYTHONPATH=${../../scripts}''${PYTHONPATH:+:$PYTHONPATH}
          exec python3 ${../../scripts/regenerate-hardware.py} "$@"
        '';
      };

      ojuny-bootorder = pkgs.writeShellApplication {
        name = "ojuny-bootorder";
        runtimeInputs = with pkgs; [
          coreutils
          efibootmgr
          findutils
          gawk
          gnugrep
          gnused
          util-linux
        ];
        text = builtins.readFile ../../modules/backend/01-system/bootorder.sh;
      };

      ojuny-ukify = pkgs.writeShellApplication {
        name = "ukify";
        runtimeInputs = [
          (pkgs.python3.withPackages (ps: [
            ps.cryptography
            ps.pefile
          ]))
          pkgs.binutils
        ];
        text = ''
          exec python3 ${pkgs.systemd.src}/src/ukify/ukify.py "$@" \
            --stub ${pkgs.systemd}/lib/systemd/boot/efi/linuxx64.efi.stub
        '';
      };

      nix-settings-gui = platform.mk inputs.nix-settings-gui "default";
      ojuny-welcome = platform.mk inputs.ojuny-welcome "default";
      nix-regedit = platform.mk inputs.nix-regedit "default";
      nix-shell-gui = platform.mk inputs.nix-shell-gui "default";
      nix-cache-discovery = platform.mk inputs.nix-cache-discovery "default";
      nix-builder-discovery = platform.mk inputs.nix-builder-discovery "default";
      nix-cleaner = platform.mk inputs.nix-cleaner "default";
      simple-nix-update-gui = platform.mk inputs.simple-nix-update-gui "default";
      simple-nix-update-gui-daemon = platform.mk inputs.simple-nix-update-gui "daemon";
      mango = platform.mk inputs.ojuny-desktop.inputs.mangowm "mango";
      dux = platform.mk inputs.ojuny-desktop.inputs.dux-shell "default";
      dms-greeter = platform.mk inputs.dux-greeter "dms-greeter";
      raven = platform.mk inputs.raven "raven";
      ojuny-cli = platform.mk inputs.ojuny-cli "ojuny-cli";
      ojuny-patches-cli = platform.mk inputs.ojuny-cli "ojuny-patches-cli";
      ojuny-manual = platform.mk inputs.ojuny-manual "default";
    };
  };
}
