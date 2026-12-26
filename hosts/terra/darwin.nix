{
  lib,
  pkgs,
  profiles,
  ...
}: let
  has = p: lib.elem p profiles;
in {
  security.pam.services.sudo_local.touchIdAuth = true;

  system.defaults = {
    controlcenter = {
      BatteryShowPercentage = true;
    };
    CustomUserPreferences = {
      "com.apple.AdLib" = {
        allowApplePersonalizedAdvertising = false;
      };
    };
    dock = {
      autohide = false;
      dashboard-in-overlay = true;
      launchanim = false;
      minimize-to-application = true;
      mouse-over-hilite-stack = true;
      mru-spaces = false;
      orientation = "bottom";
      scroll-to-open = true;
      show-process-indicators = true;
      show-recents = false;
      tilesize = 32;
      persistent-apps = [
        "/System/Applications/Home.app"
        "/Applications/Claude.app"
        "/System/Cryptexes/App/System/Applications/Safari.app"
        "/System/Applications/Calendar.app"
        "/System/Applications/Mail.app"
        "/System/Applications/Notes.app"
        "/System/Applications/Messages.app"
        "/Applications/Signal.app"
        "/System/Applications/FaceTime.app"
        "/Applications/Xcode.app"
        "/Applications/Ghostty.app"
        "/Applications/Discord.app"
        "/Applications/Battle.net.app"
        "/Applications/CurseForge.app"
        "/Applications/GOG Galaxy.app"
        "/Applications/Steam.app"
        "/System/Applications/Photos.app"
        "/System/Applications/Music.app"
        "/System/Applications/Podcasts.app"
      ];
      wvous-br-corner = 1; # Disable new note in corner
    };
    finder = {
      _FXShowPosixPathInTitle = false;
      _FXSortFoldersFirst = true;
      _FXSortFoldersFirstOnDesktop = true;
      AppleShowAllExtensions = true;
      AppleShowAllFiles = true;
      FXEnableExtensionChangeWarning = false;
      FXPreferredViewStyle = "clmv";
      FXRemoveOldTrashItems = true;
      NewWindowTarget = "Home";
      ShowExternalHardDrivesOnDesktop = false;
      ShowHardDrivesOnDesktop = false;
      ShowMountedServersOnDesktop = false;
      ShowPathbar = true;
      ShowRemovableMediaOnDesktop = false;
      ShowStatusBar = true;
    };
    iCal = {
      "first day of week" = "Monday";
      CalendarSidebarShown = true;
    };
    loginwindow = {
      autoLoginUser = null;
      DisableConsoleAccess = true;
      GuestEnabled = false;
      LoginwindowText = "Hello there!";
      PowerOffDisabledWhileLoggedIn = false;
      RestartDisabled = false;
      RestartDisabledWhileLoggedIn = false;
      ShutDownDisabled = false;
      ShutDownDisabledWhileLoggedIn = false;
      SleepDisabled = true;
    };
    menuExtraClock = {
      Show24Hour = true;
      ShowDate = 1; # Always
    };
    NSGlobalDomain = {
      "com.apple.keyboard.fnState" = false;
      "com.apple.sound.beep.feedback" = 0;
      "com.apple.swipescrolldirection" = true;
      AppleIconAppearanceTheme = "ClearLight";
      AppleInterfaceStyle = null;
      AppleMeasurementUnits = "Centimeters";
      AppleMetricUnits = 1;
      ApplePressAndHoldEnabled = false;
      AppleShowAllExtensions = false;
      AppleShowAllFiles = true;
      AppleTemperatureUnit = "Celsius";
      InitialKeyRepeat = 15;
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticInlinePredictionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSDocumentSaveNewDocumentsToCloud = false;
      NSNavPanelExpandedStateForSaveMode = true;
      NSNavPanelExpandedStateForSaveMode2 = true;
      NSWindowResizeTime = 0.001;
      KeyRepeat = 2;
      PMPrintingExpandedStateForPrint = true;
      PMPrintingExpandedStateForPrint2 = true;
    };
    screencapture = {
      disable-shadow = true;
      location = "~/Pictures/Screenshots";
      type = "png";
    };
    screensaver = {
      askForPassword = true;
      askForPasswordDelay = 0;
    };
  };
}
