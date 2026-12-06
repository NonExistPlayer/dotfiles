{
  imports =
    [
      ./desktop
      ./neovim.nix
      ./ranger.nix
      ./zellij.nix
    ];

  programs.bash.enable = true;
  nix.settings.experimental-features = "nix-command flakes";
}
