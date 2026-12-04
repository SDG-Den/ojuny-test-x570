{ inputs, self, ... }:
let
  system = "x86_64-linux";
  pkgs = inputs.nixpkgs.legacyPackages.${system};
in
{
  flake = {
    # A system build in hydraJobs would force import-from-derivation during
    # `nix flake check`; the fixture build runs in scripts/check-baseline.sh.
    # The full attribute caches the template packages instead.
    hydraJobs = {
      ${system} = {
        full = pkgs.buildEnv {
          name = "ojuny-template-full";
          paths = builtins.attrValues self.packages.${system};
        };
        checks = self.checks.${system};
      };
    };

    nixosModules.default = inputs.ojuny-desktop.nixosModules.default;
    homeManagerModules.default = inputs.ojuny-desktop.homeManagerModules.default;

    deploy.nodes = builtins.mapAttrs (name: configuration: {
      hostname = name;
      sshUser = "root";
      profiles.system = {
        user = "root";
        path = inputs.deploy-rs.lib.x86_64-linux.activate.nixos configuration;
      };
    }) (builtins.removeAttrs self.nixosConfigurations [ "fixture" ]);
  };
}
