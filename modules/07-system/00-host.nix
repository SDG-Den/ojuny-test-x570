{ self, inputs, ... }:
let
  hostModules = [
    self.modules.nixos.host-imports
    ({ lib, ... }: {
      services.simple-nix-update-gui.flakeUri = lib.mkDefault "path:/home/den/repos/nix-flake";
    })
  ];
in
{

  flake.nixosConfigurations.ojuny = inputs.nixpkgs.lib.nixosSystem {
    modules = hostModules;
  };

  flake.nixosConfigurations.ojuny-aarch64 = inputs.nixpkgs.lib.nixosSystem {
    modules = hostModules ++ [
      ({ lib, ... }: {

        services.simple-nix-update-gui.flakeUri = lib.mkDefault "git+https://github.com/OWNER/REPO?dir=HOST";

        nixpkgs.hostPlatform = lib.mkForce "aarch64-linux";

      })
    ];
  };

}
