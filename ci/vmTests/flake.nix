{
  description = "ojuny-template VM tests CI target";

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

          testFlake = target.inputs.flake-parts.lib.mkFlake {
            self = target // {
              nixosConfigurations = target.nixosConfigurations // {
                fixture = testFlake.nixosConfigurations.fixture;
              };
            };
            inputs = target.inputs // { self = target; fixtureSystem = system; };
          } {
            systems = [ system ];
            imports = [
              target.inputs.flake-parts.flakeModules.modules
              target.inputs.home-manager.flakeModules.home-manager
              (target.inputs.import-tree ../../modules)
              ../../tests/fixture.nix
              ../../tests/heavy-nix/lifecycle.nix
            ];
          };

          tests = lib.filterAttrs (name: _: lib.hasPrefix "lifecycle-" name) testFlake.checks.${system};
        in
        pkgs.linkFarm "ojuny-template-vmTests-full-${system}" (
          lib.mapAttrsToList (name: test: { inherit name; path = test; }) tests
        );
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
