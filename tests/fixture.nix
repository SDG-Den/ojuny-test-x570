{ self, inputs, ... }: {

  flake.nixosConfigurations.fixture = import ./fixture-system.nix {
    inherit self inputs;
    system = inputs.fixtureSystem or "x86_64-linux";
  };

}
