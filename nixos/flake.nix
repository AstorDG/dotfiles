{
  description = "My NixOS flake config";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    luciole.url = "github:noctalia-dev/luciole";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = 
    { self, nixpkgs, zen-browser, luciole, ... }:
    {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {

      specialArgs = {
        inherit zen-browser;
	inherit luciole;
      };
      modules = [
        ./configuration.nix
      ];
    };
  };
}
