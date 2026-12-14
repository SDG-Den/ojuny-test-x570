{
  description = "ojuny-template build CI target";

  inputs.target.url = "path:../..";
  inputs.nixpkgs.follows = "target/nixpkgs";

  outputs =
    { self, target, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];

      mkFull =
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          lib = pkgs.lib;
          packages = lib.filterAttrs (_: lib.isDerivation) (target.packages.${system} or { });
          systemOutputs = lib.filterAttrs (
            _: configuration: (configuration.config.system.build.toplevel.system or null) == system
          ) (target.nixosConfigurations or { });
          entries =
            lib.mapAttrsToList (name: package: {
              name = "package-${name}";
              path = package;
            }) packages
            ++ lib.mapAttrsToList (name: configuration: {
              name = "system-${name}";
              path = configuration.config.system.build.toplevel;
            }) systemOutputs;
        in
        pkgs.linkFarm "ojuny-template-build-full-${system}" entries;
    in
    {
      hydraJobs = builtins.listToAttrs (
        map (system: {
          name = system;
          value = { full = mkFull system; };
        }) systems
      );
    };
}
