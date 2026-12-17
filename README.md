# dotfiles

My Mac setup, trimmed from [juanibiapina/dotfiles](https://github.com/juanibiapina/dotfiles).
It uses the same approach (nix-darwin + home-manager + Homebrew declared in Nix) with a much
smaller scope: two Macs (work and personal), no secrets, no Syncthing, no tmux or window manager.

| File | What it does |
| --- | --- |
| `flake.nix` | Entry point. One `mkHost` per Mac: hostname, username, profile. |
| `nix/darwin.nix` | macOS settings (Dock, Finder, keyboard, Touch ID sudo), shared |
| `nix/homebrew.nix` | Apps (casks) and CLIs (brews) on every Mac |
| `nix/profiles/work.nix` | Work-only apps (OrbStack, awscli, Slack, Notion, Figma) |
| `nix/profiles/personal.nix` | Personal-only apps |
| `nix/home.nix` | zsh, starship, fzf, direnv, mise (Node 22, pnpm, Python), git (identity included), gh |
| `config/nvim` | Neovim (lazy.nvim, LSP for TS/Python/Lua/Bash, telescope, neo-tree, git) |
| `config/ghostty` | Terminal |
| `config/zed` | Zed settings (personal Mac only) |

`config/` is symlinked into `~/.config`, so you can edit those files without a rebuild.

## Machines

| Host (`scutil --get LocalHostName`) | User | Profile |
| --- | --- | --- |
| `lucas-fly` | `lucas` | work |
| `manwe` | `lts` | personal |

The Makefile picks the host from `scutil --get LocalHostName`; override with `make switch HOST=...`.

## First-time setup (new Mac)

The repo must be at `~/dev/dotfiles`.

```bash
# 0. Set the hostname so the Makefile finds the right config (e.g. manwe)
sudo scutil --set LocalHostName manwe

# 1. Install Nix, then open a new terminal
curl --proto '=https' --tlsv1.2 -sSf -L https://nixos.org/nix/install | sh -s -- --daemon --yes

# 2. Install Homebrew (nix-darwin manages its packages, not Homebrew itself)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 3. Apps installed by hand that are also in the cask lists break `brew bundle`. Adopt them:
brew install --cask --adopt claude   # same for ghostty, google-chrome, obsidian... if already there

# 4. First switch: moves /etc/{zshrc,bashrc,zprofile} aside and runs darwin-rebuild from the flake
cd ~/dev/dotfiles
make bootstrap

# 5. Open a new terminal. From now on:
make switch
```

After that:

- Open `nvim` once. lazy.nvim installs the plugins, and treesitter compiles its parsers.
- Run `mise install` to install Node 22, pnpm and Python.
- Run `gh auth status`. If you're not logged in, run `gh auth login`.
- Work Mac: open OrbStack once to finish installing Docker; `aws configure sso` with the details from the team.
- Remove Homebrew copies of tools that Nix now provides (otherwise two versions sit on PATH):
  `brew uninstall starship mise gh git bat`. Keep `node`: the language servers from Homebrew depend on it.

## Apps installed by hand

Not managed by this repo, so install them yourself on a new Mac (personal):

| App | Why it's not in the cask list |
| --- | --- |
| [darktable](https://www.darktable.org/install/) | Homebrew disabled the cask (it fails the macOS Gatekeeper check) |
| [Tailscale](https://tailscale.com/download/mac) | The cask is a `.pkg`, so an existing install can't be adopted |
| [Synology Drive Client](https://www.synology.com/support/download) | Same as Tailscale |
| [digiKam](https://www.digikam.org/download/) | Homebrew disabled the cask |
| Itaú | No cask; download it from the bank's site |
| [Google Cloud CLI](https://cloud.google.com/sdk/docs/install) | Lives in `/opt/homebrew/share/google-cloud-sdk`; added to PATH in `~/.zshrc.local` |

From the App Store: Blackmagic Disk Speed Test, Developer, Magnet, NetworkToolbox, Nitro, Photomator, WhatsApp, Xcode.

## Day to day

- `make switch`: apply changes
- `make update`: update everything, then apply
- `make check-all`: build every host without applying (run before pushing)
- Add an app: `nix/homebrew.nix` (all Macs) or `nix/profiles/<profile>.nix`, then `make switch`
- Machine-only secrets or aliases: `~/.zshrc.local` (not in git)
