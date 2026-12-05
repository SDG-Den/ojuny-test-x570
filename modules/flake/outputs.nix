{ inputs, self, ... }:
let
  system = "x86_64-linux";
  pkgs = inputs.nixpkgs.legacyPackages.${system};
in
{
  flake = {
    # Every package, system and the aggregate full build is its own job.
    hydraJobs = {
      ${system} =
        let
          lib = pkgs.lib;
          packageOutputs = lib.filterAttrs (_: lib.isDerivation) (self.packages.${system} or { });
          systemOutputs = lib.filterAttrs (
            _: configuration: (configuration.pkgs.stdenv.hostPlatform.system or null) == system
          ) (self.nixosConfigurations or { });
          entries =
            lib.mapAttrsToList (name: package: {
              name = "package-${name}";
              path = package;
            }) packageOutputs
            ++ lib.mapAttrsToList (name: configuration: {
              name = "system-${name}";
              path = configuration.config.system.build.toplevel;
            }) systemOutputs;
        in
        packageOutputs
        // lib.mapAttrs' (
          name: configuration: lib.nameValuePair "system-${name}" configuration.config.system.build.toplevel
        ) systemOutputs
        // {
          full = pkgs.linkFarm "ojuny-template-full" entries;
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
