{inputs}: let
  inherit (inputs) nixpkgs nix-darwin home-manager;
  profileModules = import ./profiles.nix {inherit (nixpkgs) lib;};

  mkSpecialArgs = {
    hostName,
    system,
    username,
    userHome,
    profiles,
    flakeRoot,
  }: {
    inherit inputs hostName system username userHome profiles flakeRoot;
  };

  mkHomeModule = args @ {
    username,
    userHome,
    ...
  }: {pkgs, ...}: {
    users.users.${username} = {
      home = userHome;
      shell = pkgs.zsh;
    };
    home-manager.useGlobalPkgs = true;
    home-manager.backupFileExtension = "backup";
    home-manager.extraSpecialArgs = mkSpecialArgs args;
    home-manager.users.${username} = import ../home;
  };
in {
  mkDarwin = {
    hostName,
    system,
    username,
    userHome,
    profiles,
    flakeRoot ? "${userHome}/Developer/projects/lukzmu/nix-macos",
  } @ args: let
    hostArgs = args // {inherit flakeRoot;};
  in
    nix-darwin.lib.darwinSystem {
      specialArgs = mkSpecialArgs hostArgs;
      modules =
        [
          ../system/common/nix.nix
          ../system/darwin
          ../services/searxng/darwin.nix
        ]
        ++ profileModules "darwin" profiles
        ++ [
          ../hosts/${hostName}
          home-manager.darwinModules.home-manager
          (mkHomeModule hostArgs)
        ];
    };

  mkNixos = {
    hostName,
    system,
    username,
    userHome,
    profiles,
    flakeRoot ? "${userHome}/Developer/projects/lukzmu/nix-macos",
  } @ args: let
    hostArgs = args // {inherit flakeRoot;};
  in
    nixpkgs.lib.nixosSystem {
      specialArgs = mkSpecialArgs hostArgs;
      modules =
        [
          ../system/common/nix.nix
          ../system/nixos
        ]
        ++ profileModules "nixos" profiles
        ++ [
          ../hosts/${hostName}
          home-manager.nixosModules.home-manager
          (mkHomeModule hostArgs)
        ];
    };
}
