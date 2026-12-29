# 02 - Settings menu

The master page taxonomy. Every page is one file. A file with an `@menu`
header becomes a menu in nix-settings-gui; a file without one is skipped by
the scanner and is used for under-the-hood settings. This document defines what
each page contains and is the spec the repo is built from.

## 1. Menu model recap (from nix-settings-gui)

- One `.nix` file equals one menu, and only if it has an `@menu` header.
- `/* @menu ... */` sets `displayname`, `icon`, `order`, `description`,
  `category`, `systems`, `hidden`.
- `/* @option ... */` above an assignment sets `widget`, `label`,
  `description`, `group`, `order`, `choices`, `min`, `max`, `step`, `unit`,
  `advanced`, `hidden`, `readonly`, `nullable`, and list helpers.
- Assignments without an `@option` comment are not exposed as controls at the
  top level. Inside an annotated `submodule` block unannotated children are
  still scanned and rendered, so such a child must carry `hidden = true` (with
  Advanced off) to stay out of the GUI.
- Widgets: `switch`, `dropdown`, `radio`, `spin`, `slider`, `text`,
  `multiline`, `path`, `package`, `packages`, `list`, `color`, `submodule`,
  `raw`.
- Custom widgets: `bar`, `dock`, `menu`, `monitors`, `plugins`, `keybinds`,
  `theme`, `facter`, `docker`, `horizontal-submodule`, `table-attrset`,
  `table-list`.
- Page ordering: put the master enable and the highest-effect controls first.
  Layout, style, kernel and other broad choices come before per-item behavior,
  appearance and advanced tuning. Keep related controls in the same group.
- Type, description, default, and choices come from nixd (fallback `nix eval`),
  so a page only needs the assignment plus the `@option` comment.

## 2. Non-menu files (D5)

- A file with no `@menu` header is ignored by the scanner. Use this for
  under-the-hood settings that should not be user-edited.
- `03-desktop/00-mango.nix` is the under-the-hood mango file.
- The generated `system-hardware` module has no menu.
- Values that must never be changed (for example `system.stateVersion`) live
  in a menu file but carry no `@option` comment, so they are never shown.

## 3. Category map (final)

Categories are explicit strings in each page's `@menu` header. The GUI prints
the `category` string verbatim as the section heading and sorts categories by
that string, so the numeric prefix both orders the headings and is shown.
Sorting is ASCII, so `01-` ... `07-` precede unprefixed names such as
`Patches`. Physical folders keep their original grouping and do not set the
category; the `@menu` `category` string is authoritative.

| Category | Pages |
|----------|-------|
| `01-Users` | user, commonsettings |
| `02-Core` | display, input, binds, gestures, theme, typography, compositor, shell, browser, git, terminal, autostart, updates, nixsettings, audio |
| `03-Desktop` | login, mangosettings, overview, mangomaster, mangodwindle, scroller, mangoworkspaces, notifications, screensaver, clipboard, sounds, monocle-deck |
| `04-GUI` | bar, dock, launcher, dashboard, controlcenter, menu, dot and floating island |
| `05-Applications` | applist, screenshot, multimedia, office, vesktop, steam, kdeconnect, app format compatibility |
| `06-Utility` | dux-tools, webapps, plugins |
| `07-System` | configuration, networking, bluetooth, graphics, plymouth, mounts |
| `Patches` | pre-included: patch-development, patch-docker, patch-flatpak, patch-nixshell, patch-remote-desktop, patch-virtualization; installed patches add more |

Pages marked "(proposed)" below are additions to the scaffold and are the
current working set for review.

## 4. Pages

### 01-users

- `01-user.nix` `[menu]`. The user accounts and their home-manager settings.
  The `users` widget manages `users.users`; with `homeManager = true` it also
  manages the sibling `home-manager.users` block. The setup script seeds a
  neutral `user` account, and additional accounts are added in the GUI. The
  editor default is global, not per-user.
- `02-commonsettings.nix` `[menu]`. User settings that apply to all users:
  shared home-manager modules and shared user preferences (D8).

### 02-core

- `01-display.nix` `[menu]`. Monitors, tearing and HDR. Monitor refresh rates
  accept fractional values so 59.94 Hz and similar modes are written exactly.
  Mango owns primary-output selection and the left-to-right fallback when the
  configuration has no primary. The template does not prune disconnected
  outputs and does not pick a primary; deleting a stale output is a user
  action. Auto rotation uses `iio-sensor-proxy` and applies the transform with
  `wlr-randr`; it has no effect on a machine without an accelerometer.
