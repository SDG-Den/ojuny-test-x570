# 03 - Host setup

Spec for the setup script that turns the template into a working config for a
given machine. It generates `hardware.nix` and `user.nix` and wires a host into
the flake.

## 1. Goals

- A forked template becomes bootable with minimal manual editing.
- All machine-specific and personal data is produced by the script, never
  committed by hand.
- The generated `user.nix` is an ordinary `.nix` module with `@menu` /
  `@option` comments, so it shows up in the settings GUI. The generated
  `hardware.nix` has no `@menu` header and is never a menu (D5, D6a).

## 2. What the script generates

1. The `system-hardware` and `system-bootloader` modules - filesystems, swap,
   kernel modules, CPU microcode, host platform. Generated from
   `nixos-generate-config --show-hardware-config`, or copied from
   `/etc/nixos/hardware-configuration.nix` when already on NixOS. When the
   installer uses a second drive as `/home`, the mounted home filesystem is
   recorded as `fileSystems."/home"` and the primary user directory is
   normalized before the module is written. The install
   path also writes the discovered `facter.json` from `nixos-facter`; the
   `regenerate-hardware` script writes the discovered
   `system-hardware-quirks` module with the selected `nixos-hardware` profile.
   When no module exists, the fallback is `modules/00-hardware.nix`,
   `modules/facter.json` and `modules/backend/00-hardware-quirks.nix`. These
   generated files are not templated (D13a).
2. The `users` module - the primary account and home-manager home, templated
   then filled by the script. The generated Users page can add more accounts
   and their home-manager entries. The fallback is `modules/00-user.nix`.
   Prompts for:
   - username (default `user`, D17)
   - description / full name
   - groups (default `networkmanager`, `wheel`, D15a)
   - shell (default zsh, D15a)
   - password (hashed via `mkpasswd -m yescrypt` or `-m sha-512`)
   - optional SSH authorized keys (paste, repeatable)
   - `home.stateVersion` only; `system.stateVersion` is written once and never
     exposed or prompted (D15a)
   - the temporary `system-ssh-test` module is never generated and is not
     imported for any username; SSH access for the test rig is an explicit
     host edit, and the module is removed before release
3. Host wiring - the single host imports the pages it uses plus the generated
   files, and `flake.nix` registers `nixosConfigurations.<hostname>`. All
   system-specific settings live in the system directory; making a second
   system means replicating and editing that directory (D13a).

## 3. Prompt flow

1. Clear the screen and print instructions for forking the template.
2. Ask for the git URL of the user's fork.
3. List the branches in the fork with `git ls-remote --heads` and ask which
   branch to use, defaulting to the repository default on an empty answer. Any
   listed name or free text is accepted, and an empty answer keeps the default.
   Pass `--branch <name>` or set `OJUNY_BRANCH` to skip the prompt. A non-empty
   branch is checked with `git check-ref-format --branch`; an invalid name stops
   the script with exit 2. An unreachable fork URL lists no branches and does not
   fail.
4. Ask where to clone it, defaulting to `~/repos/nix-flake`.
5. Clone the fork at the chosen branch, then run `generate-hw`, `generate-user`
   and `create-new-system` with `--force` against the clone. `generate-hw` writes
   the discovered `facter.json` when `nixos-facter` is available, or
   `modules/facter.json` when no report exists.
6. Ask whether to rebuild and reboot, rebuild only, or do neither. On rebuild,
   run `nixos-rebuild boot --flake <clone>#<host> --sudo` (D16).

## 4. Safety

- One fork holds one branch per device. Each device clones the branch named in
  the setup prompt, and `factory-reset --branch <name>` resets from a named
  branch of the same fork, so machines share a fork without sharing a branch. A
  second fork is not required.
- A branch name is accepted only if `git check-ref-format --branch` accepts it;
  an invalid name is refused before anything is cloned. An unreachable fork URL
  produces an empty branch list rather than an error.
- Never overwrite an existing `hardware.nix` or `user.nix` without an explicit
  confirmation flag.
- Refuse to embed a plaintext password; store only the hash.
- Keep every generated value out of the tracked defaults so a fresh fork
  contains no personal data.
- The generated files are tracked in the fork, never in the upstream template.
  `modules/facter.json` stays tracked: a git flake only exposes tracked files,
  and the hardware report must remain visible to the flake.
- The upstream template is not a fork. If the clone keeps the upstream
  `origin`, the user's commits stay local by design: `git push` is rejected by
  the upstream repository, while `git pull` still syncs. This is a supported
  workflow for testing. Point `origin` at a fork to push.

## 5. Requirements

- `git` must be available on `PATH`; the script clones your fork with it.
- `python3` is supplied by the setup app wrapper and runs
  `scripts/flake_structure.py`; it is not required on the host.
- `nix-command` and `flakes` must be enabled before running the installer,
  for example `nix run github:ojuny-project/ojuny-template#setup`. On a fresh install
  they are off and every flake command fails with `experimental Nix feature
  'nix-command' is disabled`; enable them in `nix.conf`
  (`experimental-features = nix-command flakes`).
