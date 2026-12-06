{ ... }:

{
  imports =
    [
      ./gvfs.nix
      ./packages.nix
      ./pipewire.nix
      ./polkit.nix
      ./spyland.nix
    ];

  services.libinput.enable = true;
  services.openssh.enable = true;

  # Needed for niri user-wide installation
  environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

  networking.networkmanager.enable = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
