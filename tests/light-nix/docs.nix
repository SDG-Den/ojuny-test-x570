{
  lib,
  self,
  inputs,
  ...
}:
{
  perSystem =
    { pkgs, config, ... }:
    let
      cfg = self.nixosConfigurations.fixture.config;
      ojunyCfg = self.nixosConfigurations.ojuny.config;
      source = lib.cleanSource ../..;
      lock = builtins.fromJSON (builtins.readFile ../../flake.lock);
      tools = with pkgs; [
        bash
        coreutils
        ripgrep
        jq
        python3
        gnugrep
        gnused
        gawk
        diffutils
        findutils
        git
        nix
      ];
    in
    {
      checks = {
        # INVENTORY: docs.8.6
        inventory-docs-8-6 =
          pkgs.runCommand "check-docs-8-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              grep -F 'GRUB' modules/07-system/00-secureboot.nix
              grep -F 'GRUB' docs/06-secure-boot.md
              touch $out
            '';
      };
    };
}
