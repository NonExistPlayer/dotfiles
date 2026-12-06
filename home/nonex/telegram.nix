{ pkgs, ... }:

{
  home.packages = with pkgs; [ telegram-desktop ];

  xdg.autostart.entries = [
      "${pkgs.telegram-desktop}/share/applications/org.telegram.desktop.desktop"
  ];

  programs.waybar.settings.bar."niri/workspaces".format-icons."chat" = "";

  wayland.windowManager.niri.extraConfig = ''
    workspace "chat"

    window-rule {
      match app-id="org.telegram.desktop"
      
      open-maximized true
      open-on-workspace "chat"
    }
  '';
}
