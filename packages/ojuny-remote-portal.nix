{ pkgs }:
pkgs.runCommand "ojuny-remote-portal" { } ''
  mkdir -p "$out/libexec" "$out/share/xdg-desktop-portal/portals" "$out/share/dbus-1/services" "$out/share/systemd/user"
  install -Dm755 ${pkgs.xdg-desktop-portal-generic}/libexec/xdg-desktop-portal-generic "$out/libexec/xdg-desktop-portal-generic"
  cat > "$out/share/xdg-desktop-portal/portals/ojuny-remote.portal" <<EOF
  [portal]
  DBusName=org.freedesktop.impl.portal.desktop.generic
  Interfaces=org.freedesktop.impl.portal.RemoteDesktop
  UseIn=wlroots;
  EOF
  cat > "$out/share/dbus-1/services/org.freedesktop.impl.portal.desktop.generic.service" <<EOF
  [D-BUS Service]
  Name=org.freedesktop.impl.portal.desktop.generic
  Exec=$out/libexec/xdg-desktop-portal-generic
  SystemdService=xdg-desktop-portal-generic.service
  EOF
  cat > "$out/share/systemd/user/xdg-desktop-portal-generic.service" <<EOF
  [Unit]
  Description=Generic XDG Desktop Portal Backend for Wayland Compositors
  PartOf=graphical-session.target
  After=graphical-session.target

  [Service]
  Type=dbus
  BusName=org.freedesktop.impl.portal.desktop.generic
  ExecStart=$out/libexec/xdg-desktop-portal-generic
  Restart=on-failure
  RestartSec=2

  [Install]
  WantedBy=graphical-session.target
  EOF
''