- `02-input.nix` `[menu]`. Keyboard, mouse, trackpad, touch and Fcitx5 input
  methods.
- `03-binds.nix` `[menu]`. Key, mouse, axis and gesture bindings, plus the
  Window snap group that tunes the Super+H `ojuny-snap` bind. The snap
  behavior itself is documented in ojuny-desktop. The middle-click bind applies
  maximize on floating windows and zoom on tiled windows, then re-emits the
  click; a fullscreen window receives only the click. SUPER+O toggles the
  focused display and SUPER+SHIFT+O toggles all displays without sleeping them.
- `04-gestures.nix` `[menu]`. Touchpad swipe gestures and swipe tuning.
- `05-theme.nix` `[menu]`. Palette, polarity, popup opacity and wallpaper.
- `05-typography.nix` `[menu]`. Fonts, shell text rendering, icon themes and
  cursors. The default monospace family is `CaskaydiaCove Nerd Font Mono`, the
  registered monospace family in the Caskaydia Cove package; the sans and serif
  defaults stay on `CaskaydiaCove Nerd Font`. The global icon theme is Dux
  Icons, built with Stylix's primary and background colors; its tile and glyph
  color controls are visible only when `stylix.icons.dark = "dux-icons"`.
- `05-compositor.nix` `[menu]` "Compositor looks". Gaps, borders, corner
  radius, mango blur, shadows, decoration, animations and app theming.
- `05-shell.nix` `[menu]` "Shell looks". Interface shape and density, surface
  blur, floating windows, motion, surfaces and color modes for Dux Modular Shell.
- `06-browser.nix` `[menu]`. Web browser, default browser and MIME
  associations; file manager and remote scheme defaults live on the
  Applications page and point at dux-files. The Firefox profile seeds the
  SponsorBlock welcome state in `browser-extension-data` and the Chromium
  profile gets a pre-seeded local-storage database, so the extension does not
  open its first-run help page.
- `07-git.nix` `[menu]`. Git and version control defaults.
- `08-terminal.nix` `[menu]`. Terminal emulator, zsh, aliases, command line
  tools and the btop, lazygit and yazi TUIs. btop is built with CUDA support so
  it can read NVIDIA GPU data. Fastfetch lists the local repository, the remote
  repository and the Ojuny base. `rmtrash` and `trash-cli` are
  installed. The Safe rm switch aliases `rm` to `rmtrash` and prepends an `rm`
  shim to the session PATH, so external `rm` calls in scripts started from a
  user session also move files to the freedesktop trash. Root keeps the real
  `rm`. `trash-list`, `trash-restore` and `trash-empty` manage the trash. The
  shim does not cover system services, `sudo` commands, absolute-path `rm`, or
  direct deletion APIs such as `os.remove` and `find -delete`.
- `09-autostart.nix` `[menu]`. Commands run at login and on reload.
- `10-updates.nix` `[menu]`. Update tooling, the repo-sync checker and a disabled updater.
- `11-nixsettings.nix` `[menu]`. Nix tooling, `nix-shell-gui`, `nix-regedit`
  and the LAN cache. The LAN cache is disabled by default and detects the
  connected subnet (auto) when enabled; the fixed ranges field is hidden while
  auto is on and the scan interval defaults to 10 minutes. Enabling "Use only
  the LAN cache" hides the substituter list because the local daemon replaces
  it and fetches upstream paths itself. Max build jobs and cores per job default
  to values derived from `facter.json` CPU threads and physical memory, leaving
  CPU and memory headroom for the desktop and Nix client evaluation; explicit
  page values override the derived values. `nix-daemon.service` receives the
  derived `MemoryHigh`, `MemoryMax`, `MemorySwapMax` and `CPUQuota` limits so a
  build that exceeds its budget is contained in the build cgroup.
- `12-audio.nix` `[menu]`. PipeWire audio server, clock and JACK compatibility.
  The backend installs the freedesktop sound theme and sets the system default
  `org.gnome.desktop.sound theme-name` to `freedesktop`, so the Sounds page
  "Use system sound theme" switch resolves its files under
  `/run/current-system/sw/share/sounds`.

