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

## 4. Login splash: guard and rebuild sequence

The splash itself is done. `ojuny-splash-quit` is the login readiness method:
sleep 3, require a `dms:` layer from `mmsg get all-layers`, then
`ojuny-login-splash --quit`. It is wired as `desktop.ojuny.mango.exec`, so it
runs on every mango reload. Login was confirmed working, and
`ojuny-login-splash-ready` is gone (`LoadState=not-found`).

### Ownership

- **NSG** owns the entire rebuild flow: the rebuild command, the reload
  command, the splash start/end commands, the step order, and the
  unconditional pause at the end.
- **ojuny-template** exposes those settings through its NixOS modules and
  writes NSG's config. It does not set
  `services.ojuny-login-splash.showOnRebuild`.
- **ojuny-login-splash** provides the binary, the unit, the login guard and
  start/stop helpers. `showOnRebuild` stays in its module for standalone use
  with a custom rebuild script.
- **ojuny CLI** builds only. No reload, no splash, no hold, no flags.

### Splash side: guard and `showOnRebuild`

The guard lives in `ojuny-login-splash/nix/module.nix:69-77` and is currently
emitted only when `showOnRebuild` is false
(`lib.mkIf (!cfg.showOnRebuild)`):

```nix
ConditionPathExists = [ "!%t/ojuny-login-splash.started" ];
ExecStartPre = "${pkgs.coreutils}/bin/touch %t/ojuny-login-splash.started";
```

On the NSG path `showOnRebuild` stays false, so there is **no path from a
rebuild activation to the splash**. That is required: with the condition
dropped, `switch-to-configuration` starts the unit on every rebuild (journal
18:19:17 and 18:24:57) and a plain `ojuny rebuild` shows a splash with nothing
to stop it. The device setting
`desktop.ojuny.splash.showOnRebuild = true`
(`modules/03-desktop/02-mangosettings.nix:126-127`, via
`ojuny-desktop/modules/home-manager/default.nix:218-225`) must go; the template
must not set it.

`showOnRebuild = true` remains for standalone deployments (custom rebuild
script, no NSG). In that mode the condition is dropped so the script can start
the unit on every rebuild, and successive starts after the first login start
use a short timeout:

- first start of the session: `--seconds ${cfg.seconds}` (60 by default);
- later starts: `--seconds 10`.

That means the marker must be written on every start and the timeout chosen
before it is written, e.g. replace the static `ExecStart`/`ExecStartPre` with:

```sh
marker=%t/ojuny-login-splash.started
seconds=<cfg.seconds>
if [ -e "$marker" ] && <showOnRebuild>; then seconds=10; fi
: > "$marker"
exec <splash> --seconds "$seconds" --fade-in <fadeIn> --fade-out <fadeOut>
```

The `ConditionPathExists` stays as-is for `showOnRebuild = false`.

For NSG, the module exports two helpers (so NSG never pokes `%t`):

```sh
# ojuny-login-splash-start
rm -f "$XDG_RUNTIME_DIR/ojuny-login-splash.started"
systemctl --user start ojuny-login-splash.service

# ojuny-login-splash-stop
systemctl --user stop ojuny-login-splash.service   # ExecStop runs --quit
```

Removing the marker is what allows a second start in a session while the guard
stays on. `--quit` is global (the README: it scans every socket under
`$XDG_RUNTIME_DIR/ojuny-login-splash/`), which is correct while NSG is the only
splash owner.

### NSG integration

New integration settings, exposed by ojuny-template and written to
`config.json` in the existing snake_case style:

- `showSplashOnReload` (bool) — run the splash commands around the reload.
- `splashStartCmd` — e.g. `ojuny-login-splash-start`.
- `splashEndCmd` — e.g. `ojuny-login-splash-stop`.
- the existing `rebuildCommand` and `reloadCommand`
  (`environment_reload_command` today).

Sequence, all inside NSG's terminal wrapper:

1. rebuild command — no pause.
2. if `showSplashOnReload`: `splashStartCmd`.
3. reload command (`dms kill && mmsg dispatch spawn_shell,dms run` today) — no
   pause.
4. if `showSplashOnReload`: `splashEndCmd`.
5. unconditional pause (`read`), then exit with the build status. This is the
   terminal-close guard and must run on every path, including failure.

The status file is written between 4 and 5 so the UI refreshes while the
terminal waits.

### What breaks each step today

