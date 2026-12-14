{...}: {
  homebrew = {
    enable = true;
    brews = [
      "diskonaut"
      "fastfetch"
      "htop"
      "m-cli"
      "mas"
      "mole"
      "onefetch"
      "starship"
      "zsh"
    ];
    casks = [
      "obsidian"
      "omniwm"
    ];
  };

  system.defaults.dock.autohide = true;
}
