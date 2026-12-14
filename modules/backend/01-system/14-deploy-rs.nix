{ self, inputs, ... }:

{
  flake.modules.nixos.system-deploy-rs =
    { config, lib, pkgs, ... }:
    let
      platform = import ../../../packages/platform-package.nix { inherit inputs pkgs; };
    in
    {
      config = lib.mkIf config.ojuny.network.deploy-rs.enable {
        environment.systemPackages = [
          (platform.mk inputs.disko "disko")
          (platform.mk inputs.deploy-rs "default")
          (platform.mk inputs.nixos-anywhere "default")
          pkgs.git
          pkgs.openssh
        ];

        services.openssh = {
          enable = true;
          settings = {
            PermitRootLogin = "prohibit-password";
            PasswordAuthentication = false;
          };
        };

        networking.firewall.allowedTCPPorts = lib.mkAfter [ 22 ];
      };
    };
}
