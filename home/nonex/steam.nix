{ pkgs, ... }:

{
  home.packages = with pkgs; [ steam ];

  xdg.autoStart.entires = [ "${pkgs.steam}/share/applications/steam.desktop" ];

  wayland.windowManager.niri.extraConfig = ''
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
