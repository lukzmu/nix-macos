{
  config,
  lib,
  pkgs,
  ...
}: let
  wallpaper = "${config.xdg.dataHome}/wallpapers/wallpaper.jpg";
in {
  xdg.dataFile."wallpapers/wallpaper.jpg".source = ./wallpaper.jpg;

  # System Events applies the picture to every display and Space; failure (e.g. a
  # missing Automation permission) must not abort the switch.
  home.activation.setWallpaper = lib.mkIf pkgs.stdenv.isDarwin (
    lib.hm.dag.entryAfter ["linkGeneration"] ''
      run /usr/bin/osascript -e 'tell application "System Events" to tell every desktop to set picture to POSIX file "${wallpaper}"' \
        || echo "warning: could not set wallpaper to ${wallpaper}" >&2
    ''
  );
}
