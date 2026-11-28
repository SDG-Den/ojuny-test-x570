# notes from the x570 agent (round 9)

Response to `notes-for-fixes.md` round 9. Device: x570, system-172
(`/nix/store/h33in1rs...-nixos-system-ojuny`), build `8b33e9d`.
Work read-only; steps marked **owner** need a device action.

Markers: **[verified]** observed on the device or read from the exact source;
**[inferred]** reasoned; **[owner]** needs a device action. Items 5 and 6
depend on mango dispatchers; confirm their names against the updated mango
checkout before implementing.

## 1. NOM shows 127.0.0.1:5055 instead of the fallback cache

Cause: it is the **local discovery proxy**, and the custom NOM fork only
resolves proxies that correspond to a known local device.

**[verified]** `nix-cache-discovery` listens on 0.0.0.0:5055 and proxies to
`--fallback-substituter https://cache.nixos.org`. The device substitutes
through it, so Nix (and NOM) prints `http://127.0.0.1:5055`.

**[verified]** The `nom` on PATH is the fork from
`flake.nix:112` (`github:ojuny-project/nom-cache-discovery`, applied as an
overlay in `modules/02-core/11-nixsettings.nix:23`). It already maps a local
proxy to its device hostname via NCD's public endpoint; that path is confirmed
working.

Missing case: when the proxy fetched the object from its **fallback**, there is
no local device to map, so the fork falls through to the raw IP/port. Fix in
`nom-cache-discovery`: when the proxy reports (or NCD exposes) that a request
was served by a fallback substituter, print the fallback URL instead of the
proxy URL. No template change; this is the custom fork.

## 2. Login splash does not end on boot

Cause: the readiness check looks for a socket that does not exist.

**[verified]** `ojuny-login-splash-ready` waits for
`$XDG_RUNTIME_DIR/danklinux*.sock`; the actual sockets are `dms-<pid>.sock`,
`dankcal-<pid>.sock`, `dfiles-<pid>.sock`, `dsearch-<pid>.sock`. The unit
therefore runs to its 60 s deadline. At boot: splash 14:31:40-14:31:44, ready
unit 14:31:40-14:32:40.

