{ pkgs, inputs, lib, osConfig, ... }:

let
  zen = inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  imports =
    [
       ../../modules/user
    ];

  home.username = "nonex";
  home.homeDirectory = "/home/nonex";

  nixpkgs.config.allowUnfree = true;

  services.syncthing.enable = true;

  # My packages that I need but not belong to my dotfiles/ricing
  home.packages = with pkgs; [
    zen
    vlc
    kdePackages.kdenlive
    srb2
  ];

  xdg.autostart = {
    enable = true;
    entries = 
    lib.mkMerge [
      [
	"${zen}/share/applications/zen.desktop"
      ]

      (lib.mkIf osConfig.services.happ.enable [
	  "${osConfig.services.happ.package}/share/applications/Happ.desktop"
      ])
    ];
  };

  wayland.windowManager.niri.extraConfig = ''
    input {
      keyboard {
	xkb {
	    layout "us,ru"
	    options "grp:caps_toggle,compose:ralt"
	}
      }
    }

    window-rule {
      match app-id=r#"(zen|firefox)$"#

      open-maximized true
      open-on-workspace "browser"
    }
  '';

  nixpkgs.overlays = [
    (final: prev: {
      steam = prev.steam.override {
        extraArgs = "-cef-disable-gpu-compositing";
      };
    })   
  ];
  

  programs.obsidian.enable = true;

  programs.git = {
    enable = true;

    settings = {
      user.name = "NonExistPlayer";
      user.email = "nonexistplayer@gmail.com";

      alias = {
        s = "status";
        l = "log --oneline";
      };
    };
  };

  home.stateVersion = "26.05";
}
