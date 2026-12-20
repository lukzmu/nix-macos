{...}: {
  homebrew = {
    enable = true;
    brews = [
      "git"
      "lazygit"
      "mise"
      "node"
      "ripgrep"
    ];
    casks = [
      "ghostty"
    ];
    masApps = {
      "Xcode" = 497799835;
    };
  };
}
