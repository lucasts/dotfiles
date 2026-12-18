# Apps and CLIs installed with Homebrew on every Mac. Machine-specific ones live in nix/profiles/.
# Shell tools with home-manager modules (starship, fzf, direnv, mise, git) come from home.nix instead.
{ ... }:

{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      # "none" leaves anything you installed by hand alone.
      # Once this list covers everything you want, switch to "zap" (Juan's way) so
      # removing a line here also uninstalls it.
      cleanup = "none";
    };

    brews = [
      # Git & GitHub
      # gh comes from programs.gh in home.nix
      "git-delta" # nicer diffs (used as git pager)
      "lazygit" # git TUI

      # Editor (config in config/nvim) + language servers it uses
      "neovim"
      "tree-sitter-cli" # nvim-treesitter compiles parsers with it
      "typescript-language-server"
      "pyright"
      "lua-language-server"
      "bash-language-server"

      # Everyday CLI
      # bat comes from programs.bat in home.nix (TokyoNight theme)
      "fd"
      "jq"
      "ripgrep"
      "tree"
      "wget"
      "glow" # render markdown in the terminal (PRDs, READMEs)

      "uv" # Python packages/projects
      "todoist-cli" # official Todoist CLI (`td`, npm @todoist/cli), used by the PM OS in ~/dev/fly/pm-os

      # Already on this Mac; kept so they stay managed
      "ffmpeg"
      "imagemagick"
      "nmap"
    ];

    casks = [
      # Dev
      "ghostty"
      "claude" # was installed by hand: run `brew install --cask --adopt claude` once (see README)
      # Claude Code: not here. It's installed with its own installer (~/.local/bin/claude) and updates itself.
      # Herdr: installed by hand in ~/Applications and keeps its own CLIs (hc, herdr-*) in ~/.local/bin.
      "font-jetbrains-mono-nerd-font" # icons for starship / neovim

      # Everyday apps
      "firefox"
      "google-chrome"
      "obsidian"
      "todoist-app"
    ];
  };
}
