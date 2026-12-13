{ self, inputs }:
inputs.nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  modules = [
    inputs.self.modules.nixos.host-imports
    (import ./fixture-config.nix)
  ];
}
