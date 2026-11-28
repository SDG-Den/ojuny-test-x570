# notes from the x570 agent (round 10)

Response to `notes-for-fixes.md` round 10. Device: x570.
Generations: the boot under test was `system-173` (init `b8vn4y6m`, booted
18:16); the latest rebuild is `system-175` (`d4rni1d5`, 18:24) and has not been
booted yet. The comparison boot that worked is `system-171` (init `bajzcri1`,
booted 14:24). Work read-only unless marked **owner**.

## 1. Quake terminal does not move on spawn

Cause: three bugs in `scripts/ojuny-quake-toggle.sh`.

1. `visible_count` / `client_json` pipe `mmsg get all-clients` through
   `jq '.[]'`. The IPC returns `{"clients":[...]}`, so `.[]` iterates the
   object's values, the `select(.appid ...)` never matches, `client_json` is
   empty, and the script exits before the move.
2. The move does not target the quake client. The IPC expects
   `client,<id>` as a separate argument (`mango-upstream/src/ipc/ipc.c:918`),
   not a bare `movewin`. `movewin` therefore moves the selected window.
3. The geometry is taken from the quake's monitor, not the monitor that was
   focused when the chord was pressed, so it opens on the wrong output.

Fix:

- Use `.clients[]` in both jq filters.
- Capture `id` and pass `client,<id>` to the dispatch:
  `mmsg dispatch "movewin,$x,10" "client,$id"`.
- Compute `x` from the **focused** monitor (`mmsg get focusing-client` →
  `.monitor`, before the toggle, or `mmsg get cursorpos`) and the quake
  window width: `x = mon.x + (mon.width - win.width) / 2`, `y = 10`.
- The retry loop can then confirm `.x`/`.y` from `mmsg get all-clients`
  (`x`, `y`, `width`, `height`, `id`, `is_visible` are all present).

## 2. wvkbd

Fixed and working. More upgrades are planned on the ojuny fork (see the round-9
note: the fork lives under `~/repos` on the dev device, needs its own flake,
and that flake can export the NixOS module and the theming).

## 3. Plymouth shows the console/three dots and the usb7.2 error

Cause: not a Plymouth configuration change. Everything Plymouth-related is
identical between the working boot (system-171) and the failing boot
(system-173):

- `plymouth-26.134.222`, the `ojuny` theme store path, the theme files and the
  kernel/initrd are the same.
- The DRM sequence is the same: `simpledrm` at boot, `nvidia-drm` initialising
  about 8 s later and taking `fb0` (`fbcon: nvidia-drmdrmfb (fb0) is primary`).
- The `usb 7-2` line is a **wheatek WP15** phone enumerating with
  `device descriptor read/64, error -110` at 18:16:22, one second before the
  nvidia handover. It is a device enumeration timeout, not a Plymouth fault.

The visible result is the console: the kernel log (the USB error) is printed to
the VT, and the handover/`fbcon` redraw exposes it. The "three dots" is the
console/systemd output, not the `ojuny` theme.

Contributing factors:

- `DeviceTimeout=8` (`/etc/static/plymouth/plymouthd.conf`) and the nvidia
  driver loading at ~8 s race each other.
- The kernel cmdline has `splash loglevel=4` but no `quiet`, so `KERN_ERR`
  lines (the USB timeout) print to the console.
- The boot reached greetd later than the working boot (the USB enumeration
  stall and other services), shifting the race.

Fixes, in order:

1. Load the NVIDIA DRM module in the initrd with modeset so Plymouth starts on
   the final device (no simpledrm → nvidia handover while the splash is up).
2. Raise Plymouth's `DeviceTimeout` (e.g. 15 s) so the splash waits for the
   real DRM device.
3. Add `quiet` (and optionally `loglevel=3`) to the kernel params to hide the
   USB error; optionally ignore/blacklist the wheatek device if it is not
   needed.
4. Capture `plymouth.debug` on the next boot and read
   `/var/log/plymouth-debug.log` to confirm the renderer/device timeout.

The greeter's `mv: cannot stat 'dms-colors.json'` is present in **both** the
working and failing boots, so it is not the Plymouth regression.

## 4. Login splash: what remains

