{...}: {
  programs.zsh = {
    enable = true;

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      la = "eza -la"; # include hidden
      lg = "lazygit";
      img = "wezterm imgcat";
      orion = "sh ~/.pi/run.sh"; # TODO: Move into Orion flake
    };

    initContent = ''
      ${builtins.readFile ./completion.zsh}
      eval "$(/opt/homebrew/bin/brew shellenv)"
      export PATH="$HOME/.local/bin:$PATH"
    '';
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    extraOptions = ["--group-directories-first"];
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.pyenv = {
    enable = true;
    enableZshIntegration = true;
  };
}
