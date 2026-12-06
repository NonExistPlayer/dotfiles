{ pkgs, ... }:

{
  home.packages = with pkgs; [ steam ];

  xdg.autostart.entries = [ "${pkgs.steam}/share/applications/steam.desktop" ];

  programs.waybar.settings.bar."niri/workspaces".format-icons."games" = "";

  wayland.windowManager.niri.extraConfig = ''
    workspace "games"

    window-rule {
      match app-id="steam"

      open-maximized true
      open-on-workspace "games"
    }

    window-rule {
      match app-id="steam"
      exclude title="Steam"

      open-floating true
    }
  '';
}