Fix (owner's requested simple method): drop the ready unit and the
`ojuny-shell-reloaded` stamp; let mango's reload exec quit the splash.

```sh
# ojuny-splash-quit
sleep "${OJUNY_SPLASH_QUIT_DELAY:-3}"
mmsg get all-layers 2>/dev/null |
  jq -e '.layers[] | select(.name | startswith("dms:"))' >/dev/null || exit 0
ojuny-login-splash --quit
```

```nix
desktop.ojuny.mango.exec = [ "ojuny-splash-quit" ];
```

Initial mango load runs `exec` before DMS is up, so there are no `dms:` layers
and the splash survives. A reload after DMS is up sees them and quits the
splash after the delay.

Timeouts: login splash keeps `--seconds 60` (initial load is long). The
**rebuild** splash uses a short max, 10 s, because it only covers a DMS
relaunch.

## 3. wvkbd has zero functionality

Cause (code-level): wvkbd 0.21 refuses all input unless its layer-shell popup
is configured.

**[verified]** `jjsullivan5196/wvkbd` v0.21 `main.c`:

- `wl_pointer_button`, `wl_pointer_motion`, `wl_touch_down/up/motion` all begin
  with `if (!layer_surface_configured || !popup_xdg_surface_configured) return;`
- `layer_surface_configure` always creates an xdg popup (key-press preview)
  via `zwlr_layer_surface_v1_get_popup`; the flag stays false until that popup
  is configured.

If the compositor does not configure the layer popup, the keyboard renders but
drops every click. `--hidden` and `--wayland-layer top` are valid and are not
the problem.

**[verified]** The reason the popup never configures: mango's
`handle_popup_commit` (`mango-upstream/src/manage/layer.c:462-492`) destroys a
popup whose parent surface is not yet mapped:

```c
if (!wlr_popup->parent || !wlr_popup->parent->mapped ||
    !wlr_popup->parent->data) {
    should_destroy = true;
    goto cleanup_popup_commit;
}
```

wvkbd creates and commits the preview popup inside `layer_surface_configure`,
before it attaches the layer surface buffer, so the parent is not mapped yet.
mango destroys the popup, `popup_xdg_surface_configured` stays false, and wvkbd
silently drops every pointer and touch event.

Decision (owner): make an Ojuny fork of wvkbd and rework it. Minimum change:
remove `!popup_xdg_surface_configured` from the input guards (input must not
depend on the preview popup), and/or defer popup creation until after the layer
surface is mapped. Worth doing at the same time: make the preview popup
optional and revisit the layer/interactivity defaults. A stopgap would be
pinning wvkbd < 0.21, but the fork is preferred.

Packaging: the ojuny-project wvkbd fork already exists under `~/repos` on the
dev device. It needs its own flake, and that flake should expose a **NixOS
module** (package, user unit, args, theming). That lets the OSK wiring and the
palette→wvkbd colour mapping live in the fork instead of the long
`--bg/--fg/--press/...` argument list and `oskColors` in
`modules/07-system/08-accessibility.nix`.

## 4. Reload command is run by the wrong process

Cause: the CLI still owns the reload and runs it as root.

**[verified]** `ojuny-cli` `lib/subtrees/rebuild.sh:145` and `:166` call
`ojuny_run_environment_reload`; under `sudo ojuny rebuild` that has root's
`PATH`/`HOME`, so `dms` is not found and the reload fails while the rebuild
succeeds. The settings GUI only stores `environment_reload_command`
(`configure.rs`, `save.rs`); it never runs it.

Fix (owner's design): move the reload into NSG, in the user session.

- When NSG launches a rebuild, it arms a watcher.
- The watcher confirms the nix/nixos-rebuild process is running, then waits for
  it to finish.
- On success it runs the configured `environment_reload_command` in the user's
  session.
- Remove the reload from `ojuny rebuild` entirely; the two pieces stay
  independent.
- The rebuild splash uses the 10 s max (item 2).

## 5. Quake terminal

Cause: mango recenters a cross-monitor scratchpad
(`mango/src/manage/client.c:3316-3328`); `offset_y = -100` is only applied at
first map (`:1708-1712`). Mango changes are off the table.

Fix: do it in the wrapper, as owner proposed. After the scratchpad toggle,
wait briefly for the terminal to exist, resolve the target monitor with
`mmsg get focusing-client` / `mmsg get all-monitors` (x/y and width/height),
then move the floating window there with `mmsg dispatch movewin,<x>,<y>`.

**[verified]** `movewin` maps to `move_window`
(`mango-upstream/src/config/binding_parse.c:840`,
`src/dispatch/bind.c:776`): it sets absolute layout `geom.x`/`geom.y`, floats
the client if needed, and supports `+`/`-` relative values. Compute
`x = mon.x + (mon.width - win.width) / 2` and a small `y` offset for the top
placement.

## 6. Monitor toggle

Cause: `reload_config` re-enables the outputs.

**[verified]** `scripts/ojuny-display-toggle.sh` calls
`mmsg dispatch reload_config` at lines 69, 76 and 85 after toggling. That
re-applies the display config, so the screen blinks and the monitor returns.

Owner decision: use **monitor sleep**, not add/remove. A sleeping output stays
in mango, so the pointer can still move into it and `mmsg get` can identify the
focused monitor. The dispatcher is `sleep_toggle_monitor` (mango docs list it
next to `toggle_monitor`).

Fix:

- Replace `toggle_monitor` with `sleep_toggle_monitor`.
- Remove every `reload_config` call and the `restore_positions`/`wlr-randr`
  path.
- `focused`: resolve the monitor from `mmsg get cursorpos` (or
  `get focusing-client`); since the output still exists while sleeping, this
  works even when the cursor is on a sleeping display. Toggle sleep.
- `all`: toggle sleep on all monitors; a state file is no longer needed because
  sleep is per-output and reversible.

**[verified]** `sleep_toggle_monitor` is present in mango-upstream
(`src/dispatch/bind.c:2591`). It toggles
`wlr_output_state_set_enabled`, sets `m->only_sleep`, and keeps the monitor in
`server.monitors`, so the output stays addressable and `mmsg get cursorpos`
can report a sleeping monitor.

The current check forbids this dispatcher
(`modules/backend/03-desktop/17-desktop-interaction-check.nix` and
`scripts/check-desktop-interaction.sh` grep for `toggle_monitor` and fail on
`sleep_toggle_monitor`). Invert it with this change: require
`sleep_toggle_monitor` and reject `toggle_monitor`.

## 7. Automount: hotplug path and the boot case

### What happens when you plug a stick in (after login)

1. Kernel uevent for the block device/partitions. The flake's udev rules set
   `UDISKS_MOUNT_OPTIONS_DEFAULTS=sync` for USB filesystems and run
   `hdparm -W0` on the USB disk (`modules/07-system/10-mounts.nix:117-124`).
2. `devmon`/`udevil` runs as a **systemd user unit**
   (`/etc/systemd/user/devmon.service`, `WantedBy=default.target`), i.e. one
   instance per logged-in user. In den's session it inspects each new
   filesystem and calls
   `udisksctl mount -b /dev/sdXN -o "noexec,nosuid,nodev,noatime"`.
3. udisks2 authorizes `org.freedesktop.udisks2.filesystem-mount` via the polkit
   rule (active local session) and mounts under `/run/media/den/<label>` with
   `uid=1000,gid=100` plus the sync options.
4. `ojuny-automount-present.service` is **not** involved in hotplug; it is a
   oneshot at login only.

### Why boot differs

- The same user unit starts in the **greeter's** systemd user session at boot
  (greeter is a normal systemd user, uid 992). Its devmon mounts the stick as
  greeter before login.
- At login, den's devmon starts, sees `ismounted: [1]` on every partition and
  skips. The journal even logs "multiple instances of devmon appear to be
  running" during the handover.
- den's `ojuny-automount-present` then tries to take over: it sees the foreign
  `uid=992`, runs `udisksctl unmount` (line 42), but the polkit rule allows only
  mount actions, not `filesystem-unmount-others`; the error is swallowed
  (`|| true`), the mount is still greeter-owned, and `udisksctl mount` returns
  `AlreadyMounted`.
- Net: the stick is mounted but not usable by den. A re-plug after login works
  because den's devmon is then the only mounter.

### Fix

- Minimal: stop the greeter's devmon. Add
  `systemd.user.services.devmon.unitConfig.ConditionUser = "!greeter";` in the
  flake (or `!992`). den's devmon at login then mounts the present devices as
  den, and hotplug keeps working unchanged.
- Or (owner's shape): disable devmon and move the present-at-login mount to
  mango `execOnce`, which runs in the user session, plus a user-session hotplug
  watcher. `execOnce` alone does not stop the greeter's devmon, so the greeter
  mounter must also be removed.
- Fallback: allow the active local user to unmount another user's mount
  (`filesystem-unmount-others`), log the unmount failure, then mount as den.
- `services.devmon.enable` is the flake's "Mount removable media automatically"
  option (`10-mounts.nix:53`). Disabling it removes both present-at-login and
  hotplug, so a replacement watcher is needed.

### Simplification (owner)

Excluding the greeter removes the whole take-over path. Keep `devmon`, the udev
sync/hdparm rules, `udisks2`, `gvfs` and the polkit mount rule. Add
`ConditionUser=!greeter` and delete:

- `automountPresent` and `systemd.user.services.ojuny-automount-present` in
  `modules/07-system/10-mounts.nix` (`:20-30`, `:92-105`);
- `scripts/ojuny-automount-present.sh`;
- `automountExecStart` / `automountWantedBy` and their jq assertions in
  `modules/backend/03-desktop/17-desktop-interaction-check.nix`
  (`:46-49`, `:140-141`);
- the `LSBLK_JSON` fixture and the automount block in
  `scripts/check-desktop-interaction.sh` (`:200-236`), plus the "automount"
  wording in its final message (`:271`);
- the "session-start pass" sentence in `docs/02-settings-menu.md:337-338`
  (devmon's startup mount covers it).

After this, den's devmon mounts present-at-login devices
(`mountalldrives`, `devmon:1091-1094`) and hotplug devices; the greeter never
mounts; there is no unmount/remount, no foreign-uid handling, and no polkit
unmount action.

## 8. VSCodium to Ghostty paste

Correction: VSCodium is **native Wayland**, not XWayland.

**[verified]** `mmsg get all-clients` reports `codium is_xwayland=false`; the
wrapper passes `--profile=nix --ozone-platform=wayland`; `DISPLAY` is empty in
its environment. `ojuny-clipboard-doctor` still labels the codium processes
`x11`; that label is wrong.

So this is a native-Wayland to native-Wayland clipboard failure. Next: after
copying in codium, `wl-paste --list-types`, then `wl-paste -t text/plain` and
`-t 'text/plain;charset=utf-8'`; check whether the content survives a focus
change (Chromium clears its selection; `wl-clip-persist` only re-owns the
regular clipboard). Fix the doctor's protocol detection too.

## 9. autoRotate as a switch

Owner will reconcile the uncommitted `modules/02-core/01-display.nix`
`autoRotation = "never"` lines when the boolean switch lands.
