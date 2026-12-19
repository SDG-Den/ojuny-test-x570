/*
  @menu
  displayname = "System monitor";
  icon = "utilities-system-monitor-symbolic";
  order = 40;
  description = "System resource monitor";
  category = "06-Utility";
*/

{ self, ... }: {

  flake.modules.nixos.desktop-dgop =
    { ... }:
    {
      imports = [ self.modules.nixos.desktop-dgop-backend ];

      config = {
        # @option widget = "switch"; label = "dgop HTTP API"; group = "System resources"; groupOrder = 40; order = 10; description = "Dux Modular Shell uses the embedded dgop library. Enable this only for clients that call the HTTP API.";
        ojuny.tools.gop.enable = false;

        # @option widget = "spin"; label = "API port"; group = "System resources"; groupOrder = 40; order = 20; min = 1024; max = 65535; visibleWhen.path = "ojuny.tools.gop.enable"; visibleWhen.equals = true;
        ojuny.tools.gop.apiPort = 63484;
      };
    };

}
