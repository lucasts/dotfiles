# dotfiles

My Mac setup, trimmed from [juanibiapina/dotfiles](https://github.com/juanibiapina/dotfiles).
It uses the same approach (nix-darwin + home-manager + Homebrew declared in Nix) with a much
smaller scope: one machine, no secrets, no Syncthing, no tmux or window manager.

| File | What it does |
| --- | --- |
| `flake.nix` | Entry point. Username, hostname and repo path are in `me`. |
| `nix/darwin.nix` | macOS settings (Dock, Finder, keyboard, Touch ID sudo) |
| `nix/homebrew.nix` | Apps (casks) and CLIs (brews) |
| `nix/home.nix` | zsh, starship, fzf, direnv, mise (Node 22, pnpm, Python), git (identity included), gh |
| `config/nvim` | Neovim (lazy.nvim, LSP for TS/Python/Lua/Bash, telescope, neo-tree, git) |
| `config/ghostty` | Terminal |

`config/` is symlinked into `~/.config`, so you can edit those files without a rebuild.

## First-time setup

The repo must be at `~/dev/dotfiles` (or change `dotfiles` in `flake.nix`).

```bash
# 1. Install Nix
curl --proto '=https' --tlsv1.2 -sSf -L https://nixos.org/nix/install | sh -s -- --daemon --yes
# open a new terminal

# 2. nix-darwin refuses to overwrite these
for f in /etc/zshrc /etc/bashrc /etc/zprofile; do [ -f "$f" ] && sudo mv "$f" "$f.before-nix-darwin"; done

# 3. Claude.app was installed by hand; let Homebrew take it over, or the switch fails on it
brew install --cask --adopt claude

# 4. First switch (darwin-rebuild isn't installed yet, so run it from the flake)
cd ~/dev/dotfiles
git add -A   # flakes only see files tracked by git
sudo nix --extra-experimental-features 'nix-command flakes' \
  run nix-darwin/master#darwin-rebuild -- switch --flake .#lucas-fly

# 5. Open a new terminal. From now on:
make switch
```

After that:

- Open `nvim` once. lazy.nvim installs the plugins, and treesitter compiles its parsers.
- Run `mise install` to install Node 22, pnpm and Python.
- Run `gh auth status`. If you're not logged in, run `gh auth login`.
- Open OrbStack once to finish installing Docker.
- AWS: `aws configure sso` with the details from the team.
- Remove Homebrew copies of tools that Nix now provides (otherwise two versions sit on PATH):
  `brew uninstall starship mise gh git`.

## Day to day

- `make switch`: apply changes
- `make update`: update everything, then apply
- Add an app: add it to `nix/homebrew.nix` and run `make switch`
- Machine-only secrets or aliases: `~/.zshrc.local` (not in git)
