{
  programs.vicinae = {
    enable = true;
    systemd.enable = true;
  };

  wayland.windowManager.niri.extraConfig = ''
    spawn-at-startup "vicinae" "server"

    binds {
	Mod+Space hotkey-overlay-title="Open Vicinae" repeat=false { spawn "vicinae" "toggle"; }
    }
  '';
}
