{ self, inputs, ... }: {

  flake.nixosConfigurations.fixture = import ./fixture-system.nix {
    inherit self inputs;
  };

}
