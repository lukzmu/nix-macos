{...}: {
  homebrew = {
    enable = true;
    casks = [
      "claude"
      "obsidian" # TODO: remove after migrating notes to other apps
      "signal"
    ];
    masApps = {
      "Amphetamine" = 937984704;
      "Brother iPrint&Scan" = 1193539993;
      "Numbers" = 361304891;
      "Pages" = 361309726;
      "uBlock Origin Lite" = 6745342698;
    };
  };
}