### 03-desktop

- `00-mango.nix` `[no menu]`. Under-the-hood mangoWM + Dux Modular Shell session
  switch (D5).
- `01-login.nix` `[menu]`. Greeter and display manager (D9). The greeter
  (`greetd`) is not sandboxed because it is the parent of the user session.
  Every systemd sandbox setting on the unit is inherited by the desktop, so
  `ProtectSystem`, `ProtectHome`, `PrivateTmp`, `PrivateNetwork`,
  `RestrictNamespaces`, `MemoryDenyWriteExecute`, `RestrictAddressFamilies`
  and `SystemCallFilter` must not be added there. The stock NixOS score
  (`systemd-analyze security greetd` near 10) is the expected result, not a
  regression; harden the greeter compositor or the session units instead.
- `02-mangosettings.nix` `[menu]`. Focus, tiling and window rules.
  Default and per-workspace layouts live on the Workspaces page.
- `06-overview.nix` `[menu]`. Overview mode selector, workspace overview,
  hot corner, jump mode and overcircle. The ALT+Tab bind runs
  `ojuny-overview`, which dispatches the mode selected here. The title
  message bar stays on the Monocle and deck page.
- `03-mangomaster.nix` `[menu]`. Master and stack layout.
- `04-mangodwindle.nix` `[menu]`. Dwindle tiling layout.
- `05-scroller.nix` `[menu]`. Horizontal scrolling window layout.
- `06-mangoworkspaces.nix` `[menu]`. Workspace and tag settings, the special
  workspace, default and per-workspace layouts, and the overflow layout
  daemon. The quake scratchpad uses a dedicated top placement above the bar.
  Overflow switches a workspace to a chosen layout at a window count
  and restores the previous layout when the count drops. Floating windows are
  not counted. Upstream mango has no watch that fires on window spawn and close
  without also firing on focus, so the daemon streams raw `mmsg watch all-tags`
  lines through `uniq`. A focus-only event produces an identical line and is
  dropped before any JSON parsing or IPC call. Spawn and close change the tag
  count, and tag or layout changes alter the line, so those reach the handler.
- `07-notifications.nix` `[menu]`. Notification popups. Date, time and recurring
  notices are created in KAlarm and Nix seeds no alarms; battery alerts remain
  on the Power page, and weather is a KAlarm command alarm that displays a
  weather command's output.
- `08-clipboard.nix` `[menu]`. Clipboard history settings. The page installs
  `ojuny-clipboard-doctor`, which prints the session type, clipboard owners,
  Wayland and X11 previews, cliphist state, the running VSCodium and Ghostty
  processes and their protocol. Run it once per copy direction and once per
  start order before changing the autostart clipboard commands.
- `10-sounds.nix` `[menu]`. System sound effects for login, notifications,
  volume, charger events and media, plus the advanced audio and media controls.
  The shell plays its bundled cues unless "Use system sound theme" is on; the
  Audio page installs the freedesktop theme that switch selects.
- `11-screensaver.nix` `[menu]`. Configurable ASCII screensaver command and idle timeout.
- `12-nightlight.nix` `[menu]`. Night mode on a fixed schedule or sunrise and
  sunset, the colour temperatures, the fullscreen pause and excluded
  applications.
- `13-monocle-deck.nix` `[menu]`. Monocle and deck tabbing, borders, gaps and
  corner radius, and the title message bar.

### 04-gui

- `01-bar.nix` `[menu]`. Bar layout, widgets and island style. Preset
  definitions move out of this template into ojuny-desktop; what stays here is
  the preset dropdown (`ojuny.dux.barPreset`), the custom bar editor
  (`ojuny.dux.customBar`) and the `@widget-preset` catalog.
- `02-dock.nix` `[menu]`. Dock appearance and behaviour.
- `03-launcher.nix` `[menu]`. App launcher style, behaviour and plugin
  triggers.
- `04-dashboard.nix` `[menu]`. Dashboard cards, tabs and their placement. The
  default dashboard is the exported sysmon group layout: a single sysmon card
  with CPU, memory, disk, net and GPU metrics, and the weather widget set. The sysmon metrics are edited through the card
  settings, not through `@option` comments on the nested list.
