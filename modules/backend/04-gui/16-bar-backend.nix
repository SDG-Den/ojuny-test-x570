{ inputs, ... }: {

  flake.modules.nixos.desktop-bar-backend =
    { config, lib, ... }:

    let
      presetActive = id: id != "none" && config.ojuny.dux.barPreset == id;
      barConfigs =
        lib.mapAttrs'
          (
            id: bar:
            lib.nameValuePair id (
              bar
              // {
                enabled = presetActive id;
                visible = presetActive id;
              }
              // lib.optionalAttrs config.ojuny.mango.flag.touchMode {
                islandInteractionMode = "click";
                islandUseOverlayLayer = true;
              }
            )
          )
          (
            config.desktop.ojuny.dux.barPresets
            // {
              custom = config.ojuny.dux.customBar;
            }
          );
    in
    {
      options.ojuny.dux.barPreset = lib.mkOption {
        type = lib.types.enum [
          "default"
          "taskbar"
          "status"
          "sidebar-left"
          "sidebar-right"
          "caelestia"
          "goth"
          "simple-island"
          "simple-bar"
          "custom"
          "none"
        ];
        default = "default";
        description = "Active bar preset. Apply with Save and Rebuild.";
      };

      options.ojuny.dux.customBar = lib.mkOption {
        type = lib.types.toml;
        default = inputs.ojuny-desktop.barPresets.customBase;
        description = "Editable settings for the custom bar preset.";
      };

      config = {

        assertions = [
          {
            assertion = builtins.all (name: config.desktop.ojuny.dux.barConfigs ? ${name}) [
              "default"
              "taskbar"
              "status"
              "sidebar-left"
              "sidebar-right"
              "caelestia"
              "goth"
              "simple-island"
              "simple-bar"
              "custom"
              "none"
            ];
            message = "the bar preset set is missing a preset";
          }
        ];

        desktop.ojuny.dux.barPreset = config.ojuny.dux.barPreset;

        desktop.ojuny.dux.barPresets = lib.recursiveUpdate inputs.ojuny-desktop.barPresets.presets {
          default.leftWidgets.dankCalendarAgenda = {
            enabled = config.desktop.ojuny.dux.plugins.dankCalendarAgenda.enable;
            _order = 35;
          };
          taskbar.rightWidgets.worldClock = {
            enabled = false;
            _order = 35;
          };
          status.rightWidgets.worldClock = {
            enabled = config.desktop.ojuny.dux.plugins.worldClock.enable;
            _order = 35;
          };
        };

        desktop.ojuny.dux.barConfigs = barConfigs;

      };
    };
}
