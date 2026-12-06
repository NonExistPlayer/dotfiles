{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    happ = {
      url = "github:NonExistPlayer/happ.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spyland.url = "github:spyland-dev/spyland";
  };
  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations.laptop =
       nixpkgs.lib.nixosSystem {
         system = "x86_64-linux";
         specialArgs = { inherit inputs; };
         modules = [
	   inputs.home-manager.nixosModules.home-manager

	   inputs.happ.nixosModules.default

	   ./hosts/laptop
	   ./modules/system
	   ./modules/system/pipewire.nix
	   ./modules/system/polkit.nix
         ];
       };
    nixosConfigurations.pc =
       nixpkgs.lib.nixosSystem {
         system = "x86_64-linux";
         specialArgs = { inherit inputs; };
         modules = [
	   inputs.home-manager.nixosModules.home-manager

	   inputs.happ.nixosModules.default
	   inputs.spyland.nixosModules.default

	   ./hosts/pc
	   ./modules/system
	   ./modules/system/happ.nix
	   ./modules/system/pipewire.nix
	   ./modules/system/polkit.nix
	   ./modules/system/spyland.nix
         ];
       };
  };
}