- The script calls `nix build` to pre-build the compiled targets one at a time
  before the rebuild it offers; that rebuild runs `nixos-rebuild`, which
  enables the flake features internally and does not accept
  `--extra-experimental-features`. The flag is needed for the `nix build`
  calls and the `nix run` that starts the installer.
- `nixos-generate-config` (from the NixOS install) is assumed present when the
  script runs on NixOS. When running on a non-NixOS Nix install, the script
  must fall back to reading an existing `hardware-configuration.nix` or ask the
  user to supply hardware data.
- `nixos-facter` must be on `PATH` for `generate-hw` and
  `regenerate-hardware` to write `facter.json`. The setup app provides it
  through its `generate-hw` wrapper. `nixos-facter` needs root; `generate-hw`
  runs it with `sudo` when it is not already root, and keeps the existing
  report if the probe cannot run.

## 6. Packaging

- Location: `scripts/setup.sh` (portable bash), exposed as `nix run .#setup` via
  a `perSystem` app that wraps the script with the needed tools (`git`,
  `nixos-generate-config`, `nixos-facter`, `nixos-rebuild`, `mkpasswd`, `nix`,
  `python3`)
  (D14a). The clone target defaults to `~/repos/nix-flake` and can be changed
  with the prompt or the `OJUNY_CLONE_DIR` environment variable.

## 7. Interaction with the GUI

- The generated `users` module carries `@menu` / `@option` comments so the user
  can manage accounts and per-user home-manager settings in the GUI. The
  generated `system-hardware` module has no `@menu` header and never appears
  (D5, D6a).
- After user and host generation, setup runs the template's `seed-home` app to
  write `~/.config/nix-settings-gui/config.json` with `flake_path`,
  `terminal_command` and `rebuild_command`. The config has no
  `reload_dms_on_rebuild` key.
- The `system-facter` page is the Hardware profile page. It has the profile
  dropdown, read-only detected model, profile and state controls, and the
  effective GPU layout and source. The generated `system-hardware-quirks`
  module has no `@menu` header and never appears.
- The script never edits files that the GUI owns (the hand-written page files);
  it only creates the generated file and fills the templates.

## 8. Hardware profiles

`generate-hw` writes the discovered `facter.json` with `nixos-facter`, or
`modules/facter.json` when no report exists. `regenerate-hardware` maps
`smbios.system.manufacturer` and `smbios.system.product` or
`smbios.system.version` to one profile from
`modules/backend/01-system/10-hardware-profile.nix` and writes the discovered
`system-hardware-quirks` module, or
`modules/backend/00-hardware-quirks.nix`, with:

```nix
imports = [ inputs.nixos-hardware.nixosModules.<slug> ];
```

A profile that starts with `ojuny-` imports `self.modules.nixos.<slug>`
instead, for models with no nixos-hardware profile. When the facter report
lists a GPU variant that nixos-hardware splits out, the generator imports the
variant slug. `GPU_PROFILES` in `10-hardware-profile.nix` records the layouts
and variants; `hardware.graphics_card` is optional, so a missing key leaves the
layout `unknown` and the Graphics page falls back to its manual controls.

Both scripts also write one `boot.initrd.luks.devices."<mapper>".device` line
per open LUKS device, using the encrypted parent partition's UUID rather than
the filesystem UUID inside the mapper. This includes encrypted swap, so stage 1
can unlock it without the boot delay or missing-device failure. Lines that the
`nixos-generate-config` output already contains are not duplicated.

`generate-hw` also detects the split boot layout. When `/efi` is mounted and
`/boot` is an XBOOTLDR partition, it writes
`boot.loader.efi.efiSysMountPoint = "/efi"` and
`boot.loader.systemd-boot.xbootldrMountPoint = "/boot"`. When `/boot` is the
ESP, the defaults stay in place.

The Hardware report page (`09-facter.nix`) shows the detected model, profile
and state, the effective GPU layout and its source, and a profile dropdown.
`auto` uses the mapping. A non-`auto` value is honoured even when detection
fails. Apply a dropdown change without a root
`nixos-generate-config` run:

```sh
nix run .#regenerate-hardware -- --profile-only
```

The first run creates the file; stage the discovered path, or
`modules/backend/00-hardware-quirks.nix`, before rebuilding.

`--profile <slug>` forces a profile for one run. An unmatched machine writes no
import and shows `unmatched`; an unsupported machine writes no import and shows
its slug with state `unsupported`. The checked-in table and states are in
`docs/hardware-coverage.md`.

## 9. Resolved decisions

- D6a generated/templated files under `modules/`.
- D13a single system, system-specific settings in the system directory; a
  second system replicates that directory.
- D14a bash script (`scripts/setup.sh`) exposed as `nix run .#setup`.
- D15a `system.stateVersion` written once, never prompted or exposed; default
  groups `networkmanager wheel`; default shell zsh.
- D16 the script offers to run `nixos-rebuild boot` (and optionally reboot) at
  the end; the user can decline.
- D18a `nix-command` and `flakes` must be enabled to run the installer;
  `nixos-rebuild` enables them internally for the rebuild.
