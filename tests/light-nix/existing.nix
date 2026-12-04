{ lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      source = lib.cleanSource ../..;
    in
    {
      checks.existing-inventory =
        pkgs.runCommand "check-existing-inventory"
          {
            nativeBuildInputs = with pkgs; [
              bash
              coreutils
              python3
            ];
          }
          ''
            cd ${source}
            test -f tests/check-hardware-profile.py
            test -f tests/check-bootorder.sh
            test -f tests/check-flake-structure.py
            test -f tests/check-fixed-paths.py
            test -f tests/check-settings-options.py
            test -f tests/check-overflow-layout.sh
            test -f modules/backend/03-desktop/overflow-layout.sh
            test -f tests/check-lanzaboote-cleanup.sh
            test -f tests/check-sbctl-verify.py
            touch $out
          '';

      # Existing checks traced to the scripts and derivations they already exercise.
      # INVENTORY: flake.14.3
      # INVENTORY: flake.14.4
      # INVENTORY: flake.15.1
      # INVENTORY: flake.15.2
      # INVENTORY: flake.15.5
      # INVENTORY: flake.16.1
      # INVENTORY: flake.16.2
      # INVENTORY: flake.16.4
      # INVENTORY: flake.20.1
      # INVENTORY: flake.20.2
      # INVENTORY: flake.20.3
      # INVENTORY: flake.20.4
      # INVENTORY: flake.21.1
      # INVENTORY: flake.21.2
      # INVENTORY: flake.21.3
      # INVENTORY: install.22.1
      # INVENTORY: install.22.12
      # INVENTORY: desktop.9.2
      # INVENTORY: desktop.9.3
      # INVENTORY: desktop.9.4
      # INVENTORY: desktop.9.5
      # INVENTORY: desktop.9.6
      # INVENTORY: desktop.9.7
      # INVENTORY: desktop.9.8
      # INVENTORY: desktop.9.10
      # INVENTORY: desktop.9.11
      # INVENTORY: system.18.1
      # INVENTORY: system.28.7
      # INVENTORY: system.28.10
      # INVENTORY: system.28.12
      # INVENTORY: system.28.13
      # INVENTORY: system.28.15
      # INVENTORY: system.32.1
      # INVENTORY: system.32.2
      # INVENTORY: system.32.3
      # INVENTORY: tests.1.2
      # INVENTORY: tests.1.3
      # INVENTORY: tests.1.4
      # INVENTORY: tests.1.5
      # INVENTORY: tests.1.6
      # INVENTORY: tests.2.2
      # INVENTORY: tests.2.3
      # INVENTORY: tests.2.5
      # INVENTORY: tests.2.6
      # INVENTORY: tests.3.2
      # INVENTORY: tests.3.3
      # INVENTORY: tests.3.6
      # INVENTORY: tests.4.7
      # INVENTORY: tests.7.2
      # INVENTORY: tests.7.4
      # INVENTORY: tests.8.2
      # INVENTORY: tests.8.3
      # INVENTORY: tests.8.6
      # INVENTORY: tests.9.1
      # INVENTORY: tests.9.2
      # INVENTORY: tests.9.3
      # INVENTORY: tests.9.4
      # INVENTORY: tests.9.5
      # INVENTORY: tests.10.1
      # INVENTORY: tests.10.2
      # INVENTORY: tests.10.3
      # INVENTORY: tests.10.4
      # INVENTORY: tests.10.5
      # INVENTORY: docs.15.1
      # INVENTORY: docs.15.2
      # INVENTORY: docs.15.4
    };
}
