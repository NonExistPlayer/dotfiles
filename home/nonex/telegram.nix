{ pkgs, ... }:

{
  home.packages = with pkgs; [ telegram-desktop ];

  xdg.autostart.entries = [
      "${pkgs.telegram-desktop}/share/applications/org.telegram.desktop.desktop"
  ];

  wayland.windowManager.niri.extraConfig = ''
    window-rule {
      match app-id="org.telegram.desktop"
      
      open-maximized true
      open-on-workspace "chat"
    }
  '';
}
