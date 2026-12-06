{ pkgs, ... }:

{
  services.libinput.enable = true;
  services.openssh.enable = true;
  services.gvfs.enable = true;

  programs.nano.enable = false;

  # Needed for niri user-wide installation
  environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

  networking.networkmanager.enable = true;

  environment.systemPackages = with pkgs;
  [
    wget
    git
    unzip
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