1. **Pauses.** `rebuild_run` (`rebuild.sh:135-147`) ends with
   `ojuny_rebuild_hold`; the spawn is in a TTY (`terminalCommand =
   "ghostty -e zsh -c"`), so the hold is enabled. NSG's status file is written
   only after Enter, so steps 2-4 wait on the user. `sudo` also strips the
   environment, so `OJUNY_REBUILD_HOLD=0` cannot be passed — the default must
   change instead.
2. **Starts twice, one untracked.** The activation starts the unit (guard off),
   and NSG spawns a raw `ojuny-login-splash --seconds 10 &` (`save.rs:428`)
   that systemd does not track. Replace with `splashStartCmd`; with the guard
   on, `ojuny-login-splash-start` re-arms the marker.
3. **Runs twice.** The CLI runs `ojuny_run_environment_reload`
   (`rebuild.sh:16-30`) and NSG's `arm_reload_watcher` (`save.rs:419-440`) runs
   the same command again after Enter. The CLI also starts a third splash
   (`ojuny_rebuild_splash_start`, `rebuild.sh:70-80`,
   `OJUNY_SPLASH_SECONDS:-60`) and waits for
   `$XDG_RUNTIME_DIR/ojuny-shell-reloaded`, which is no longer written (the
   mango `exec` is `ojuny-splash-quit`), so the wait always times out.
   Keep NSG's; remove the CLI's.
4. **Missing.** Nothing stops the splash. Add `splashEndCmd`.
5. **Missing.** NSG wraps the command as
   `{command}; printf "%s" "$?" > status` (`save.rs:400-410`) and the terminal
   closes when it returns. The `read` has to come after step 4, so the whole
   sequence belongs in the wrapper and `arm_reload_watcher` goes away.

### CLI default behaviour

`ojuny rebuild` becomes build-only: `nixos-rebuild ... |& nom`, return the
status. Remove from `rebuild.sh`:

- `ojuny_run_environment_reload` / `ojuny_environment_reload_command` /
  `ojuny_wait_for_dms` and the `ojuny-shell-reloaded` stamp;
- `ojuny_rebuild_splash_start` / `stop` / `stop_login`;
- `ojuny_rebuild_hold` and the `OJUNY_REBUILD_HOLD`/`OJUNY_ENVIRONMENT_RELOAD`/
  `OJUNY_SPLASH_SECONDS`/`OJUNY_SPLASH_QUIT_TIMEOUT` knobs;
- the `--hold`/`--no-hold` parser in `rebuild subtree` (`rebuild.sh:173-182`),
  so there is one behaviour.

No replacement flags. A manual `ojuny rebuild` no longer reloads the session;
that is an NSG action now. If a manual reload is still wanted, it is the
`reloadCommand` value run by hand.

### ojuny-template

Expose the integration through NixOS options, e.g.:

```nix
services.nix-settings-gui.integration = {
  showSplashOnReload = true;
  splashStartCmd = "ojuny-login-splash-start";
  splashEndCmd = "ojuny-login-splash-stop";
  rebuildCommand = "sudo ojuny rebuild";
  reloadCommand = "dms kill && mmsg dispatch spawn_shell,dms run";
};
```

and keep `services.ojuny-login-splash.showOnRebuild` unset (default false) on
the device. The splash guard then stays on for the NSG path, and the helpers
are the only way in.

Validation: after a save the terminal shows the build with no prompt; when the
build ends the splash appears, DMS restarts under it, the splash disappears,
then the prompt appears. `journalctl --user` shows one `ojuny-login-splash`
start per rebuild, `systemctl --user show -p ConditionPathExists` is non-empty,
`mmsg get all-layers` lists `ojuny-login-splash` only between steps 2 and 4, and
a failed build still leaves the prompt open. Standalone check: with
`showOnRebuild = true`, the first start reads `--seconds 60` and later starts
read `--seconds 10`.

## 5. NSG freeze on "Validating package changes"

Cause: the `nixd` session used for package validation can stop replying, and
every read on that path blocks without a timeout. Any changed package
assignment triggers it, addition or removal.

**[verified] reproduction:** removing `figlet` from the app list and saving
froze the dialog, exactly like adding it. `collect_package_checks`
(`save.rs:58-80`) returns a non-empty list for any changed package, so
`query_errors` (`save.rs:104-130`) runs the nixd path either way. The earlier
"adding figlet triggers it" was not addition-specific.

**[verified] live capture while frozen** (21:09, system-177):

- NSG pid 15899 (launched 19:03). Its save worker is blocked on
  `result_rx.recv()` (futex); its owner thread is blocked in `anon_pipe_read`,
  i.e. reading nixd's stdout.
