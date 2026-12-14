{ self, inputs, system ? "x86_64-linux" }:
inputs.nixpkgs.lib.nixosSystem {
  modules = [
    inputs.self.modules.nixos.host-imports
    (import ./fixture-config.nix)
    ({ lib, ... }: {
      nixpkgs.hostPlatform = lib.mkForce system;
    })
  ];
}
