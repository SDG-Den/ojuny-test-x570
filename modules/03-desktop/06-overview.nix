/*
  @menu
  displayname = "Overview";
  icon = "preferences-desktop-workspaces-symbolic";
  order = 65;
  description = "Overview, workspace overview, jump mode, overcircle and switcher settings";
  category = "03-Desktop";
*/

{ self, ... }: {

  flake.modules.nixos.desktop-overview =
    { ... }:
    {
      imports = [ self.modules.nixos.desktop-overview-backend ];

      config = {
        # @option widget = "dropdown"; label = "Overview mode"; groupOrder = 1; group = "Mode"; order = 1; choices = [ "overview" "jumpmode" "workspaces" "overcircle" "switcher" ]; description = "Mode used by the ALT+Tab overview bind.";
        ojuny.overview.type = "overcircle";

        # @option widget = "spin"; label = "Inner gap"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overview"; group = "Standard overview"; groupOrder = 10; min = 0; max = 1000; unit = "px"; description = "Gap between overview cards. Also used by overcircle.";
        desktop.ojuny.mango.global.overview_gap_inner = 5;

        # @option widget = "spin"; label = "Outer gap"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overview"; group = "Standard overview"; groupOrder = 10; order = 20; min = 0; max = 1000; unit = "px"; description = "Gap between the overview grid and the monitor edges. Also used by overcircle.";
        desktop.ojuny.mango.global.overview_gap_outer = 30;

        # @option widget = "switch"; label = "Enable hot corner"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overview"; group = "Hot corner"; groupOrder = 15; description = "Enter the standard overview when the pointer enters the selected corner.";
        ojuny.mango.flag.enable_hotarea = false;

        # @option widget = "dropdown"; label = "Hot corner"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overview"; group = "Hot corner"; groupOrder = 15; order = 10; choices = [ "top-left" "top-right" "bottom-left" "bottom-right" ]; description = "Corner that triggers the hot area.";
        ojuny.mango.enum.hotarea_corner = "bottom-left";

        # @option widget = "spin"; label = "Hot corner size"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overview"; group = "Hot corner"; groupOrder = 15; order = 20; min = 1; max = 1000; unit = "px"; description = "Width and height of the hot-area trigger.";
        desktop.ojuny.mango.global.hotarea_size = 10;

        # @option widget = "switch"; label = "Disable while fullscreen"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overview"; group = "Hot corner"; groupOrder = 15; order = 30; description = "Do not trigger the hot area while a fullscreen window is focused.";
        ojuny.mango.flag.hotarea_disable_on_fullscreen = true;

        # @option widget = "text"; label = "Jump labels"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "jumpmode"; group = "Jump mode"; groupOrder = 20; description = "Characters assigned as jump hints, in order.";
        desktop.ojuny.mango.global.jump_labels = "HJKLASDFGQWERTYUIOPZXCVBNM";

        # @option widget = "spin"; label = "Jump label border width"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "jumpmode"; group = "Jump mode"; groupOrder = 20; order = 20; min = 0; max = 20; unit = "px"; advanced = true;
        desktop.ojuny.mango.global.jump_label_decorate_border_width = 2;

        # @option widget = "spin"; label = "Jump label corner radius"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "jumpmode"; group = "Jump mode"; groupOrder = 20; order = 30; min = 0; max = 40; unit = "px"; advanced = true;
        desktop.ojuny.mango.global.jump_label_decorate_corner_radius = 5;

        # @option widget = "text"; label = "Jump label font"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "jumpmode"; group = "Jump mode"; groupOrder = 20; order = 40; advanced = true; description = "Font description for jump labels.";
        desktop.ojuny.mango.global.jump_label_decorate_font_desc = "CaskaydiaCove Nerd Font Mono 16";

        # @option widget = "spin"; label = "Jump label padding (horizontal)"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "jumpmode"; group = "Jump mode"; groupOrder = 20; order = 50; min = 0; max = 64; unit = "px"; advanced = true;
        desktop.ojuny.mango.global.jump_label_decorate_padding_x = 10;

        # @option widget = "spin"; label = "Jump label padding (vertical)"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "jumpmode"; group = "Jump mode"; groupOrder = 20; order = 60; min = 0; max = 64; unit = "px"; advanced = true;
        desktop.ojuny.mango.global.jump_label_decorate_padding_y = 10;

        # @option widget = "dropdown"; label = "Overcircle scope"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overcircle"; group = "Overcircle"; groupOrder = 25; choices = [ "all" "current" ]; description = "Cycle every window or only the current tagset.";
        ojuny.overview.overcircle.type = "current";

        # @option widget = "slider"; label = "Overcircle center ratio"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "overcircle"; group = "Overcircle"; groupOrder = 25; order = 20; min = 0.1; max = 0.9; step = 0.05; description = "Width of the focused column as a fraction of the usable screen width.";
        desktop.ojuny.mango.global.overcircle_center_ratio = 0.5;

        # @option widget = "dropdown"; label = "Workspace overview"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 5; choices = [ "occupied" "all" "scroll_all" "scroll_occupied" ]; description = "Which workspaces the workspace overview shows.";
        ojuny.overview.workspace.type = "occupied";

        # @option widget = "switch"; label = "Keep seen workspaces"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 10; description = "Keep workspaces seen while the overview is open, even after they become empty.";
        ojuny.overview.workspace.keepSeenTags = true;

        # @option widget = "spin"; label = "Preview border width"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 20; min = 0; max = 100; unit = "px";
        desktop.ojuny.mango.global.workspace_overview_border_width = 2;

        # @option widget = "spin"; label = "Preview gap"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 30; min = 0; max = 1000; unit = "px";
        desktop.ojuny.mango.global.workspace_overview_gap = 5;

        # @option widget = "spin"; label = "Drag threshold"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 40; min = 0; max = 1000; unit = "px"; description = "Pointer distance before a click becomes a window drag.";
        desktop.ojuny.mango.global.workspace_overview_drag_threshold = 5;

        # @option widget = "dropdown"; label = "Scroll direction"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 50; choices = [ "horizontal" "vertical" ]; description = "Direction of the scrolling workspace strip.";
        desktop.ojuny.mango.global.workspace_overview_scroll_direction = "vertical";

        # @option widget = "slider"; label = "Scroll ratio"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 60; min = 0.1; max = 1.0; step = 0.05; description = "Maximum preview size relative to the monitor in scrolling mode.";
        desktop.ojuny.mango.global.workspace_overview_scroll_ratio = 0.8;

        # @option widget = "slider"; label = "Drag scroll speed"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 70; min = 0.1; max = 10.0; step = 0.1; unit = "strides/s"; description = "Automatic edge-scroll speed while dragging a window.";
        desktop.ojuny.mango.global.workspace_overview_drag_scroll_speed = 1.5;

        # @option widget = "slider"; label = "Focused dim opacity"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 80; min = 0.0; max = 1.0; step = 0.05; description = "Black overlay opacity on the selected workspace preview.";
        desktop.ojuny.mango.global.workspace_overview_focused_dim_opacity = 0.0;

        # @option widget = "slider"; label = "Unfocused dim opacity"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "workspaces"; group = "Workspace overview"; groupOrder = 30; order = 90; min = 0.0; max = 1.0; step = 0.05; description = "Black overlay opacity on unselected workspace previews.";
        desktop.ojuny.mango.global.workspace_overview_unfocused_dim_opacity = 0.2;

        # @option widget = "dropdown"; label = "Switcher scope"; group = "Switcher"; visibleWhen.path = "ojuny.overview.type"; visibleWhen.equals = "switcher"; groupOrder = 35; choices = [ "current" "all" "all_tag" ]; description = "Window set used by the switcher.";
        ojuny.overview.switcher.type = "all_tag";
      };
    };
}
