{ inputs, self, ... }:
{
  flake = {
    nixosModules.default = inputs.ojuny-desktop.nixosModules.default;
    homeManagerModules.default = inputs.ojuny-desktop.homeManagerModules.default;

    deploy.nodes = builtins.mapAttrs (name: configuration: {
      hostname = name;
      sshUser = "root";
      profiles.system = {
        user = "root";
        path = inputs.deploy-rs.lib.${configuration.pkgs.stdenv.hostPlatform.system}.activate.nixos configuration;
      };
    }) (builtins.removeAttrs self.nixosConfigurations [ "fixture" ]);
  };
}
