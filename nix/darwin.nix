# System-level macOS configuration (nix-darwin).
{ self, me, pkgs, ... }:

{
  nixpkgs.hostPlatform = "aarch64-darwin";

  nix.settings = {
    experimental-features = "nix-command flakes";
    trusted-users = [ "root" me.username ];
  };
  # Weekly cleanup of old generations so /nix doesn't grow forever.
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 30d";
  };

  networking.hostName = me.hostname;
  networking.computerName = me.hostname;

  system.primaryUser = me.username;
  users.users.${me.username}.home = "/Users/${me.username}";

  # zsh is the login shell; home-manager writes ~/.zshrc.
  programs.zsh.enable = true;
  programs.zsh.enableGlobalCompInit = false; # home-manager runs compinit
  programs.zsh.promptInit = ""; # starship, not the default prompt

  # Touch ID for sudo.
  security.pam.services.sudo_local.touchIdAuth = true;

  system.startup.chime = false;

  system.defaults = {
    dock = {
      autohide = true;
      tilesize = 43;
      mru-spaces = false; # do not reorder Spaces based on usage
      show-recents = false;
      # Hot corners off
      wvous-tl-corner = 1;
      wvous-tr-corner = 1;
      wvous-bl-corner = 1;
      wvous-br-corner = 1;
    };

    finder = {
      AppleShowAllExtensions = true;
      ShowPathbar = true;
      FXPreferredViewStyle = "Nlsv"; # list view
      FXEnableExtensionChangeWarning = false;
    };

    trackpad.Clicking = true; # tap to click

    screencapture.location = "/Users/${me.username}/Pictures/Screenshots"; # created in home.nix

    NSGlobalDomain = {
      # Fast key repeat (Juan uses 10/1, which is extreme; these are fast but sane)
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      "com.apple.keyboard.fnState" = true; # F-keys act as F-keys
      "com.apple.swipescrolldirection" = false; # turn off "natural" scrolling (trackpad and mouse)

      # Kept ON (unlike Juan) so press-and-hold still gives accents (á, ç, õ) for Portuguese.
      ApplePressAndHoldEnabled = true;

      # No "smart" typing: it breaks code, commands and JSON pasted into Slack/terminal.
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;

      AppleShowAllExtensions = true;
    };

    WindowManager.EnableStandardClickToShowDesktop = false;
  };

  system.configurationRevision = self.rev or self.dirtyRev or null;
  system.stateVersion = 6;
}
