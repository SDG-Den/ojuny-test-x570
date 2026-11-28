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

## 4. Login splash during rebuild and reload after Enter

Two separate mechanisms are running:

- **Login unit starts during rebuild.** `ojuny-login-splash.service` has no
  condition/`ExecStartPre` (`systemctl --user show` is empty) and is
  `PartOf`/`WantedBy=mango-session.target`. During the rebuild the target is
  reactivated, so the unit starts: journal shows "Started Ojuny login splash"
  at 18:19:17 and 18:24:57. The CLI's `ojuny_rebuild_splash_stop_login` only
  runs after the build, so it cannot prevent the start.
- **Reload waits for Enter.** NSG's `run_rebuild`
  (`src/app/save.rs:391-408`) wraps the rebuild as
  `{command}; printf "%s" "$?" > status` and arms `arm_reload_watcher` on that
  file. The command is `sudo ojuny rebuild`, and the CLI calls
  `ojuny_rebuild_hold` ("Press Enter to close...") before it exits, so the
  status file is written only after Enter. The reload therefore runs after
  Enter. The CLI also runs its own reload before the hold
  (`rebuild.sh:144-145`), so the reload happens twice.

Also, the CLI's rebuild splash uses `OJUNY_SPLASH_SECONDS:-60`
(`rebuild.sh:70-79`); the owner wants 10 s for rebuilds, 60 s only for login.

Fixes:

- Give the login unit a guard that a rebuild sets, e.g.
  `ConditionPathExists=!%t/ojuny-rebuilding`, touched by the CLI/NSG before the
  build and removed after, or stop it before `ojuny_rebuild_exec`.
- Set the rebuild splash to 10 s (`OJUNY_SPLASH_SECONDS=10` from NSG, or a
  10 s default for the rebuild path).
- Pick one reload owner. If NSG owns it, watch the nix/nixos-rebuild process
  (as originally designed) or launch the CLI with `OJUNY_REBUILD_HOLD=0` /
  `--no-hold`, so the status file is written when the build ends. Remove the
  CLI reload if NSG runs it; otherwise remove the NSG watcher.
- The CLI now resolves the invoking user's home and runs the reload as that
  user (`ojuny_invoking_home` / `ojuny_as_invoking_user`), so the earlier
  "DMS not found" sudo problem is addressed.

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

Correction: VSCodium is native Wayland (`mmsg get all-clients`:
`codium is_xwayland=false`), and the wrapper passes
`--profile=nix --ozone-platform=wayland`.

**[verified]** `ojuny-clipboard-doctor` while codium owned the clipboard showed
these types:

```
chromium/x-internal-source-rfh-token
text/plain;charset=utf-8
text/plain
UTF8_STRING
TEXT
STRING
chromium/x-source-url
```

and the preview contained the copied text. The clipboard content is therefore
available to a terminal; the failure is on the Ghostty/paste side or in the
ownership handover, not in the source.

Next tests (owner): with codium focused, copy, then in Ghostty run
`wl-paste -t text/plain` and `wl-paste -t 'text/plain;charset=utf-8'`; repeat
after clicking Ghostty. If `wl-paste` prints the text but Ctrl+Shift+V does
not, it is Ghostty's paste. The current persist is
`wl-clip-persist --clipboard both` (changed from `regular`); check whether the
`both` mode or Chromium's source-token ownership is interfering. The doctor
also still labels native codium as `x11`; fix that separately.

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
