# ojuny-template

ojuny-template is a forkable NixOS flake for a single machine. It is built on
the ojuny-desktop modules and organizes the configuration as settings pages, so
the nix-settings-gui menu can edit each option. The flake supports
`x86_64-linux` and `aarch64-linux`; aarch64 package routing uses
nixpkgs-fexwrapped.

## Status

Status: untested. The flake and the setup script exist, and this page describes
them, but no recorded end-to-end run of the install path exists. No version is
tagged, so pin the repository by commit.

## Requirements

- A GitHub fork of this repository. The setup script clones your fork, not the
  upstream copy.
- NixOS with the `nix-command` and `flakes` experimental features enabled. On a
  fresh install they are off, and every flake command fails.
- `git` on `PATH`.
- `python3` is supplied by the setup app wrapper and does not need to be on
  `PATH`.
- `x86_64-linux` or `aarch64-linux`.
- Disk and memory use are not measured. The pre-build step builds fourteen
  targets one at a time to limit peak memory.

## Install and first run

Fork the repository on GitHub, then run the setup app from the upstream flake:

```console
$ nix run github:ojuny-project/ojuny-template#setup
```

The script asks for the git URL of your fork, lists the branches it finds in
that fork, and asks which branch to use; an empty answer keeps the repository
default. It then asks for a clone location, defaulting to `~/repos/nix-flake`.
Pass `--branch <name>` after the app name or set `OJUNY_BRANCH` to skip the
branch prompt. The branch name is checked with `git check-ref-format --branch`.
It then runs `generate-hw`, `generate-user` and `create-new-system`, which find
the `system-hardware`, `users` and host modules by name and fall back to
`modules/00-hardware.nix`, `modules/00-user.nix` and `modules/00-host.nix`. It
runs the template's own `seed-home` app, which writes
`~/.config/nix-settings-gui/config.json` with the flake path, terminal command
and `sudo ojuny rebuild`; it has no `reload_dms_on_rebuild` key. It adds the
files to git and asks whether to rebuild and reboot, rebuild only, or do
neither. A rebuild pre-builds the compiled targets with `nix build`, then runs
`nixos-rebuild boot`.

When the generated files are written, the script prints
`Your Ojuny configuration is ready in <path>`.

The prompts and failure handling are defined in `scripts/setup.sh` and
`docs/03-host-setup.md`. No verified transcript of a full run exists, so a step
may fail on your hardware.

## Configure

Edit the page that owns the setting. Every file with an `@menu` header becomes
one menu in nix-settings-gui, and the `@option` comments on assignments decide
which controls appear. Apply a change with:

```console
$ sudo nixos-rebuild boot --flake ~/repos/nix-flake#ojuny
```

Do not hand-edit the generated hardware module, because `generate-hw`
overwrites it. `docs/module-tree.md` lists every module file in the tree.

The System page also selects package sources. `Package source` switches every
release tool between building from the flake, downloading the newest release
recorded in the repository's `binary-url.json`, and downloading a named release
from that file. Per-tool overrides and release tags sit under Advanced. The
manual has its own selector and defaults to source because it follows the
rolling repository.

## Limits

- One flake describes one host. Use one fork with one branch per device: the
  setup script clones the branch you name, and `factory-reset --branch` resets
  from a named branch, so each machine can track its own branch of the same
  fork. A second fork or a duplicated system directory is not required.
- Partitioning is manual. The template does not use disko, and the generated
  `hardware.nix` describes an existing layout.
- Secure Boot is an optional post-install step for UEFI with systemd-boot. It
  is not enabled by the installer and is not a security guarantee.
- Multiboot is an optional rEFInd helper, off by default. It adds an "Other
  systems" entry and scans internal drives at boot. The installer enables it
  when another internal system is found. It is UEFI only, and it never resizes
  Windows NTFS.
