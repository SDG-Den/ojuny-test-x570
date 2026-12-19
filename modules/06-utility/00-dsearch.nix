/*
  @menu
  displayname = "Dsearch";
  icon = "system-search-symbolic";
  order = 10;
  description = "dsearch file search indexer";
  category = "06-Utility";
*/

{ self, ... }: {

  flake.modules.nixos.desktop-dsearch =
    { ... }:
    {
      imports = [ self.modules.nixos.desktop-dsearch-backend ];

      config = {
        # @option widget = "switch"; label = "Enable dsearch"; group = "Search"; groupOrder = 10; order = 10; description = "Run the dsearch indexer as a user service.";
        ojuny.tools.dsearch.enable = true;

        # @option widget = "list"; label = "Index paths"; group = "Search"; groupOrder = 10; order = 20; itemLabel = "Path"; addLabel = "Add path"; description = "Paths indexed by dsearch.";
        ojuny.tools.dsearch.indexPaths = [ "~" ];

        # @option widget = "spin"; label = "Max depth"; group = "Search"; groupOrder = 10; order = 30; min = 0; max = 64; description = "Maximum directory depth per index path. 0 means unlimited.";
        ojuny.tools.dsearch.maxDepth = 6;

        # @option widget = "switch"; label = "Exclude hidden"; group = "Search"; groupOrder = 10; order = 40;
        ojuny.tools.dsearch.excludeHidden = true;

        # @option widget = "switch"; label = "Extract EXIF"; group = "Search"; groupOrder = 10; order = 50;
        ojuny.tools.dsearch.extractExif = true;

        # @option widget = "spin"; label = "Workers"; group = "Search"; groupOrder = 10; order = 60; min = 1; max = 32;
        ojuny.tools.dsearch.workerCount = 4;

        # @option widget = "switch"; label = "HTTP API"; group = "Search"; groupOrder = 10; order = 70; description = "The HTTP API has no authentication. Leave off unless another client needs it.";
        ojuny.tools.dsearch.httpEnabled = false;

        # @option widget = "spin"; label = "Max file size"; group = "Search"; groupOrder = 10; order = 80; min = 1024; max = 1073741824; step = 1024; unit = "B";
        ojuny.tools.dsearch.maxFileBytes = 2097152;
      };
    };

}
