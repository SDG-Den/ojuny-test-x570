/*
  @menu
  displayname = "Edit";
  icon = "accessories-text-editor-symbolic";
  order = 50;
  description = "Text and document editor";
  category = "06-Utility";
*/

{ self, inputs, ... }: {

  flake.modules.nixos.desktop-dux-edit =
    { ... }:
    {
      imports = [
        inputs.dux-edit.nixosModules.default
        self.modules.nixos.desktop-dux-edit-backend
      ];

      config = {
        # @option widget = "switch"; label = "Enable Dux Edit"; group = "Dux Edit"; groupOrder = 10; order = 10; description = "Install Dux Edit as the default graphical text editor.";
        programs.dux-edit.enable = true;

        # @option widget = "dropdown"; label = "View mode"; group = "Editor"; groupOrder = 20; order = 10; choices = [ "simple" "advanced" ]; description = "Simple hides advanced editing surfaces; advanced shows the full interface.";
        ojuny.tools.duxEdit.viewMode = "advanced";

        # @option widget = "switch"; label = "Monospace font"; group = "Editor"; groupOrder = 20; order = 20; description = "Use the monospace font for the editor.";
        ojuny.tools.duxEdit.useMonospace = true;

        # @option widget = "text"; label = "Font family"; group = "Editor"; groupOrder = 20; order = 30; description = "Editor font family. Leave empty to use the theme font.";
        ojuny.tools.duxEdit.fontFamily = "";

        # @option widget = "spin"; label = "Font size"; group = "Editor"; groupOrder = 20; order = 40; min = 8; max = 48; description = "Editor font size.";
        ojuny.tools.duxEdit.fontSize = 14;

        # @option widget = "switch"; label = "Show line numbers"; group = "Editor"; groupOrder = 20; order = 50;
        ojuny.tools.duxEdit.showLineNumbers = true;

        # @option widget = "switch"; label = "Highlight current line"; group = "Editor"; groupOrder = 20; order = 60;
        ojuny.tools.duxEdit.highlightCurrentLine = true;

        # @option widget = "switch"; label = "Show minimap"; group = "Editor"; groupOrder = 20; order = 70;
        ojuny.tools.duxEdit.showMinimap = false;

        # @option widget = "dropdown"; label = "Line wrapping"; group = "Editor"; groupOrder = 20; order = 80; choices = [ "auto" "on" "off" ]; description = "auto wraps prose and Markdown; on wraps everything; off never wraps.";
        ojuny.tools.duxEdit.wrapMode = "auto";

        # @option widget = "spin"; label = "Tab width"; group = "Editor"; groupOrder = 20; order = 90; min = 1; max = 8; description = "Tab width in columns.";
        ojuny.tools.duxEdit.tabWidth = 4;

        # @option widget = "switch"; label = "Insert spaces"; group = "Editor"; groupOrder = 20; order = 100; description = "Insert spaces instead of tabs.";
        ojuny.tools.duxEdit.insertSpaces = false;

        # @option widget = "switch"; label = "Vim keys"; group = "Editor"; groupOrder = 20; order = 110; description = "Enable Vim-style navigation keys.";
        ojuny.tools.duxEdit.vimKeys = false;

        # @option widget = "switch"; label = "Auto save"; group = "Saving"; groupOrder = 30; order = 10; description = "Save changed files automatically.";
        ojuny.tools.duxEdit.autoSave = false;

        # @option widget = "switch"; label = "Restore session"; group = "Saving"; groupOrder = 30; order = 20; description = "Restore the previous session on start.";
        ojuny.tools.duxEdit.restoreSession = true;

        # @option widget = "dropdown"; label = "Close behavior"; group = "Saving"; groupOrder = 30; order = 30; choices = [ "quit" "background" ]; description = "What closing the window does.";
        ojuny.tools.duxEdit.closeBehavior = "quit";

        # @option widget = "switch"; label = "Spellcheck"; group = "Spellcheck"; groupOrder = 40; order = 10;
        ojuny.tools.duxEdit.spellcheckEnabled = true;

        # @option widget = "text"; label = "Spellcheck language"; group = "Spellcheck"; groupOrder = 40; order = 20; description = "Language code, or auto to follow the system locale.";
        ojuny.tools.duxEdit.spellcheckLanguage = "auto";

        # @option widget = "switch"; label = "Spellcheck strings"; group = "Spellcheck"; groupOrder = 40; order = 30;
        ojuny.tools.duxEdit.spellcheckStrings = false;

        # @option widget = "switch"; label = "Syntax highlighting"; group = "Syntax highlighting"; groupOrder = 45; order = 10;
        ojuny.tools.duxEdit.highlightEnabled = true;

        # @option widget = "dropdown"; label = "Markdown preview"; group = "Markdown"; groupOrder = 50; order = 10; choices = [ "off" "split" "stack" "full" ];
        ojuny.tools.duxEdit.markdownPreviewMode = "off";

        # @option widget = "switch"; label = "Formatting toolbar in advanced mode"; group = "Markdown"; groupOrder = 50; order = 20;
        ojuny.tools.duxEdit.formatToolbarAdvanced = true;

        # @option widget = "switch"; label = "Formatting toolbar in simple mode"; group = "Markdown"; groupOrder = 50; order = 30;
        ojuny.tools.duxEdit.formatToolbarSimple = false;

        # @option widget = "dropdown"; label = "Formatting toolbar placement"; group = "Markdown"; groupOrder = 50; order = 40; choices = [ "toolbar" "top" "bottom" "left" "right" ];
        ojuny.tools.duxEdit.formatToolbar = "toolbar";

        # @option widget = "switch"; label = "Formatting toolbar search"; group = "Markdown"; groupOrder = 50; order = 50;
        ojuny.tools.duxEdit.formatToolbarSearch = true;

        # @option widget = "dropdown"; label = "Theme mode"; group = "Appearance"; groupOrder = 60; order = 10; choices = [ "auto" "light" "dark" ]; description = "auto follows the desktop theme.";
        ojuny.tools.duxEdit.themeMode = "auto";

        # @option widget = "dropdown"; label = "Interface style"; group = "Appearance"; groupOrder = 60; order = 20; choices = [ "expressive" "classic" ];
        ojuny.tools.duxEdit.interfaceStyle = "expressive";

        # @option widget = "dropdown"; label = "Density"; group = "Appearance"; groupOrder = 60; order = 30; choices = [ "spacious" "comfortable" "compact" "dense" ];
        ojuny.tools.duxEdit.density = "comfortable";
      };
    };

}
