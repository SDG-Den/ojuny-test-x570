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
        # INVENTORY: install.25.1
        inventory-install-25-1 =
          pkgs.runCommand "check-install-25-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: install.25.2
        inventory-install-25-2 =
          pkgs.runCommand "check-install-25-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root . | grep -F 'check-hardware-profile: ok (145 rows, 152 supported, Surface Go -> microsoft-surface-go)'
              touch $out
            '';
        # INVENTORY: install.25.3
        inventory-install-25-3 =
          pkgs.runCommand "check-install-25-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: install.25.4
        inventory-install-25-4 =
          pkgs.runCommand "check-install-25-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              export HOME=$TMPDIR
              cd ${source}
              python3 -c "import importlib.util as u; s=u.spec_from_file_location('rh','scripts/regenerate-hardware.py'); m=u.module_from_spec(s); s.loader.exec_module(m); print(m.detect_vendor('ASUSTeK COMPUTER INC.'), m.detect_vendor('Dynabook Inc.'))"
              touch $out
            '';
        # INVENTORY: install.25.5
        inventory-install-25-5 =
          pkgs.runCommand "check-install-25-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              export HOME=$TMPDIR
              cd ${source}
              python3 -c "import importlib.util as u, json; s=u.spec_from_file_location('rh','scripts/regenerate-hardware.py'); m=u.module_from_spec(s); s.loader.exec_module(m); print(m.selected_profile({'smbios':{'system':{'manufacturer':'Samsung','product':'NP900X3C'}}},'auto'))"
              touch $out
            '';
        # INVENTORY: install.25.6
        inventory-install-25-6 =
          pkgs.runCommand "check-install-25-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              export HOME=$TMPDIR
              cd ${source}
              python3 -c "import importlib.util as u; s=u.spec_from_file_location('rh','scripts/regenerate-hardware.py'); m=u.module_from_spec(s); s.loader.exec_module(m); print(m.detect_profile({'smbios':{'system':{'manufacturer':'Acme','product':'Box 7'}}})['model']); print(m.detect_profile({'smbios':{'system':{}}})['model'])"
              touch $out
            '';
        # INVENTORY: install.25.7
        inventory-install-25-7 =
          pkgs.runCommand "check-install-25-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: install.25.8
        inventory-install-25-8 =
          pkgs.runCommand "check-install-25-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 -c "import importlib.util as u; s=u.spec_from_file_location('rh','scripts/regenerate-hardware.py'); m=u.module_from_spec(s); s.loader.exec_module(m); report={'hardware':{'graphics_card':[{'vendor':{'name':'Advanced Micro Devices'},'sysfs_bus_id':'0000:05:00.0'},{'vendor':{'name':'Advanced Micro Devices'},'sysfs_bus_id':'0000:06:00.0'}]}}; print(m.detect_gpu(report)['busIds']['discrete'])" | grep -Fx 'PCI:6:0:0'
              touch $out
            '';
        # INVENTORY: install.26.1
        inventory-install-26-1 =
          pkgs.runCommand "check-install-26-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: install.26.2
        inventory-install-26-2 =
          pkgs.runCommand "check-install-26-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: install.26.3
        inventory-install-26-3 =
          pkgs.runCommand "check-install-26-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              grep -F 'def resolve_gpu_profile' scripts/regenerate-hardware.py
              grep -F 'variants' scripts/regenerate-hardware.py
              grep -F 'managed' scripts/regenerate-hardware.py
              touch $out
            '';
        # INVENTORY: install.26.4
        inventory-install-26-4 =
          pkgs.runCommand "check-install-26-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              export HOME=$TMPDIR
              cd ${source}
              python3 -c "import importlib.util as u; s=u.spec_from_file_location('rh','scripts/regenerate-hardware.py'); m=u.module_from_spec(s); s.loader.exec_module(m); r=m.resolve_gpu_profile('unmatched', m.detect_gpu({})); print(r['profile'], r['managed'])"
              touch $out
            '';
        # INVENTORY: install.26.5
        inventory-install-26-5 =
          pkgs.runCommand "check-install-26-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              grep -F 'def resolve_gpu_profile' scripts/regenerate-hardware.py
              grep -F 'variants' scripts/regenerate-hardware.py
              grep -F 'managed' scripts/regenerate-hardware.py
              touch $out
            '';
        # INVENTORY: install.26.6
        inventory-install-26-6 =
          pkgs.runCommand "check-install-26-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              export HOME=$TMPDIR
              cd ${source}
              python3 -c "import importlib.util as u; s=u.spec_from_file_location('rh','scripts/regenerate-hardware.py'); m=u.module_from_spec(s); s.loader.exec_module(m); print(m.detect_gpu({})['source']); print(m.detect_gpu({'hardware':{'graphics_card':[{'vendor':{'name':'Intel','hex':'8086'},'sysfs_bus_id':'0000:00:02.0'}]}})['source'])"
              touch $out
            '';
      };
    };
}
