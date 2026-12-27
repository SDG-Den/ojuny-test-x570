/*
  @menu
  displayname = "KDE Connect";
  icon = "phone-symbolic";
  order = 60;
  description = "KDE Connect integration";
  category = "05-Applications";
  hidden = true;
*/

{ self, inputs, ... }: {

  flake.modules.nixos.applications-kdeconnect =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      enabled = config.desktop.ojuny.dux.plugins.dankKDEConnect.enable;
    in
    {
      # kcd is the phone connect daemon; keep the KDE Connect package off.
      programs.kdeconnect.enable = false;

      # kcd remote input creates virtual input devices through uinput.
      hardware.uinput.enable = lib.mkIf enabled true;

      # kcd's sftp plugin mounts the phone with sshfs.
      environment.systemPackages = lib.mkIf enabled [ pkgs.sshfs-fuse ];

      # kcd uses UDP/TCP 1716 and TCP 1739-1764. Keep only source-scoped rules.
      networking.firewall.extraCommands = lib.mkIf (enabled && config.networking.firewall.enable) ''
        for source in 10.0.0.0/8 172.16.0.0/12 192.168.0.0/16 169.254.0.0/16; do
          iptables -w -A nixos-fw -s "$source" -p tcp --dport 1714:1764 -j nixos-fw-accept
          iptables -w -A nixos-fw -s "$source" -p udp --dport 1714:1764 -j nixos-fw-accept
        done
        for source in fc00::/7 fe80::/10; do
          ip6tables -w -A nixos-fw -s "$source" -p tcp --dport 1714:1764 -j nixos-fw-accept
          ip6tables -w -A nixos-fw -s "$source" -p udp --dport 1714:1764 -j nixos-fw-accept
        done
      '';

    };

  flake.modules.homeManager.applications-kdeconnect =
    {
      lib,
      osConfig ? { },
      pkgs,
      ...
    }:
    let
      enabled = (osConfig.desktop.ojuny.dux.plugins or { }).dankKDEConnect.enable or false;
      kcd = pkgs.buildGoModule {
        pname = "kcd";
        version = "e24fe0d";
        src = inputs.kcd;
        vendorHash = "sha256-is7t5CaZA6HRaRzyGXTtgne/n7N2G0ffOTpj7mZGq6k=";
        subPackages = [ "cmd/kcd" ];
        env.CGO_ENABLED = "0";
        ldflags = [
          "-s"
          "-w"
          "-X main.version=e24fe0d"
        ];
      };
      kcdPath = lib.makeBinPath [
        pkgs.coreutils
        pkgs.openssh
        pkgs.sshfs-fuse
        pkgs.wl-clipboard
        pkgs.wtype
        pkgs.xdg-utils
        pkgs.ydotool
      ];
      kcdCleanupMounts = pkgs.writeShellScript "kcd-cleanup-sftp-mounts" ''
        shopt -s nullglob
        for mount in "''${XDG_RUNTIME_DIR}"/kcd/mnt/kcd-sftp-*; do
          fusermount3 -uz "$mount" >/dev/null 2>&1 || true
        done
      '';
    in
    {
      xdg.configFile."kcd/kcd.toml" = lib.mkIf enabled {
        text = ''
          device_name = "${(osConfig.networking or { }).hostName or "ojuny"}"

          [mousepad]
          backend = "auto"

          [presenter]
          backend = "auto"

          [sftp]
          backend = "auto"
          auto_open = true
        '';
      };

      home.packages = lib.mkIf enabled [ kcd ];

      systemd.user.services.kcd = lib.mkIf enabled {
        Unit = {
          Description = "Headless KDE Connect daemon";
          After = [ "graphical-session.target" ];
          PartOf = [ "graphical-session.target" ];
        };
        Service = {
          ExecStartPre = "${kcdCleanupMounts}";
          ExecStart = "${kcd}/bin/kcd daemon";
          Environment = "PATH=${kcdPath}:/run/wrappers/bin:/run/current-system/sw/bin";
          Restart = "on-failure";
          RestartSec = "2";
        };
        Install.WantedBy = [ "default.target" ];
      };
    };

}
