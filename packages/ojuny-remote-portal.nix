{ pkgs }:
pkgs.writeTextFile {
  name = "ojuny-remote-portal";
  destination = "/share/xdg-desktop-portal/portals/ojuny-remote.portal";
  text = ''
    [portal]
    DBusName=org.freedesktop.impl.portal.desktop.generic
    Interfaces=org.freedesktop.impl.portal.RemoteDesktop
    UseIn=wlroots;
  '';
}
