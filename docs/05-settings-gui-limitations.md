# 05 - Settings GUI limitations

`nix-settings-gui` reads `@option` comments from the source and binds each one
to the assignment directly below it. The assignment must be a direct attribute
binding in a module body, or in an attribute set that the module evaluates
directly.

This file is the authoritative rule. If a control does not appear, fix the
module shape. Do not change `nix-settings-gui` to accept a shape it documents
as unsupported.

## Annotated options must not live in a list of attribute sets

This is not a scanner bug. It is a documented limitation with a fixed rule:
annotated options belong in a plain attribute set, not in a list. Do not patch
the GUI, the scanner, or the parser to accept lists.

This fails and the controls will not appear:

```nix
config = lib.mkMerge [
  {
    # @option widget = "switch"; label = "Enable example";
    ojuny.example.enable = true;
  }
  (lib.mkIf active {
    services.example.enable = true;
  })
];
```

Any of these shapes fail for the same reason:

```nix
# A list literal of attribute sets.
config = [
  {
    # @option widget = "switch"; label = "Enable example";
    ojuny.example.enable = true;
  }
];

# A list produced by map, forEach or a generator.
config = map (name: {
  # @option widget = "switch"; label = name;
  ojuny.example.${name}.enable = true;
}) names;

# An optional attribute set produced by a function call.
config = lib.optionalAttrs active {
  # @option widget = "switch"; label = "Enable example";
  ojuny.example.enable = true;
};
```

The scanner sees a list of expressions, or a function call, not a sequence of
attribute bindings, so the annotated assignment is never collected.

This works:

```nix
# @option widget = "switch"; label = "Enable example";
ojuny.example.enable = true;

config = lib.mkIf active {
  services.example.enable = true;
};
```

`lib.mkIf` is fine for Nix evaluation, but the settings scanner does not
descend into the conditional body. An annotation placed there can be dropped,
so the control does not appear in the GUI even though the assignment runs. Keep
the annotated assignment in a plain attribute set when the control must be
editable:

```nix
# @option widget = "switch"; label = "Service";
services.example.enable = true;
```

The same rule applies to `lib.mkMerge`, list literals, `map`, `forEach` and
`lib.optionalAttrs`. Nix accepts the expression; the GUI does not see the
annotation. Move only the annotated assignment, not the gated logic.

The rule is about the shape of the surrounding expression, not about the
function that gates it. `lib.mkMerge` is the common offender, but any list
literal, `map`, `forEach` or `lib.optionalAttrs` call that contains annotated
attribute sets has the same failure mode.

## The patch-authoring pattern

Use the default patch shape from `templates/_patch.nix`: a wrapper module plus
NixOS and Home Manager backend modules.

The wrapper module declares only the enable option, its `@option` annotation and
disabled default, imports the backends, and links the Home Manager backend:

```nix
{ self, ... }:
{
  flake.modules.nixos.patch-example =
    args@{ config, lib, pkgs, options, ... }:
    {
      options = {
        ojuny.patch.example.enable = lib.mkEnableOption "the Example patch";
      };

      imports = [
        (lib.mkIf (
          config.ojuny.patch.example.enable && (config.ojuny.patches or true)
        ) (self.modules.nixos.example-backend args))
      ];

      config = {
        # @option widget = "switch"; label = "Example patch"; group = "Patches"; description = "Enable the Example patch.";
        ojuny.patch.example.enable = false;

        home-manager.sharedModules = lib.mkIf (
          config.ojuny.patch.example.enable && (config.ojuny.patches or true)
        ) [ self.modules.homeManager.example-backend ];
      };
    };
}
```

The backend module declares the options and keeps annotated option assignments
in its plain `config = { ... }` set. Keep that set unmerged (do not add
`// lib.optionalAttrs` around `config`) and keep annotated assignments out of
any `lib.mkIf` body; gate unannotated install logic with `lib.mkIf`:

```nix
{ config, lib, pkgs, options, ... }:
let
  cfg = config.ojuny.patch.example;
  active = cfg.enable && (config.ojuny.patches or true);
in
{
  options = {
    ojuny.patch.example.extra = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable the extra service.";
    };
  };

  config = {
    # @option widget = "switch"; label = "Extra service"; group = "Example";
    ojuny.patch.example.extra = false;

    services.example.enable = lib.mkIf active true;
  };
}
```

Add a matching `flake.modules.homeManager.<name>-backend` module when the patch
needs Home Manager configuration. Keep non-enable option declarations,
assignments and annotations out of the wrapper `config`.

If the gated logic must be conditional per option, use `lib.mkIf` on the
assignment inside the backend `config` set. Do not collect annotated assignments
into a list or `lib.mkMerge`.

## Checklist before submitting a patch or module

1. Every `@option` above an option assignment sits in that option's backend
   plain `config = { ... }` set, directly above the assignment. The wrapper
   holds only the enable annotation and assignment.
2. The wrapper imports the NixOS backend and links the Home Manager backend;
   the backend bindings are named `<name>-backend`.
3. No `@option` appears inside a `lib.mkIf` body, `lib.mkMerge`, a list
   literal, `map`, `forEach` or `lib.optionalAttrs`, and the backend `config`
   set is not merged with `//`.
4. Install logic that must be conditional uses `lib.mkIf` on unannotated
   assignments or conditionally imports the backend.
5. Search the file for `mkIf`, `mkMerge` and `} //` before submitting. If any
   appears around annotated options, fix the shape.
6. Open the settings page and confirm the control renders with its label,
   group, order and `visibleWhen` gate.

## Other limits

- The GUI edits the assignment's value span; it cannot create an option.
- Dynamic attribute names (`${...}`) are not addressable.
- A value wrapped in `let`, `with` or parentheses is peeled for editing; a
  value wrapped in a function call is not rewritten.
- The menu editor reads and writes only `desktop.ojuny.dankMenu.menu`. Rows a
  patch or module assigns to `desktop.ojuny.dankMenu.extraEntries` are merged at
  build time, do not appear in the editor, and are never removed by a GUI save.
- Custom widgets own their data. `facter` finds the first `facter.json` in the
  flake, falling back to `modules/facter.json`; `docker` reads and writes the
  container set. Neither resolves a Nix expression. Keep their attached
  assignments literal or in the shape the widget documents.
- Numeric controls must state their unit through `unit` or through the label.
  The settings check rejects a spin or slider that counts a quantity without
  one.
- The dashboard sysmon group is edited by a dedicated card editor selected by
  card id. `dashCards.<id>.config` contains a list of metric records, so an
  `@option` comment cannot describe it; keep card defaults and choices in the
  catalog or a dedicated widget, not inside `dashCards`.
- The application wraps the selected icon theme so icon lookup inherits
  Adwaita and hicolor. A theme that renames an icon instead of providing the
  standard name still falls back to `emblem-system-symbolic`; add a mapping in
  `src/widgets/dms_catalog.rs` or the menu/category catalog when a specific
  symbol is required.
- Selecting text in GTK applications is a general GTK/Wayland issue, not a
  settings GUI defect, and not related to the on-screen keyboard tray. The same
  loss has occurred on other NixOS configurations. Its cause is not
  established, and it resolved on this device without a known change. Do not
  add a settings GUI workaround; if it returns, capture it at the shared layer.
- The XEmbed OSK tray was replaced by a native StatusNotifierItem tray because
  `xembedsniproxy` creates an override-redirect X11 window on wlroots that
  interferes with pointer and keyboard focus. The native tray has no X11
  window.
