{
	description = "My NixOS flake config";

	inputs = {
  		nixpkgs.url = "nixpkgs/nixos-unstable";
    	luciole.url = "github:noctalia-dev/luciole";
  		};

    outputs = { self, nixpkgs, luciole, ... }:
    	{
     	nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
     		specialArgs = {
     			inherit luciole;
      			};
        modules = [
       		./configuration.nix
       		];
      	};
    };
}
