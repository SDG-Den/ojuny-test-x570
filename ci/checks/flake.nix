{
  description = "ojuny-template checks CI target";

  inputs.target.url = "path:../..";
  inputs.nixpkgs.follows = "target/nixpkgs";

  outputs =
    {
      self,
      target,
      nixpkgs,
    }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];

      mkTestFlake =
        system:
        let
          testFlake =
            target.inputs.flake-parts.lib.mkFlake
              {
                self = target // {
                  nixosConfigurations = target.nixosConfigurations // {
                    fixture = testFlake.nixosConfigurations.fixture;
                  };
                };
                inputs = target.inputs // {
                  self = target;
                  fixtureSystem = system;
                };
              }
              {
                systems = [ system ];
                imports = [
                  target.inputs.flake-parts.flakeModules.modules
                  target.inputs.home-manager.flakeModules.home-manager
                  (target.inputs.import-tree ../../modules)
                  ../../tests/fixture.nix
                  ../../tests/light-nix/default.nix
                ];
              };
        in
        testFlake;

      mkFixture = system: (mkTestFlake system).nixosConfigurations.fixture.config.system.build.toplevel;

      mkFull =
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          lib = pkgs.lib;
          checks = (mkTestFlake system).checks.${system};
        in
        pkgs.linkFarm "ojuny-template-checks-full-${system}" (
          lib.mapAttrsToList (name: check: {
            inherit name;
            path = check;
          }) checks
        );
    in
    {
      hydraJobs = builtins.listToAttrs (
        map (system: {
          name = system;
          value = {
            full = mkFull system;
            fixture = mkFixture system;
          };
        }) systems
      );
    };
}
