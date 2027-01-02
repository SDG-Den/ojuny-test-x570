{
  description = "Ojuny template - a NixOS config edited through nix-settings-gui";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nixpkgs-fexwrapped = {
      url = "github:ojuny-project/nixpkgs-fexwrapped";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts.url = "github:hercules-ci/flake-parts";

    import-tree.url = "github:vic/import-tree";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ojuny-desktop = {
      url = "github:ojuny-project/ojuny-desktop";
      inputs.flake-parts.follows = "flake-parts";
      inputs.home-manager.follows = "home-manager";
      inputs.stylix.follows = "stylix";
    };

    ojuny-patches = {
      url = "github:ojuny-project/ojuny-patches";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    raven = {
      url = "github:ojuny-project/raven?ref=nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-greeter = {
      url = "github:duxlabs-dev/dux-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-edit = {
      url = "github:duxlabs-dev/dux-edit";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-icons = {
      url = "github:duxlabs-dev/dux-icons";
      flake = false;
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    refind-nix = {
      url = "github:Daaboulex/refind-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-settings-gui = {
      url = "github:ojuny-project/nix-settings-gui";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    wvkbd = {
      url = "github:ojuny-project/wvkbd";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ojuny-welcome = {
      url = "github:ojuny-project/ojuny-welcome";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-regedit = {
      url = "github:ojuny-project/nix-regedit";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-shell-gui = {
      url = "github:ojuny-project/nix-shell-gui";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    simple-nix-update-gui = {
      url = "github:ojuny-project/simple-nix-update-gui";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    craftapps = {
      url = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    chromium-webapps = {
      url = "github:chobbledotcom/nix-chromium-webapps";
    };

    firefox-addons = {
      url = "git+https://gitlab.com/rycee/nur-expressions";
      flake = false;
    };

    ojuny-cli = {
      url = "github:ojuny-project/ojuny-cli";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vgit = {
      url = "github:ojuny-project/vgit";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ojuny-manual = {
      url = "github:ojuny-project/ojuny-manual";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cache-discovery = {
      url = "github:ojuny-project/nix-cache-discovery";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-builder-discovery = {
      url = "github:ojuny-project/nix-builder-discovery";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nom-cache-discovery = {
      url = "github:ojuny-project/nom-cache-discovery";
    };
    nix-cleaner = {
      url = "github:ojuny-project/nix-cleaner";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-connect = {
      url = "github:ojuny-project/nix-connect";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    deploy-rs = {
      url = "github:serokell/deploy-rs";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-anywhere = {
      url = "github:numtide/nixos-anywhere";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kcd = {
      url = "github:bethropolis/kcd/e24fe0d7c710c6b5b5c61bb87ff496999205072e";
      flake = false;
    };

    dux-plugins = {
      url = "github:duxlabs-dev/dux-plugins/6ce8fb82a0df080cc927eef9140e2711b64ef6ea";
      flake = false;
    };

    desktop-scratchpad = {
      url = "github:ojuny-project/desktop-scratchpad";
    };

    obunny-desktop = {
      url = "github:ojuny-project/obunny-desktop";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.stylix.follows = "stylix";
      inputs.flake-parts.follows = "flake-parts";
      inputs.wvkbd.follows = "wvkbd";
    };
    ojuny-pro-desktop = {
      url = "github:ojuny-project/ojuny-pro-desktop";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.stylix.follows = "stylix";
      inputs.flake-parts.follows = "flake-parts";
      inputs.home-manager.follows = "home-manager";
    };

  };

  outputs =
    inputs@{ ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { ... }: {
        imports = [
          (inputs.import-tree ./modules)
          inputs.flake-parts.flakeModules.modules
          inputs.home-manager.flakeModules.home-manager
        ];

        systems = [
          "x86_64-linux"
          "aarch64-linux"
        ];
      }
    );
}