- Recovery is a switch on the Recovery page, on by default. It builds a signed
  recovery UKI and adds an "Ojuny Recovery" firmware entry that boots the
  installed system without systemd-boot or rEFInd.
- Windows files use one of two optional engines on the App format compatibility
  page. Wine is the stable shared-prefix engine and also installs `winetricks`;
  Raven is the experimental sandboxed runtime with its own prefix. Selecting
  an engine associates `.exe`, `.msi` and `.bat` with it and removes the other
  engine's menu entries. Raven is not guaranteed to run a given program,
  `.bat` support is best-effort, and failed Raven launches open a report dialog.
  Wine writes its output and exit code to the user state directory without a
  dialog. Steam and Proton are unaffected.
- The settings scanner does not reorder keys inside a list, so a setting that
  needs a fixed order must declare it in the module.
- Six patches are pre-included in `modules/patches`: development, docker,
  flatpak, nixshell, remote desktop and virtualization. More can be installed
  with `ojuny-patches`; impermanence is available from the registry.
- Local Nix build concurrency defaults to a hardware-derived `max-jobs` and
  `cores` value from `facter.json` CPU threads and physical memory, with
  conservative fallbacks when the report is missing. The template also caps
  `nix-daemon.service` with derived `MemoryHigh`, `MemoryMax`, `MemorySwapMax`
  and `CPUQuota` limits so an oversized build is contained in the build cgroup
  instead of exhausting the desktop session. Explicit Max build jobs and Cores
  per job settings on the Nix settings page override the derived values.
- The System page selects the kernel. LTS is the default and comes from
  nixpkgs; latest and Zen also come from nixpkgs. CachyOS latest and LTS use
  the `nix-cachyos-kernel` input and its binary cache. Facter uses the kernel
  supplied by the detected nixos-hardware profile and falls back to LTS when
  the profile supplies none. The selector overrides a kernel set by the
  profile; choose Facter to use it. A host can override the selector with
  `lib.mkForce boot.kernelPackages`. Derived Minimal (Experimental) builds a
  custom kernel from a pinned 7.3 base from the detected hardware, the declared
  filesystems and the enabled features. It is built locally, is not cached, and
  can omit hardware support; enable the matching switch on the System page for
  hardware that is not detected. The pinned base is updated only together with
  a backend table update and the derived kernel matrix.

## Documentation

- `docs/module-tree.md`: which module files exist, generated by
  `scripts/gen-module-tree.sh`.
- `docs/03-host-setup.md`: what the setup script generates and prompts for.
- `docs/02-settings-menu.md`: how pages, categories and menu headers are
  organized.
- `docs/04-scope.md`: what is ported from dendrite and what is dropped.
- `docs/05-settings-gui-limitations.md`: what the scanner can and cannot read.
- `docs/06-secure-boot.md`: how to enroll keys on supported UEFI hardware.
- `docs/07-lifecycle.md`: machine handover, factory reset, full reset and
  NixOS generation rollback.
- `docs/08-install-time.md`: install-time benchmark protocol and results.
- `docs/09-multiboot.md`: the optional rEFInd helper for other operating
  systems.
- `docs/10-recovery.md`: the optional recovery UKI and firmware boot order.
- `docs/11-agent.md`: the optional maintenance agent, read-only assistant and
  flake-safe agent CLI.
- `docs/12-flake-module-contract.md`: how install and generation tools find
  modules, the `modules/` fallback, the facter location and the flake location.

## Contributing

Report defects in the repository issue tracker at
<https://github.com/ojuny-project/ojuny-template/issues>. A patch must pass
`sh scripts/check-baseline.sh`, keep generated hardware and account data out of
the diff, and regenerate `docs/module-tree.md` when module files change.

## License

GNU General Public License version 3. See `LICENSE`. The flake builds on
ojuny-desktop, MangoWM, Dux Modular Shell, nixpkgs, home-manager and the other inputs
pinned in `flake.nix`.

