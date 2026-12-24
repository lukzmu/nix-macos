{...}: {
  programs.zsh = {
    enable = true;

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      la = "eza -la"; # include hidden
      lg = "lazygit";
    };

    initContent = ''
      ${builtins.readFile ./completion.zsh}
      eval "$(/opt/homebrew/bin/brew shellenv)"

      typeset -U path
      path=(
        $HOME/.local/bin
        $HOME/.nix-profile/bin
        /etc/profiles/per-user/$USER/bin
        /run/current-system/sw/bin
        /nix/var/nix/profiles/default/bin
        $path
      )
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