- `05-controlcenter.nix` `[menu]`. Control center widgets and multi-page layout. `page` selects the page and `controlCenterRows`/`controlCenterEditLayout` set the visible rows and edit-panel placement.
- `06-menu.nix` `[menu]`. Nix managed application menu. The menu tree is a
  literal attribute set that the `menu` widget reads and writes as a whole.
  Settings has an Accessibility page with an Auto-popup toggle for wvkbd. The
  toggle sets `OJUNY_OSK_AUTO` in the user manager and restarts the OSK
  service; the Nix option remains the default for the next login.
- `07-dot.nix` `[menu]`. The standalone dot and free-floating island surfaces,
  their size, colours, screens, shortcut routing and notification behaviour.
  Both are off by default and never change the selected bar.
- Menu conventions and the patch extension point:
  - A toggle is a Run Command row with `checked` set, as Stay Awake and Night
    Mode already do. There is no toggle action type.
  - A patch action is a Run Command row that calls a command the installed
    patch provides. There is no patch provider or action type.
  - Patches and non-GUI modules assign rows to
    `desktop.ojuny.dankMenu.extraEntries.<id>`, using the same row shape as
    `desktop.ojuny.dankMenu.menu`. The generator merges the two with
    `lib.recursiveUpdate` before writing the menu JSON, so an extra can add a
    new section or a child of an existing section without editing `menu`.
  - The editor only reads and writes `desktop.ojuny.dankMenu.menu`. Extra
    entries do not appear in the editor, and a GUI save never removes one.
  - A top-level row with `provider = "apps"` keeps no children, because the
    apps provider generates its own submenu.

### 05-applications

- `01-applist.nix` `[menu]`. Applications installed system-wide (D8),
  including dux-files (`dfiles`) as the default file browser, which replaces
  Nautilus. `dfiles` is authoritative for `inode/directory`, the trash scheme
  and the remote schemes while it is selected. yazi remains the terminal TUI on
  the Terminal page and is not a directory handler.
- `07-screenshot.nix` `[menu]`. DMS screenshot capture and annotation, OCR, the
  capture menu and the screenshot keybinds. The binds live in the always-active
  common mode.
- `02-multimedia.nix` `[menu]`. Viewers (media player, image viewer) and tools
  (OBS, Audacity, GIMP, satty).
- `03-office.nix` `[menu]`. Office suite, document tools, ArtCraft apps and
  Obsidian notes.
- `04-vesktop.nix` `[menu]`. Discord client.
- `05-steam.nix` `[menu]`. Steam, Proton GE, DW-Proton with DXVK-Sarek,
  Xbox controller support and gaming (D12). Steam is themed by default through
  Millennium and Adwaita-for-Steam; a switch turns the theming off.
- `06-kdeconnect.nix` `[menu]`, hidden. Phone notifications, file transfer
  and remote input. The page has no switch of its own: kcd, `sshfs` and the
  uinput device follow `desktop.ojuny.dux.plugins.dankKDEConnect.enable` on
  the DMS plugins page. The DMS plugin is pointed at the kcd-capable
  dux-plugins revision and sets its backend to kcd. When it is on, the
  firewall opens TCP/UDP 1714-1764 to local addresses only (RFC 1918,
  link-local and IPv6 ULA); it is the one default open port. Remote input
  uses the RemoteDesktop portal through `xdg-desktop-portal-generic` and
  `packages/ojuny-remote-portal.nix`.