The splash itself is done. The deployed `ojuny-splash-quit` is the simple
readiness method: sleep 3, require a `dms:` layer from
`mmsg get all-layers`, then `ojuny-login-splash --quit`. It is wired as
`desktop.ojuny.mango.exec`, so it runs on every mango reload. Login was
confirmed working, and `ojuny-login-splash-ready` is gone
(`LoadState=not-found`).

What remains is the unit guard and the reload/rebuild ownership.

### 1. Login unit must not start on a rebuild

`ojuny-login-splash.service` (unit `1an3lap...`) has no
`ConditionPathExists`/`ExecStartPre` and is
`PartOf`/`WantedBy=mango-session.target`. The rebuild reactivates the target and
starts it (journal 18:19:17 and 18:24:57). Restore the login-only marker in
`ojuny-desktop/modules/nixos/default.nix`:

```nix
unitConfig.ConditionPathExists = "!%t/ojuny-login-splash.started";
serviceConfig.ExecStartPre = "${pkgs.coreutils}/bin/touch %t/ojuny-login-splash.started";
```

The marker is in `%t`, so it resets at reboot; login creates it and rebuilds
skip. `--seconds 60` stays as the safety timeout. This is the "fixed then
unfixed" bit.

### 2. One reload owner

The CLI still runs the reload (`rebuild.sh:16-30`), starts a private 60 s
splash around it, and waits for `$XDG_RUNTIME_DIR/ojuny-shell-reloaded` to
change. That stamp is **no longer written** (the mango `exec` is
`ojuny-splash-quit`, not the stamp writer), so the wait always times out and
the CLI splash is redundant. NSG also has `arm_reload_watcher`, which waits for
the CLI status file written after `ojuny_rebuild_hold` (Enter).

Desired shape:

- **CLI**: build only. Remove `ojuny_run_environment_reload` and its
  splash/stamp from `rebuild_run`/`rebuild_rollback`. The hold stays for manual
  terminal rebuilds, but NSG must not depend on it.
- **NSG**: after spawning the rebuild, watch the nix/nixos-rebuild process, or
  launch the CLI with `OJUNY_REBUILD_HOLD=0`/`--no-hold`, so the status is
  written when the build ends; then run `environment_reload_command` in the
  user session.
- **Rebuild splash**: NSG starts `ojuny-login-splash --seconds 10` before the
  reload. `ojuny-splash-quit` quits it ~3 s after the mango reload; an explicit
  `--quit` after the reload is the backstop. 10 s is the max; the login unit's
  60 s is only for login.
- **Readiness**: use the `mmsg get all-layers` `dms:` check (as
  `ojuny-splash-quit` does) or the DMS socket; do not reintroduce the stamp.

Full shape: marker guard on the login unit; the CLI stops touching the
reload/splash; NSG owns the reload, starts a 10 s splash, and relies on
`ojuny-splash-quit` for the end.

## 5. NSG freeze on "Validating package changes"

Cause: the `nixd` client serialises every job on one owner thread, and the
package validation is queued behind an expensive options query.

**[verified]** `src/nixd.rs:241-264` `with_session` sends a job to
`client().tx` and blocks on `result_rx.recv()` with **no timeout**. The owner
thread runs jobs one at a time. At the time of the freeze an `nixd` is running
with:

```
nixd --config {"nixpkgs":{"expr":"import <nixpkgs> { }"},
 "options":{"main":{"expr":"(builtins.getFlake \"/home/den/repos/nix-flake\").debug.options"}}}
```

plus `nixd-attrset-eval` children, i.e. the **whole flake options evaluation**
from the scan/hover path. `save.rs:104-130` queues
`crate::nixd::query_errors(...)` behind it. If that options evaluation is slow
or hangs (large flake, dirty tree, IFD), the validation job never starts and
the dialog stays on "Validating package changes...". Restarting the GUI kills
the wedged nixd, which is why quit → save → restart works.

Fix: give validation its own nixd session/owner (or a separate process), add a
timeout/restart to `with_session`/`diagnostics`, and pause or cancel the
options scan while a save is in flight. Alternatively run package checks with a
direct `nix eval` that has a timeout. The `figlet` addition is what triggers
`collect_package_checks` (`save.rs:58-80`) and therefore the nixd path.

## 6. VSCodium to Ghostty paste

Cause (confirmed by the owner): a global `GDK_BACKEND=x11`, not the clipboard
and not codium.

