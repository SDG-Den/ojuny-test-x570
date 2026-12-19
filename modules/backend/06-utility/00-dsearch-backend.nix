{ inputs, ... }: {

  flake.modules.nixos.desktop-dsearch-backend =
    { lib, ... }:
    {
      options.ojuny.tools.dsearch = {
        enable = lib.mkEnableOption "the dsearch indexer";
        indexPaths = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ "~" ];
          description = "Paths indexed by dsearch.";
        };
        maxDepth = lib.mkOption {
          type = lib.types.int;
          default = 6;
          description = "Maximum directory depth per index path. 0 means unlimited.";
        };
        excludeHidden = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Skip hidden files and directories.";
        };
        extractExif = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Extract EXIF metadata from images.";
        };
        workerCount = lib.mkOption {
          type = lib.types.int;
          default = 4;
          description = "Number of indexing workers.";
        };
        httpEnabled = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enable the unauthenticated HTTP API.";
        };
        maxFileBytes = lib.mkOption {
          type = lib.types.int;
          default = 2097152;
          description = "Largest file dsearch indexes, in bytes.";
        };
      };
    };

  flake.modules.homeManager.dux-dsearch =
    {
      lib,
      osConfig ? { },
      ...
    }:
    let
      dsearch = (osConfig.ojuny.tools or { }).dsearch or { };
    in
    {
      imports = [ inputs.ojuny-desktop.inputs.dux-search.homeModules.default ];

      config.programs.dsearch = lib.mkIf (dsearch.enable or false) {
        enable = true;
        config = {
          http_enabled = dsearch.httpEnabled or false;
          max_file_bytes = dsearch.maxFileBytes or 2097152;
          worker_count = dsearch.workerCount or 4;
          index_all_files = true;
          index_paths = map (path: {
            inherit path;
            max_depth = dsearch.maxDepth or 6;
            exclude_hidden = dsearch.excludeHidden or true;
            extract_exif = dsearch.extractExif or true;
          }) (dsearch.indexPaths or [ "~" ]);
        };
      };
    };

}
