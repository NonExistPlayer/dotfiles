{ ... }:

{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.bar = {
      layer = "top";
      position = "bottom";

      margin-left = 12;
      margin-right = 12;
      margin-bottom = 6;

      modules-left = [ "niri/workspaces" ];
      modules-center = [ "niri/window" ];
      modules-right = [ "battery" "niri/language" "clock" ];

      "niri/workspaces" = {
	format = "{icon}";
	format-icons =
	{
	  "browser" = "";
	  "main" = "";
	};
      };
      "battery" = {
	format = "{icon}  {capacity}%";
	format-icons = {
          default = ["󰂎" "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹"];
          charging = ["󰢟" "󰢜" "󰂆" "󰂇" "󰂈" "󰢝" "󰂉" "󰢞" "󰂊" "󰂋" "󰂅"];
	};
      };
    };
  };

  xdg.configFile."waybar/style.css".source = ../../../config/waybar.css;
}