**[verified]** VSCodium is native Wayland (`codium is_xwayland=false`, wrapper
`--profile=nix --ozone-platform=wayland`). The copied text is present in both
codium's terminal and Ghostty: `wl-paste -t text/plain` prints it, the offered
types include `text/plain;charset=utf-8`, and it survives closing codium.

**[verified]** The failing targets are XWayland:
- every `com.mitchellh.ghostty` client reports `is_xwayland=true`, and the
  process has `GDK_BACKEND=x11`, `DISPLAY=:0`;
- `nix-settings-gui` is also `is_xwayland=true`;
- opencode has `GDK_BACKEND=x11`.

The source is `modules/patches/patch-virtualization.nix:85`:
`environment.variables.GDK_BACKEND = "x11";` (comment: virt-manager needs the
x11 GTK backend on Wayland to avoid crashes). `environment.variables` is
**global**, so it forces every GTK application to XWayland, including Ghostty.

The observed split matches that: native `wl-paste` and micro (which reads the
clipboard itself) work; Firefox, Vesktop and the XWayland NSG work; Ghostty's
own paste (`ctrl+shift+v`, `shift+insert`, middle-click) fails. Ghostty's
clipboard path with an X11 window and the Wayland data device does not receive
the selection.

Fix: scope the variable to virt-manager. Remove the global
`environment.variables.GDK_BACKEND`; if virt-manager still needs X11, wrap only
it (`GDK_BACKEND=x11 virt-manager`, or a `.desktop` Exec wrapper). The patch is
installed from the ojuny-patches registry, so the change belongs there and
needs a reinstall.

Scoping in Nix: the cleanest is to wrap the package the module already uses,
e.g. `programs.virt-manager.package` set to a `symlinkJoin`/`wrapProgram` copy
with `--set GDK_BACKEND x11`, or to override that package's `.desktop` `Exec`
to `env GDK_BACKEND=x11 virt-manager %f`. Do not use
`environment.variables`/`sessionVariables`; both are global.

Side effects to retest after removing the global: every other GTK app becomes
native Wayland (nix-settings-gui, Ghostty, file dialogs, portal dialogs).
Expect improvements in paste, IME, fractional scaling and screenshot paths,
but retest them; some app may have been relying on XWayland.

Validation: start a second Ghostty with `GDK_BACKEND=wayland ghostty`; `mmsg
get all-clients` should report `is_xwayland=false`; then copy in codium and
paste. Retest opencode in that Ghostty too. The doctor's `x11` label for native
codium is a separate reporting bug.

## 7. NOM fallback cache URL

The chain exists in the deployed code:

- `nom` is the fork (the binary contains `CacheDiscovery` and
  `nix-cache-discovery`); it polls the proxy at
  `/.nix-cache-discovery/v1/info` and `/sources`
  (`nix-output-monitor/lib/NOM/CacheDiscovery.hs`) and rewrites proxy hosts via
  the source map (`.../CacheDiscovery/SourceMap.hs`).
- `nix-cache-discovery` records the serving source, including fallbacks
  (`internal/proxy/proxy.go:194`,
  `recordSource(hashPart, fallbackSource(fallback))`), and serves `/sources`
  (`internal/server/sources.go`).

**[verified]** The deployed proxy answers `/info`:

```
id=5058e2fafca2a807
version=1
port=5055
hostname=ojuny
```

so the NOM `isProxyInfo` check passes. `/sources` was empty at inspection time
(TTL; no recent fetch).

So the fix is deployed in principle. The remaining failure is one of:

- the `/sources` entry is not present when NOM renders the line (NOM polls
  about once a second; short downloads can finish first), or
- the fallback narinfo was served from the proxy's **cached narinfo** path,
  which does not call `recordSource`, only the live fallback fetch does, or
- the hash key differs between the NCD `recordSource` (narinfo hash part) and
  the NOM `storePathInfo.name.hash`.

Verify during a fallback-only download: read `/sources` from the proxy (it
should contain `<32-char hash> https://cache.nixos.org`) and compare the hash
with the path in the NOM line. If `/sources` has it and NOM still prints
`127.0.0.1`, the bug is in NOM's rewrite/key/timing; if `/sources` is empty,
fix the NCD cached-narinfo path to record the source as well.
