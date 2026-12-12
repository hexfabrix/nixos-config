{
  description = "hexfabrix's NixOS configuration";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hjem-impure = {
      url = "github:Rexcrazy804/hjem-impure";
      inputs.nixpkgs.follows = "";
      inputs.hjem.follows = "";
    };
  };
  outputs =
    inputs@{
      hjem,
      nixpkgs,
      hjem-impure,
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
