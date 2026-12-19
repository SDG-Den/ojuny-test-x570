/*
  @menu
  displayname = "Dux Edit";
  icon = "accessories-text-editor-symbolic";
  order = 50;
  description = "Dux Edit text and document editor";
  category = "06-Utility";
*/

{ self, inputs, ... }: {

  flake.modules.nixos.desktop-dux-edit =
    { ... }:
    {
      imports = [ inputs.dux-edit.nixosModules.default ];

      config = {
        # @option widget = "switch"; label = "Enable Dux Edit"; group = "Dux Edit"; groupOrder = 10; order = 10; description = "Install Dux Edit as the default graphical text editor.";
        programs.dux-edit.enable = true;
      };
    };

}
