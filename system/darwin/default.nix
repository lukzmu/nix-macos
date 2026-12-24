{...}: {
  system.stateVersion = 6;

  homebrew.onActivation.cleanup = "uninstall";
}
