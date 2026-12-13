#!/usr/bin/env python3
"""Check that an external btrfs /home is not rewritten as a root subvolume."""

import importlib.util
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "scripts" / "regenerate-hardware.py"


def load_module():
    spec = importlib.util.spec_from_file_location("regenerate_hardware", SCRIPT)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    module = load_module()

    same_device = """
      fileSystems."/" = {
        device = "/dev/disk/by-uuid/root-uuid";
        fsType = "btrfs";
        options = [ "subvol=@" ];
      };
      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/root-uuid";
        fsType = "btrfs";
        options = [ "subvol=@home" ];
      };
      fileSystems."/nix" = {
        device = "/dev/disk/by-uuid/root-uuid";
        fsType = "btrfs";
        options = [ "subvol=@nix" ];
      };
    """
    rewritten = module.fix_btrfs_subvolumes(same_device)
    if '"subvol=home"' not in rewritten or '"subvol=nix"' not in rewritten:
        print("FAIL: root-device subvolumes were not rewritten")
        return 1

    external = """
      fileSystems."/" = {
        device = "/dev/disk/by-uuid/root-uuid";
        fsType = "btrfs";
        options = [ "subvol=@" ];
      };
      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/home-uuid";
        fsType = "btrfs";
        options = [ "subvol=@home" ];
      };
      fileSystems."/nix" = {
        device = "/dev/disk/by-uuid/root-uuid";
        fsType = "btrfs";
        options = [ "subvol=@nix" ];
      };
    """
    rewritten = module.fix_btrfs_subvolumes(external)
    if '"subvol=@home"' not in rewritten:
        print("FAIL: an external btrfs /home was rewritten")
        return 1
    if '"subvol=nix"' not in rewritten:
        print("FAIL: /nix was not rewritten on the root device")
        return 1

    plain = """
      fileSystems."/" = {
        device = "/dev/disk/by-uuid/root-uuid";
        fsType = "ext4";
      };
      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/home-uuid";
        fsType = "ext4";
      };
    """
    if module.fix_btrfs_subvolumes(plain) != plain:
        print("FAIL: a non-btrfs root was changed")
        return 1

    print("ok: external btrfs /home is not rewritten")
    return 0


if __name__ == "__main__":
    sys.exit(main())