- NSG's validation nixd is pid 1030633, `PPID 15899`, started 21:09:51, with
  args
  `nixd --config {"nixpkgs":{"expr":"(builtins.getFlake \"/home/den/repos/nix-flake\").inputs.nixpkgs { }"},"options":{}}`.
- That nixd has 0 CPU time, no sockets and `read_bytes: 0`; its two
  `nixd-attrset-eval` children sit in `rt_sigtimedwait`. Nothing is evaluating:
  both ends are waiting.
- A second nixd (pid 704170) is VSCodium's LSP (`PPID 701763`, no `--config`),
  unrelated. The round-10 `.debug.options` nixd was that editor session, not
  NSG.

Code path (`nix-settings-gui` source `viz65x9f...`):

- `Session::start_with_timeout(config, _timeout)` ignores the timeout:
  `_timeout` is unused (`src/nixd.rs:339-357`), and `handshake` then loops on
  blocking `read_message` (`123-168`). `read_message` uses `read_line` /
  `read_exact` with no deadline (`81-107`).
- `diagnostics` loops on `read_message` until a `publishDiagnostics` for the
  exact document URI arrives (`423-441`); no timeout, and diagnostics for any
  other URI are discarded.
- nixd's stderr is discarded (`stderr(Stdio::null())`, `350`), so the reason
  for the silence is invisible. The evaluator did produce output before going
  idle (2.4 MB read, 13 KB written), so this is not a missing binary or a
  failed spawn.
- `ensure` passes `Duration::from_secs(300)` (`181`), which is never honored.
- On error, `save_all` ignores it: `if let Ok(errors) = query_errors(...)`
  (`save.rs:123`) and then writes anyway. A timeout would silently skip
  validation.

Fix:

- Honor the timeout: poll or `read_timeout` on nixd's stdout in `handshake`
  and `diagnostics`; kill the child and return `Err` on expiry.
- Stop discarding stderr; capture it to the journal or a log so the next hang
  is diagnosable. That is also the missing evidence for why nixd goes silent
  (dirty-tree `getFlake`, IFD, or a protocol reply it does not accept).
- Reply to `workspace/configuration` correctly in `diagnostics` (the handshake
  answers it with the config array; `diagnostics` sends `null`).
- Surface `query_errors` errors instead of swallowing them.
- Prefer a dedicated nixd per validation (or `nix eval`/`nix-instantiate` with
  a timeout), so a wedged session cannot poison later saves.
- Add cancel/timeout to the busy overlay so the dialog cannot hang
  indefinitely.

Immediate recovery (owner): kill the validation nixd
(`pkill -f 'nixd --config.*inputs\.nixpkgs'`). NSG sees EOF, `query_errors`
returns `Err`, the `if let Ok` falls through, and the save completes. That is a
workaround only; it also shows the save path does not actually need the nixd
result.

## 6. VSCodium to Ghostty paste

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

## 8. DMS keeps the old theme after restart/reload

Symptom: the palette changed from rebecca to rose-pine-moon and was rebuilt,
but `dms kill && dms run` still shows rebecca. Some consumers (corsair RGB) did
update, which points at DMS's own config, not at Stylix.

**[verified]** The new generation has the right colors; DMS is reading a stale
link:

- Palette commit `dc08f03` (20:38), system-177 built 20:39 and current.
- Current theme file `/nix/store/xrgwjd28bfhd3f6jq5b9584vn3gg0w0c-ojuny-dux-stylix-theme.json`
  has `dark.background=#232136`, `dark.primary=#c4a7e7` (rose-pine-moon).
- Current dux config `/nix/store/sz4dxy79i7rrva5a4l47p68f1569445v-ojuny-dux-config`
  has `customThemeFile = /nix/store/xrgwjd28...`.
- But `~/.config/dms/config.d/00-ojuny.json` still points to
  `/nix/store/fzlax2bwj39lws1rmbh882nbvz2z8r47-ojuny-dux-config` (mtime 19:01,
  system-176), whose `customThemeFile` is
  `/nix/store/dhwihskkkrdfplb1mh4macay6ji8fvf0-ojuny-dux-stylix-theme.json`
  with `#292a44` / `#2de0a7` (rebecca). The running DMS (started 20:39:43) read
  that link.

Cause: the DMS config is a set of symlinks created by `ojuny-config`
(`lib/mk-linker.nix`), not files. They are refreshed only by the bare or
`--links-only` path (session start via `ojuny-mango`, and the NixOS user
service `ojuny-config`). The `dms` wrapper's `run` branch calls only
`ojuny-config --seed` (`lib/mk-dux-wrapper.nix:17-22`), and `--seed` exits
before the `link_config` calls (`lib/mk-linker.nix:51-54` vs the links after
it). So the reload command in `modules/02-core/08-terminal.nix:117,122`
(`dms kill && mmsg dispatch spawn_shell,dms run --session`) never re-links the
config and always reads the generation captured at the last login.

