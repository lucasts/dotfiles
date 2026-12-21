# Personal Mac only. Lists here are merged with nix/homebrew.nix.
{ ... }:

{
  homebrew.taps = [
    "getsentry/tools"
    "yordilorenzo/tap"
  ];

  homebrew.brews = [
    # Network, backup & storage
    "aria2"
    "b2-tools"
    "cloudflared"
    "rclone"
    "rsync"
    "yordilorenzo/tap/hbkit"

    # Disks
    "f3" # checks for fake flash drives / SD cards
    "ncdu"
    "smartmontools"

    # Dev
    "getsentry/tools/sentry"
    "libyaml" # needed to compile Ruby (mise)
    "tmux"

    # Images & misc
    "exiftool"
    "tealdeer" # tldr
    "vips"
  ];

  homebrew.casks = [
    # Dev
    "docker-desktop"
    "zed"
    "winbox" # MikroTik

    # Everyday apps
    "appcleaner"
    "calibre"
    "cyberduck"
    "greycard" # raw photo library & developer
    "maccy"
    "openmtp" # Android file transfer
    "raycast"
    "spotify"
    "the-unarchiver"
    "vlc"
    # darktable: installed by hand. Its cask is disabled in Homebrew (fails the Gatekeeper check).
    # Tailscale and Synology Drive: installed by hand. Their casks are .pkg installers, so they
    # can't be adopted (brew would reinstall them with sudo). Both update themselves.
  ];
}