- `08-appimage.nix` `[menu]`. App format compatibility. The AppImage half is
  the AppImage runtime and double-click handler: it enables `programs.appimage`,
  registers the binfmt handlers, installs a hidden `ojuny-appimage.desktop`
  handler, and sets it as the default for `application/vnd.appimage` and
  `application/x-iso9660-appimage`. The "AppImage environment includes" list
  adds packages only to the AppImage runtime, not to the system environment.
  The runtime also carries the system and Stylix fonts, icons, cursor and GTK
  theme. The same page has a Windows application engine dropdown. `none`
  leaves `.exe`, `.msi` and `.bat` unassociated. `wine` installs the stable
  Wine WoW64 full build (Mono and Gecko embedded) and `winetricks`, uses the
  shared prefix `~/.local/share/ojuny/wine/prefix`, and associates the three
  file types. The prefix profile is linked to the user's home, so
  `C:\users\<user>` resolves to `/home/<user>`, and the Z: drive is removed.
  Mounted media appear as D: (`/run/media/<user>`), E: (`/media`) and F:
  (`/mnt`), so installers that come inside ISO or IMG files run after the image
  is mounted with the existing Mount Disk Image handler. The prefix also gets
  DXVK (D3D 8 to 11), VKD3D-Proton (D3D 12, 64-bit and 32-bit), fsync, and a
  baseline winetricks set (corefonts, vcrun2019, vcrun2022, msxml6, riched20,
  quicktime72) on first use. The baseline runs automatically once and can be
  re-run from "Install common Windows dependencies". "VST and ASIO support" installs
  WineASIO, creates the standard VST folders, loads the virtual MIDI module, and
  adds WineASIO settings. ASIO uses PipeWire's JACK library directly. Command
  prompt, PowerShell and Registry editor launchers open inside the prefix;
  PowerShell must already be installed there. "Restart Wine prefix"
  runs `wineserver -k` for the shared prefix. Installed programs
  are exported from the prefix Desktop and Start Menu as menu entries with
  their application icons, and Wine's own menu integration is disabled so
  entries are not duplicated. `raven` installs the
  experimental Raven runtime instead, with its own prefix. Raven is not
  guaranteed to run a given program; `.bat` support is best-effort and
  interactive scripts need a terminal. Neither engine affects Steam or Proton.
  A failed Raven launch writes a report under `${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/raven`
  and opens a floating dialog with the log, the Raven revision, hardware, OS
  including `ID_LIKE`, kernel, compositor, selected session environment, the Raven issue tracker
  link, and a survey-mode relaunch button. Survey mode warns that it may break
  the Raven configuration and is gated by a confirmation. Wine writes its
  output and exit code to `${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/wine`
  without a dialog.

### 06-utility

- `00-dsearch.nix` `[menu]`. File search page for the dsearch file search indexer.
- `01-dux-files.nix` `[menu]`. Files page policy keys. At activation it merges
  those keys into `~/.config/dfiles/ui-settings.json` and leaves every other
  key and account untouched.
- `02-dux-calendar.nix` `[menu]`. Calendar page policy keys. At activation it
  merges them into `~/.config/dankcal/ui-settings.json` and leaves every other
  key and account untouched. Dux Calendar owns its initial view, so the page has
  no view control. Dux Calendar has no dashboard view yet, so a dashboard tab
  remains open work.
- `03-dgop.nix` `[menu]`. System monitor page for the dgop system resource HTTP API.
- `04-dux-edit.nix` `[menu]`. Edit page for the Dux Edit text and document
  editor; enabled by default and set as the default graphical text editor. At
  activation it merges its settings into `~/.config/dux/edit/settings.json` and
  leaves every other key untouched.
- `05-webapps.nix` `[menu]`. Chromium based web applications.
- `06-plugins.nix` `[menu]`. Dux Modular Shell plugins that ship with this desktop.

### 07-system

- `00-hardware.nix` `[no menu]` (generated). Filesystems, swap, kernel
  modules, microcode, hostPlatform (D5, D6).
- `00-host.nix` `[no menu]`. The host configuration: system and module list.
- `00-imports.nix` `[no menu]`. The import list that decides which pages a
  host loads.
- `00-secureboot.nix` `[menu]`. Secure Boot with Lanzaboote, the "Other systems"
  rEFInd helper switch and the recovery UKI switch. The recovery UKI is on by
  default. The multiboot helper is off by default and the installer enables it
  when another internal system is found.
- `_00-ssh-test.nix` `[no menu]`. Temporary SSH test module. It is not
  generated for any account, it is an explicit host edit used only for the
  test rig, and it is removed before release.
- `01-configuration.nix` `[menu]`. Kernel selection, hostname, time zone,
  locale, console keymap, the patches switch, the systemd-boot generation
  limit, and the package source controls. Kernel choices are LTS, latest, Zen,
  CachyOS latest, CachyOS LTS, Facter and Derived Minimal (Experimental). LTS
  is the default; Facter uses the
  kernel from the detected nixos-hardware profile and falls back to LTS.
  Derived Minimal (Experimental) builds a local, uncached kernel from a
  pinned 7.3 base, the detected hardware and the enabled features. Its group
  exposes static
  switches for Wi-Fi, USB networking, webcam, gamepad, Bluetooth, printing,
  LUKS, network filesystems, legacy hardware, and debug and tracing support.
  A switch forces its component in; detected hardware and declared features
  include theirs automatically.
  The
  package source group selects source, the newest release, or a named release
  from each repository's `binary-url.json`; the manual has its own selector and
  defaults to source. Options marked advanced are per-tool overrides and
  release tags.
  `system.stateVersion` present but never
  exposed (D15).
