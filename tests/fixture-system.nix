{ self, inputs, system ? "x86_64-linux" }:
inputs.nixpkgs.lib.nixosSystem {
  inherit system;
  modules = [
    inputs.self.modules.nixos.host-imports
    (import ./fixture-config.nix)
  ];
}
