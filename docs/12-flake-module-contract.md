# 12 - Flake module contract

Ojuny tools find files by the flake module they declare, not by a directory
under the template. A fork may keep `modules/07-system/`, flatten everything
into `modules/`, or use its own nested layout.

## Modules

| Generated content | Module name | Fallback when no module exists |
| --- | --- | --- |
| System settings | `flake.modules.nixos.system-configuration` | `modules/00-configuration.nix` |
| User account | `flake.modules.nixos.users` | `modules/00-user.nix` |
| Host imports | `flake.modules.nixos.host-imports` | `modules/00-imports.nix` |
| Hardware | `flake.modules.nixos.system-hardware` | `modules/00-hardware.nix` |
| Bootloader | `flake.modules.nixos.system-bootloader` | same hardware file |
| Hardware quirks | `flake.modules.nixos.system-hardware-quirks` | `modules/backend/00-hardware-quirks.nix` |
| Host | `flake.nixosConfigurations.<host>` | `modules/00-host.nix` |
| Facter report | no module | `modules/facter.json` |
| Multiboot switch | `ojuny.multiboot.enable` | no fallback; the feature stays off |
| Live image base | `flake.modules.nixos.liveimg-base` | none; required by `ojuny-liveimg` |

The live image base lives in the template backend, for example
`modules/backend/liveimg.nix`. It imports the modules the live image keeps and
excludes the build-host hardware and the ordinary install boot layout.
`ojuny-liveimg` reads it directly and stops when it is missing.

When a module exists, the tool rewrites that file and keeps its name and
location. When it does not exist, the tool writes the fallback under
`modules/`.

The facter report is found anywhere in the flake. If none exists,
`modules/facter.json` is used.

The imports module may live anywhere. The tool adds
`self.modules.nixos.<name>` to its first `imports = [ ... ];` list. The
fallback imports file defines `flake.modules.nixos.host-imports`.

## Selection

If more than one file declares the same module, an interactive caller is
asked to choose. Installer and unattended callers are non-interactive and
select the first sorted path. `prepare-repo` has `--select` for an explicit
choice.

## Applications

A template may expose its preparation as `nix run` applications. An installer
built for the template uses these applications when present and falls back to
its bundled preparation when absent. The bundled fallback is shaped to the
template that ISO was built with, so a fork that keeps that shape can remove
the applications and still install with its matching ISO.

nix-connect is not Ojuny-specific. It recognizes an Ojuny template only when
both `prepare-repo` and `regenerate-hardware` are present, and it uses both to
install the template remotely. Its generic install path is not shaped to an
arbitrary Ojuny template. `ojuny-bootorder` is optional.

Omni-compatibility is not guaranteed. An installer that was not built with the
template's shape needs the template's own applications.

| Application | Purpose | Matching-ISO fallback when absent |
| --- | --- | --- |
| `prepare-repo` | Prepare a clone in place: write the user, host, configuration and imports. | The matching ISO writes the user, host and configuration modules with its bundled shape. |
| `regenerate-hardware` | Write the hardware and bootloader modules for the target. | The matching ISO runs `nixos-generate-config` and writes the hardware and bootloader modules with its bundled shape. |
| `seed-home` | Seed `~/.config/nix-settings-gui/config.json` for the installed user. | No config is written. |
| `ojuny-bootorder` | Save, restore or install the firmware boot order. | The matching ISO uses its bundled `ojuny-bootorder` helper. |

`prepare-repo` accepts `--root`, `--username`, `--fullname`,
`--hashed-password`, `--shell`, `--hostname`, `--state-version`,
`--clone-relative`, `--timezone`, `--locale`, `--keymap`, `--force` and
`--non-interactive`. A custom install omits `--template`; the application
prepares `--root` in place. The bundled install passes `--template` to copy a
store template into an empty root.

`regenerate-hardware` accepts `--root`, `--target-root`, `--firmware`,
`--boot-device` and `--extra-boot-config`. A `/home` filesystem mounted below
`--target-root` is recorded as `fileSystems."/home"`. When that device differs
from the root device, its btrfs subvolume option is left unchanged.

`seed-home` is optional for a template. This template exposes it and the setup
route runs it after generation. It accepts required `--home`, `--flake-path`,
`--username`, `--hostname` and `--shell` arguments, creates
`<home>/.config/nix-settings-gui/config.json` and writes `flake_path`, a
`terminal_command` using the given shell (or `bash`), and
`rebuild_command = "sudo ojuny rebuild"`. It does not write
`reload_dms_on_rebuild` or legacy reload keys and does not chown.

`ojuny-bootorder` uses the installer's existing environment contract:
`OJUNY_BOOTORDER_MODE`, `OJUNY_BOOT_MOUNT`, `OJUNY_RECOVERY_ENABLED` and
`OJUNY_BOOTORDER_PREVIOUS`.

A template that needs different preparation exposes the application and keeps
that preparation in its own repository. When an application exists, it is
preferred. When it is absent, an ISO built with the same template shape uses
its bundled fallback. An installer that was not built with that shape, such as
nix-connect, needs the applications.


## Flake location

`ojuny.repoPath` is the single source of truth for the installed flake
location. It defaults to `repos/nix-flake` under the primary user's home. The
system projects it to `/etc/ojuny/flake-path`; tools that need the installed
flake read that file. Do not hardcode another location.

## Flake upstream

Every template declares its own upstream URL through `ojuny.flakeUpstream` in
its generated configuration module. Maintainers of a custom template set that
value to their own mainline repository; forks inherit it unchanged.

When non-empty, the shared configuration backend projects the value to
`/etc/ojuny/flake-upstream` as one URL followed by a newline, mode `0644`.
When empty, the file is omitted. The value is not a git remote and remains
available for plain file copies with no `.git` directory.

Tools resolve upstream as: explicit `upstream` git remote, host direct fork
parent metadata, `/etc/ojuny/flake-upstream` for the installed flake, saved
selection, then manual entry. No repository organization or template URL is
hardcoded.

`prepare-repo --upstream-url <url>` writes the value when creating a new
configuration module and preserves an existing assignment when the argument is
omitted.

## Constraints

- Follow `docs/05-settings-gui-limitations.md`: annotated options stay in a
  plain attribute set or directly inside `lib.mkIf`. Do not nest options in a
  list, `map`, `forEach`, `lib.mkMerge` or `lib.optionalAttrs`.
- Do not change `nix-settings-gui/src/scan.rs` to descend into lists or apply
  nodes. Change the module shape instead.
- A generated module must still be collected by the fork's flake and imported
  by the host imports module. The fallback files are collected by the template's
  `import-tree ./modules`; a fork with another collection mechanism must keep
  the same module names.
