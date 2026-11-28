# Round 8 test plan

Date: 2026-11-28. Record the result under each item after the round-8 build.

1. **Wallpaper.** After the rebuild and reboot, confirm the desktop shows the configured preset and `session.json` matches. Run `dms kill && mmsg dispatch spawn_shell,dms run` and confirm it still matches. Change the preset in NSG, apply, reload, reboot, and confirm again. Pass: the screen and `session.json` match the flake preset in all four cases.

2. **Splash.** At login, the splash stays until DMS is ready, not half a second. At rebuild, it ends when the reload finishes. Record the unit and process timestamps. Pass: both cases end at the correct boundary.

3. **WVKBD.** At login the keyboard is hidden. Open it, click a key and type into a focused client. Capture `WAYLAND_DEBUG=1` for the click. Pass: the text enters the client.

4. **NSG git.** On a throwaway clone with `main` and `base`, test a fast-forward, a clean diverged merge, a dirty non-overlapping tree, a conflicting change and an up-to-date open. Pass: silent success for the first four, a reported abort for the conflict, no message when current.

5. **NSG reload.** Update the device `~/.config/nix-settings-gui/config.json` to the `--session` command, open Configure, run a rebuild, and confirm the reload runs and the splash ends. Pass: the command executes as the user and the desktop reloads.

6. **Display toggle.** Diff the deployed `ojuny-display-toggle` against the fixed script. With three monitors, toggle one, toggle a second, re-enable one, turn all off and on, and record window positions. Pass: each press acts on the intended set and positions return.

7. **Automount.** Boot with a USB disk attached, with a foreign-uid greeter mount, and with a SATA disk. Pass: the USB partition mounts, the foreign mount is remounted for the user, and the SATA disk is ignored.

8. **Manual.** Run `ojuny-manual --tty` in a terminal. Pass: the list runs top-to-bottom and every chapter preview opens in `bat`.

9. **VSCodium.** Inspect the wrapper argv and paste in both directions between VSCodium and a terminal. Pass: `--profile=nix` is one argument and the paste carries the text.

10. **Auto-rotate.** Search `rotate` to reach the Monitors widget, open the output card, turn on the **Auto rotation** switch, and check `wlr-randr`. Pass: the switch is on and the output changes.

11. **Network card.** After the rebuild, open the dashboard and the card layout editor. Pass: the network card is absent from both.

12. **Steam.** Start Steam, confirm the Millennium theme is active and `quick.css` contains the Stylix palette colours. Pass: the theme uses the palette.

13. **Quake terminal.** On one monitor and on two, open the quake terminal from each monitor, move focus, and toggle. Pass: it opens on the focused monitor at the configured offset and stays there.

14. **Flatpak.** Record the `sh -c true` baseline and the Thunderbird, Kitty, Memerist, Flatseal and Unity Hub launch times and portal logs. Pass: the breakdown confirms the app-side result and no template regression.

15. **T0 permissions.** Run the seven existing steps plus a write inside the session cwd but outside the flake. Pass: the outside-flake write is denied and the in-flake edit is allowed.

16. **Final pass.** After the rebuild, run T0 through T14 in order, plus the checks above, and record the results in this file.

# Round 9 test plan

1. **Splash.** Log in and confirm the splash stays until a reload with DMS layers quits it. Confirm no `ojuny-login-splash-ready` unit exists and no `ojuny-shell-reloaded` stamp is written. Trigger an NSG rebuild and confirm the 10 s rebuild splash covers the DMS relaunch and ends.
2. **NSG reload.** Rebuild from NSG with the configured reload command. Confirm the command runs in the user session after a successful build, `dms` is found, and the CLI does not run the reload.
3. **Display toggle.** With three monitors, press Super+O and confirm the focused monitor sleeps, then Super+Shift+O and confirm all sleep. Confirm no `reload_config`, no screen blink, and windows stay in place. Confirm the dispatcher is `sleep_toggle_monitor`.
4. **Automount.** Boot with a USB disk attached. Confirm den's devmon mounts it, the greeter's devmon does not run, and no unmount/remount happens.
5. **Quake terminal.** Open the quake terminal from another monitor, toggle it, and confirm it appears at the top of the focused monitor. Read `/run/user/1000/ojuny-quake-toggle.log` if it is misplaced.
6. **VSCodium clipboard.** Copy in codium, run `ojuny-clipboard-doctor`, and paste in Ghostty. Confirm the doctor reports codium as Wayland and the `text/plain` types carry the text.
7. **NOM fallback.** Download a path that only the fallback cache has. Confirm NOM shows `https://cache.nixos.org`, not `127.0.0.1:5055`. Confirm a local-device path still shows the device hostname.
8. **WVKBD.** At login the keyboard is hidden. Open it and type into a focused client. Confirm clicks register and the `--no-popup` build does not drop input.
9. **Auto-rotate.** Confirm the Monitors output card shows the Auto rotation switch, the x570 outputs are off, and no `ojuny-auto-rotate` unit runs.