- `02-networking.nix` `[menu]`. NetworkManager, firewall, hosts, DNS and the
  WireGuard profile drop folder. Drop a `.conf` file into
  `~/.config/ojuny/wireguard` and it is imported into NetworkManager, where it
  appears in the DMS VPN panel. Removing the file removes the imported profile.
  "Connect VPN at boot" enables autoconnect for one named profile and disables
  it for every other VPN connection, so only one tunnel starts at boot.
- `03-bluetooth.nix` `[menu]`. Bluetooth pairing and services.
- `04-graphics.nix` `[menu]`. Graphics drivers, NVIDIA branches, hybrid
  PRIME and Mesa offload, compute accelerators and hardware acceleration.
  The Performance group has two independent switches. **Disable Visual
  Effects** forces off mango and DMS blur, shadows, transparency and
  elevation. **Disable Animations** forces off mango animations and DMS
  animation durations. Border rounding and gaps stay. The GPU vendor target
  `auto` reads the facter report; the other targets are manual overrides.
  When a nixos-hardware profile owns the GPU settings, the profile page marks
  them managed and the manual driver, PRIME and bus ID controls do not take
  effect. The supported combinations are listed in `hardware-matrix.md`.
- `08-accessibility.nix` `[menu]`. Orca screen reader, braille, the themed wvkbd
  on-screen keyboard with focus auto show/hide and a tray toggle, colour
  profiles and the keyboard and mouse accessibility binds. The on-screen
  keyboard is off by default; enable it on this page. Super+Alt+O starts or
  signals it, and the tray icon toggles it. The tray is a small StatusNotifierItem process, so no
  XEmbed proxy is installed. `--auto` requires a client that enables
  text-input-v3: terminals never trigger it, and GTK applications depend on
  their input-method path, so use the keybind or the tray there.
- `09-facter.nix` `[menu]`. Hardware profile selection through the `facter`
  widget, which reads `facter.json` and shows the detected model, profile,
  coverage state, effective GPU layout and its source. `auto` uses
  `regenerate-hardware`; a concrete profile is a manual override.
  Applying a change rewrites the discovered `system-hardware-quirks` module
  with `nix run .#regenerate-hardware -- --profile-only`.
- `07-plymouth.nix` `[menu]`. Stylix-coloured Plymouth boot splash with the Ojuny logo.
- `10-mounts.nix` `[menu]`. Additional internal mounts, external media and
  filesystem maintenance. devmon, udisks2 and gvfs automount removable media,
  and mounting is passwordless for active local sessions. Two switches make a
  USB copy safe to unplug: synchronous writes and the drive write-cache
  disable. See [13-external-media.md](13-external-media.md) for the guarantee
  and its limits.

### backend

- `00-colors.nix` `[no menu]`. Named color helpers derived from the stylix
  palette.
- `03-user-editor.nix` `[no menu]`. Editor selection, the micro colorscheme
  and text MIME defaults.
- `10-hardware-profile.nix` `[no menu]`. Hardware profile table and GPU
  variant resolution from the facter report.
- `11-boot.nix` `[no menu]`. First-boot timing, the rEFInd multiboot helper
  option and service, and EFI boot order maintenance.
- `13-recovery-backend.nix` `[no menu]`. Declares the recovery UKI switch, then
  builds and signs the UKI.
- `device-quirks.nix` `[no menu]`. Machine-specific kernel parameters, udev
  rules, libinput overrides and modprobe options.

### patches

- `00-patches.nix` `[no menu]`. Imports every `patch-*` module under
  `modules/patches/` while `ojuny.patches` is enabled.
- Patch modules follow the default shape in `templates/_patch.nix`: a
  `flake.modules.nixos.patch-<name>` wrapper with the enable toggle, annotation,
  conditional backend imports and Home Manager shared-modules link, plus
  `flake.modules.nixos.<name>-backend` and
  `flake.modules.homeManager.<name>-backend` modules with
  `options = { ... };` and `config = { ... };` sections. Option assignments and
  `@option` annotations live in the backend's plain `config` set, not in the
  wrapper or inside a `lib.mkIf` body.