The NixOS user service does list `restartTriggers = lib.attrValues
ojuny.configLinks`, but `switch-to-configuration` does not restart **user**
units, so it does not fire on a rebuild either.

Fix (two independent layers):

1. **Linker (ojuny-desktop).** Move the `--seed` early-exit after the
   `link_config` calls in `lib/mk-linker.nix`, so `--seed` links as well as
   seeds the session. The wrapper already prefers
   `/run/current-system/sw/bin/ojuny-config` when it exists
   (`lib/mk-dux-wrapper.nix:18`), so the already-running session's wrapper
   calls the new linker on the next `dms run` and links the new generation.
   This covers a bare `dms run` as well as the reload command.

2. **Reload command (device and ojuny-template).** Prefix the reload with the
   current-system linker so it does not depend on the wrapper change:

   ```
   /run/current-system/sw/bin/ojuny-config --links-only && dms kill && mmsg dispatch spawn_shell,dms run --session
   ```

   in `modules/02-core/08-terminal.nix:117,122` (`reloaddux`, `reloaddms`) and
   in ojuny-template's `reloadCommand`. The absolute path matters: the session
   PATH still has the previous generation's `ojuny-config`, whose link list
   points at the old dux config. This layer fixes the NSG/reload flow on its
   own; layer 1 additionally fixes a manual `dms run`.

The NixOS user service `ojuny-config` already sets
`restartTriggers = lib.attrValues ojuny.configLinks`, but
`switch-to-configuration` does not restart **user** units, so it never fires on
a rebuild. Moving that unit to the home-manager module (whose activation does
restart user units) is an alternative to layer 2, not a substitute for layer 1.

These are ojuny-desktop files (source `/nix/store/65vpahbm...-source`) plus the
device reload values and the template; not the device checkout.

Workaround for the current session (owner): run
`/run/current-system/sw/bin/ojuny-config --links-only` and restart DMS
(`dms kill && mmsg dispatch spawn_shell,dms run --session`). DMS should then
show rose-pine-moon without a re-login; a logout/login also fixes it because
`ojuny-mango` runs `--links-only`.

Validation: after the fix, a rebuild+switch followed by a DMS reload should
leave `readlink ~/.config/dms/config.d/00-ojuny.json` at the current
generation's `ojuny-dux-config`, `jq .customThemeFile` at the current theme
file, and the bar at the new palette. The same applies to the other links
(`plugins/*`, `clsettings.json`, `mango/ojuny.toml`), which are equally stale
today.

## 9. Expose the agent step limits as settings

The budget behind "Maximum steps for this agent have been reached" is set in
the ojuny-agent patch, not by OpenCode's defaults:
`modules/patches/patch-ojuny-agent.nix:1660-1676` hardcodes

- `programs.opencode.settings.agents."ojuny-agent".steps = 24;`
- `programs.opencode.settings.agents."ojuny-assist".steps = 12;`

which land in `~/.config/opencode/opencode.json`. `AGENTS.md` does not mention
the limit; it is purely the agent setting.

24 steps is easy to hit on a read-heavy round (each tool call counts), and
today it cannot be changed without editing the installed patch. Expose both
values through the patch's settings page, e.g.:

```nix
# @option widget = "spin"; label = "Agent step limit"; group = "Agent"; min = 8; max = 256; step = 1; description = "Maximum tool-call steps for ojuny-agent before it stops. Long analysis rounds hit 24 quickly.";
ojuny.agent.steps = 24;

# @option widget = "spin"; label = "Assist step limit"; group = "Agent"; min = 8; max = 256; step = 1; description = "Maximum tool-call steps for ojuny-assist.";
ojuny.agent.assistSteps = 12;
```

and feed them into the two `steps = ...` assignments. Keep 24/12 as the
defaults so existing installs do not change. The `@option` blocks must sit in a
plain attribute set (or directly inside `lib.mkIf`) per the settings scanner
rules.

The patch comes from the ojuny-patches registry, so the change belongs there
and needs a reinstall (then a rebuild); it cannot be fixed from the device
checkout.

Validation: the page appears in `ojuny-agent-cli settings list`, `settings
show <page>` lists both options, changing one and rebuilding updates
`~/.config/opencode/opencode.json`, and a long turn no longer stops at 24.
