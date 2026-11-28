{
  config,
  pkgs,
  lib,
  username,
  userHome,
  hostName,
  profiles,
  ...
}: let
  profileModules = import ../lib/profiles.nix {inherit lib;};
in {
  imports =
    [
      ./programs
      ./themes
    ]
    ++ profileModules "home" profiles;

  home.username = username;
  home.homeDirectory = userHome;
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