- The template pre-includes six patches: `patch-development`, `patch-docker`,
  `patch-flatpak`, `patch-nixshell`, `patch-remote-desktop` and
  `patch-virtualization`. All six have counterparts in the `ojuny-patches`
  registry and must be kept in sync with it. Impermanence is not pre-included;
  install `patch-impermanence` from the registry when needed. Do not edit a
  pre-included copy only in the template.
- Additional patches are installed with `ojuny-patches install <id>`, which
  places `<id>.nix` in `modules/patches/`; `00-patches.nix` imports it as a
  local module. The settings menu then shows one page per installed patch.
  `ojuny-patches list available` lists what the registry offers, and the
  registry is the source of truth for patch names, metadata and content.
- Editor patches: `patch-development` (VSCodium, language servers and
  formatters), plus `patch-nixvim`, `patch-emacs`, `patch-helix` and
  `patch-zed`. Helix and Zed theme through Stylix and each own a
  `defaultEditor` switch that is off by default.
- Patch defaults do not grant security groups. The Docker patch installs and
  enables the daemon but does not add normal users to `docker`, because that
  group is root-equivalent; use `sudo docker ...` or enable rootless mode.
  The Virtualization patch enables libvirtd but does not add users to
  `libvirtd`; polkit is the intended path, so `virsh -c qemu:///system` and
  virt-manager work from a local session with a polkit agent. Adding a user to
  either group is a manual host decision.
- The Flatpak patch installs Flatpak and Bazaar and declares no remote. Bazaar
  prompts for Flathub on first launch; `flatpak remote-add` stays a user
  action.

## Coverage ledger

[Dux Modular Shell settings coverage](dux-settings-coverage.md) is the row ledger for the migration. The machine-readable copy is [dux-settings-coverage.csv](dux-settings-coverage.csv).

At migration time 1099 of 1418 rows are covered under `desktop.ojuny.dux` (counted from the `status` column of `dux-settings-coverage.csv` on 2026-11-03). Each row is in one of four states: covered, stylix-owned through an exposed stylix option, deferred with a phase in the coverage document, or unexposed with a stated reason. A row marked uncovered in the ledger is not claimed as covered here.

## 5. Resolved decisions

- D1a mangoWM + Dux Modular Shell only.
- D2a manual install, generated `hardware.nix` only.
- D3a template options under top-level `ojuny.*`.
- D4 page set as listed above (proposed pages under review).
- D5 no `@menu` means not a menu; unannotated values never shown at the top
  level (inside an annotated `submodule` block they still render unless
  `hidden = true`).
- D6a generated files kept in `modules/`, `hardware.nix` is not a menu.
- D7a one file declares the nixos and/or home-manager module it needs.
- D8 commonsettings and applist as defined.
- D9a dedicated login page.
- D10 all update tooling in `02-core/10-updates.nix`.
- D11a shell and ghostty in `02-core/08-terminal.nix`, fonts in
  `02-core/05-typography.nix`.
- D12 Steam built in; Prism Launcher through `patch-prismlauncher`.
- D13 system-specific settings in the system directory; per-user settings in
  that user's `user.nix`; all system files templated except generated
  `hardware.nix`.
- D14a bash setup script.
- D15a stateVersion never exposed.
- D16 no rebuild from the script.
- D17 fastfetch included, default `fastfetch-den`, `user` as default user.
- D18a experimental-features flag on every nix call until the applied config
  enables the features permanently.
- T1 the template includes nix-settings-gui, ojuny-welcome, nix-regedit,
  nix-shell-gui, and simple-nix-update-gui; dendrite-menu is dropped.
- T2 nix-shell-gui and nix-regedit in `02-core/11-nixsettings.nix`;
  nix-settings-gui and simple-nix-update-gui in `02-core/10-updates.nix`.
- Lockscreen and power in `07-system/06-lock.nix` and `07-system/05-power.nix`.
- Fold confirmations: wallpaper into `02-core/05-theme.nix`, workspaces into
  `03-desktop/06-mangoworkspaces.nix`, OSD into `03-desktop/09-osd.nix`.

## 6. Remaining open

- Confirm the proposed pages to include.
