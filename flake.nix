{
  description = "hexfabrix's NixOS configuration";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{
      hjem,
      nixpkgs,
      ...
    }:
    {
      nixosConfigurations = {
        lazytop = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            hjem.nixosModules.default

            ./modules
            ./system/lazytop
            ./users/hexfabrix
          ];
        };
      };
    };
}
