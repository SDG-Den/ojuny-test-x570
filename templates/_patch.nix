/* @template
   label = "Patch";
   kind = "nixos";
   filename = "patch-my-patch.nix";
   output = "modules/patches";
   placeholders.name.label = "Patch name";
   placeholders.name.default = "my-patch";
   placeholders.name.hint = "patch-<name>";
   placeholders.namespace.label = "Option namespace";
   placeholders.namespace.default = "myPatch";
   placeholders.namespace.hint = "camelCase of the patch name";
   placeholders.title.label = "Menu title";
   placeholders.title.default = "My patch";
   placeholders.description.label = "Description";
   placeholders.description.default = "Adds a small custom feature to the host.";
*/

/*
  @menu
  displayname = "%%title%%";
  icon = "application-x-executable-symbolic";
  order = 100;
  description = "%%description%%";
  category = "Patches";
  systems = [ "all" ];
*/

{ self, inputs, ... }:

{
  flake.modules.nixos.patch-%%name%% =
    args@{ config, lib, pkgs, options, ... }:
    {
      options = {
        ojuny.patch.%%namespace%%.enable = lib.mkEnableOption "the %%title%% patch";
      };

      imports = [
        (lib.mkIf (
          config.ojuny.patch.%%namespace%%.enable && (config.ojuny.patches or true)
        ) (self.modules.nixos.%%name%%-backend args))
      ];

      config = {
        # @option widget = "switch"; label = "%%title%%"; group = "Patches"; description = "Enable the %%title%% patch.";
        ojuny.patch.%%namespace%%.enable = false;

        home-manager.sharedModules = lib.mkIf (
          config.ojuny.patch.%%namespace%%.enable && (config.ojuny.patches or true)
        ) [ self.modules.homeManager.%%name%%-backend ];
      };
    };

  flake.modules.nixos.%%name%%-backend =
    { config, lib, pkgs, options, ... }:
    {
      options = { };

      config = { };
    };

  flake.modules.homeManager.%%name%%-backend =
    { config, lib, pkgs, osConfig ? { }, options, ... }:
    {
      options = { };

      config = { };
    };
}
