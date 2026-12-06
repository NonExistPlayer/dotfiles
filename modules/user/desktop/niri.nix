{ pkgs, ... }:

{
  wayland.windowManager.niri.enable = true;

  wayland.windowManager.niri.extraConfig = ''
    include "${../../../config/niri/input.kdl}"
    include "${../../../config/niri/layout.kdl}"
    include "${../../../config/niri/winrules.kdl}"
    include "${../../../config/niri/binds.kdl}"
  '';

  wayland.windowManager.niri.settings = {
    _children = [
      { workspace._args = ["browser"]; }
      { workspace._args = ["main"]; }
      { workspace._args = ["games"]; }
      { workspace._args = ["chat"]; }
    ];

    prefer-no-csd = {};

    screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";
  };

  home.packages = with pkgs; [
    xwayland-satellite
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
  ];

  fonts.fontconfig.enable = true;

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;

    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 32;
  };
}
