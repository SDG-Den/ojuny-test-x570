{ inputs, self, ... }:
let
  system = "x86_64-linux";
  pkgs = inputs.nixpkgs.legacyPackages.${system};
in
{
  flake = {
    # The full attribute caches every template package and every system build.
    hydraJobs = {
      ${system} = {
        full =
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
          pkgs.linkFarm "ojuny-template-full" entries;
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
