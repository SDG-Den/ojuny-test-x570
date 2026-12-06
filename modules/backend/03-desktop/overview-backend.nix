{ self, ... }:

{
  flake.modules.nixos.desktop-overview-backend =
    { config, lib, pkgs, ... }:
    let
      cfg = config.ojuny.overview;

      overviewTool = pkgs.writeShellApplication {
        name = "ojuny-overview";
        runtimeInputs = [
          pkgs.coreutils
        ];
        text = builtins.readFile ./overview.sh;
      };
    in
    {
      options.ojuny.overview = {
        type = lib.mkOption {
          type = lib.types.enum [
            "overview"
            "jumpmode"
            "workspaces"
            "overcircle"
            "switcher"
          ];
          default = "overview";
          description = "Active overview mode.";
        };

        workspace = {
          type = lib.mkOption {
            type = lib.types.enum [
              "occupied"
              "all"
              "scroll_all"
              "scroll_occupied"
            ];
            default = "occupied";
            description = "Workspace set shown by the workspace overview.";
          };

          keepSeenTags = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Keep workspaces seen while the workspace overview is open, even after they become empty.";
          };
        };

        overcircle = {
          type = lib.mkOption {
            type = lib.types.enum [ "all" "current" ];
            default = "all";
            description = "Window set cycled by overcircle.";
          };
        };

        switcher = {
          type = lib.mkOption {
            type = lib.types.enum [ "current" "all" "all_tag" ];
            default = "all_tag";
            description = "Window set used by the switcher.";
          };
        };
      };

      config = {
        environment.systemPackages = [ overviewTool ];

        environment.etc."ojuny/ojunyoverview".text = ''
          TYPE=${cfg.type}
          WORKSPACE_TYPE=${cfg.workspace.type}
          OVERCIRCLE_TYPE=${cfg.overcircle.type}
          SWITCHER_TYPE=${cfg.switcher.type}
        '';

        desktop.ojuny.mango.global.workspace_overview_occupied_keep_seen_tags =
          if cfg.workspace.keepSeenTags then 1 else 0;
      };
    };
}
