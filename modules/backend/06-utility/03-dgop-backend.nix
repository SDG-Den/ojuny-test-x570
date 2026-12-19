{ inputs, ... }: {

  flake.modules.nixos.desktop-dgop-backend =
    { lib, ... }:
    {
      options.ojuny.tools.gop = {
        enable = lib.mkEnableOption "the standalone dgop HTTP API";
        apiPort = lib.mkOption {
          type = lib.types.port;
          default = 63484;
          description = "Port for the dgop HTTP API.";
        };
      };
    };

  flake.modules.homeManager.dux-dgop =
    {
      lib,
      pkgs,
      osConfig ? { },
      ...
    }:
    let
      gop = (osConfig.ojuny.tools or { }).gop or { };
      platform = import ../../../packages/platform-package.nix { inherit inputs pkgs; };
      dgop = platform.mk inputs.ojuny-desktop.inputs.dux-gop "default";
    in
    {
      config.systemd.user.services.dgop = lib.mkIf (gop.enable or false) {
        Unit = {
          Description = "dgop system resource API";
          After = [ "network.target" ];
        };
        Service = {
          ExecStart = "${dgop}/bin/dgop server";
          Environment = "API_PORT=:${toString (gop.apiPort or 63484)}";
          Restart = "on-failure";
          RestartSec = "2";
        };
        Install.WantedBy = [ "default.target" ];
      };
    };

}
