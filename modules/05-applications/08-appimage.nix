/*
  @menu
  displayname = "App format compatibility";
  icon = "application-x-executable-symbolic";
  order = 80;
  description = "AppImage support and a selectable Wine or Raven runtime for Windows files";
  category = "05-Applications";
*/

{ self, inputs, ... }: {

  flake.modules.nixos.applications-appimage =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      windowsShortcutsClear = import ../../packages/windows-shortcuts-clear.nix { inherit pkgs; };
    in
    {
      imports = [ self.modules.nixos.applications-appimage-backend ];

      options.ojuny.windows.engine = lib.mkOption {
        type = lib.types.enum [
          "none"
          "wine"
          "raven"
        ];
        default = "none";
        description = "Engine used for Windows .exe, .msi and .bat files.";
      };

      options.ojuny.windows.vstAsio = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Install WineASIO and the standard VST plugin folders for audio production applications.";
      };

      config = {
        # @option widget = "switch"; label = "AppImage support"; group = "AppImage"; description = "Run AppImage files by double-clicking and from the terminal.";
        ojuny.appimage.enable = true;

        # @option widget = "switch"; label = "Register with binfmt"; group = "AppImage"; advanced = true; description = "Let the kernel run executable AppImage files through appimage-run.";
        ojuny.appimage.binfmt = true;

        # @option widget = "packages"; label = "AppImage environment includes"; group = "AppImage"; description = "Packages added to the AppImage runtime environment. They are not installed system-wide; they are available only to AppImage applications.";
        ojuny.appimage.extraPackages = [ ];

        # @option widget = "dropdown"; label = "Windows application engine"; group = "Windows applications"; groupOrder = 20; order = 1; choices = [ "none" "wine" "raven" ]; description = "Engine for .exe, .msi and .bat files. none leaves the types unassociated. Wine uses a shared prefix at ~/.local/share/ojuny/wine/prefix. Raven is the experimental sandboxed runtime. This does not affect Steam or Proton.";
        ojuny.windows.engine = "wine";

        # @option widget = "switch"; label = "VST and ASIO support"; group = "Windows applications"; groupOrder = 20; order = 5; visibleWhen.path = "ojuny.windows.engine"; visibleWhen.equals = "wine"; description = "Installs WineASIO into the shared prefix, creates the standard VST plugin folders, loads the virtual MIDI module, and adds a WineASIO settings entry. Intended for audio production applications such as Ableton Live. ASIO uses PipeWire's JACK library.";
        ojuny.windows.vstAsio = false;

        system.activationScripts.ojuny-windows-shortcuts =
          lib.mkIf (config.ojuny.windows.engine == "none")
            {
              deps = [ "users" ];
              text = lib.concatMapStrings (user: ''
                if [ -d ${lib.escapeShellArg user.home} ]; then
                  ${pkgs.util-linux}/bin/runuser -u ${lib.escapeShellArg user.name} -- ${pkgs.coreutils}/bin/env HOME=${lib.escapeShellArg user.home} ${windowsShortcutsClear}/bin/ojuny-windows-shortcuts-clear >/dev/null 2>&1 || true
                fi
              '') (lib.filter (user: user.isNormalUser && user.home != "/") (lib.attrValues config.users.users));
            };
      };
    };

  flake.modules.nixos.applications-appimage-raven =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.raven.nixosModules.default
        self.modules.nixos.applications-appimage-raven-backend
      ];

      options.ojuny.raven = {
        printers = lib.mkEnableOption "printing from Raven programs to Linux CUPS queues";
        vst3 = lib.mkEnableOption "the VST 3 plugin bridge in Raven";
      };

      config = {
        # @option widget = "switch"; label = "Print to CUPS printers"; group = "Windows applications"; groupOrder = 20; order = 11; visibleWhen.path = "ojuny.windows.engine"; visibleWhen.equals = "raven"; description = "Adds CUPS client tools to the Raven environment, so a prefix printer target of cups:QUEUE can hand receipt and report jobs to a Linux print queue as raw data.";
        ojuny.raven.printers = false;

        # @option widget = "switch"; label = "VST 3 plugin bridge"; group = "Windows applications"; groupOrder = 20; order = 12; visibleWhen.path = "ojuny.windows.engine"; visibleWhen.equals = "raven"; description = "Builds Raven's VST 3 bridge, raven-vsthost.exe and raven-vst.so, so a Linux host can run Windows VST 3 plugins through Raven.";
        ojuny.raven.vst3 = false;
      };
    };

  flake.modules.nixos.applications-appimage-wine =
    { ... }:
    {
      imports = [ self.modules.nixos.applications-appimage-wine-backend ];
    };

}
