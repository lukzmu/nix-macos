{
  description = "MacOS nix-darwin system configuration by @lukzmu";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixvim.url = "github:nix-community/nixvim";
    nixvim.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    nix-darwin,
    home-manager,
    nixvim,
  }: let
    mylib = import ./lib {inherit inputs;};
  in {
    darwinConfigurations = {
      terra = mylib.mkDarwin {
        hostName = "terra";
        system = "aarch64-darwin";
        username = "lukzmu";
        userHome = "/Users/lukzmu";
        profiles = ["base" "dev" "personal" "gaming" "ai"];
      };
      luna = mylib.mkDarwin {
        hostName = "luna";
        system = "aarch64-darwin";
        username = "lukasz.zmudzinski@stxnext.pl";
        userHome = "/Users/lukasz.zmudzinski@stxnext.pl";
        profiles = ["base" "dev" "work" "ai"];
      };
    };
    darwinPackages = {
      terra = self.darwinConfigurations.terra.pkgs;
      luna = self.darwinConfigurations.luna.pkgs;
    };
  };
}
