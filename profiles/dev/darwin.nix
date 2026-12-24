{...}: {
  homebrew = {
    enable = true;
    brews = [
      "git"
      "lazygit"
      "mise"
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
