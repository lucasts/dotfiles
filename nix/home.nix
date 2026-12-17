# User-level configuration (home-manager): shell, git, prompt, runtimes, editor.
{ config, lib, me, ... }:

let
  # Link straight into this repo (not the Nix store) so edits apply without a rebuild.
  link = path: config.lib.file.mkOutOfStoreSymlink "${me.dotfiles}/${path}";
in
{
  home.username = me.username;
  home.homeDirectory = "/Users/${me.username}";
  home.stateVersion = "25.11"; # compatibility marker; do not bump

  home.sessionVariables = {
    EDITOR = "nvim";
    BAT_THEME = "tokyonight_moon"; # used by bat and by delta (git diffs)
    LANG = "en_US.UTF-8";
    LC_ALL = "en_US.UTF-8";
  };

  home.sessionPath = [ "$HOME/.local/bin" ];

  home.activation.screenshotsDir = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/Pictures/Screenshots"
  '';

  # ---------- zsh ----------
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      path = "${config.home.homeDirectory}/.history"; # yours (keeps your existing history)
      size = 100000;
      save = 100000;
      ignoreDups = true;
      ignoreSpace = true;
      expireDuplicatesFirst = true;
      share = false; # yours: inc_append_history (set below) instead of sharing between open shells
      extended = true;
    };

    shellAliases = {
      ".." = "cd ..";
      "..." = "cd ../..";
      g = "git";
      lg = "lazygit";
      nv = "nvim";
      vim = "nvim";
      vi = "nvim";
      ls = "ls --color=auto -hv";
      grep = "rg --color=auto";
      rg = "rg --color=auto";
      l = "ls -CF";
      la = "ls -A";
      ll = "ls -alF";
      dc = "docker compose";
      dots = "cd ${me.dotfiles}";
    };

    # Homebrew on PATH for login shells (GUI-launched terminals included).
    profileExtra = ''
      eval "$(/opt/homebrew/bin/brew shellenv)"
      [[ -d /Applications/Obsidian.app ]] && export PATH="$PATH:/Applications/Obsidian.app/Contents/MacOS"
    '';

    initContent = ''
      bindkey -e                       # emacs keys
      setopt interactive_comments      # allow "# comments" in pasted commands
      [[ -t 0 ]] && stty -ixon         # free up Ctrl-S / Ctrl-Q

      # yours: write history as you go; Up/Down search history by what's typed
      setopt inc_append_history
      bindkey "\e[A" history-beginning-search-backward
      bindkey "\e[B" history-beginning-search-forward

      # yours: terminal title = last 3 path components
      _set_title() { print -Pn "\e]2;%-3~\a"; }
      autoload -Uz add-zsh-hook && add-zsh-hook precmd _set_title

      # cd keeps a stack: `cd -<TAB>` to jump back
      DIRSTACKSIZE=8
      setopt autopushd pushdminus pushdsilent pushdtohome

      # Completion: case-insensitive, partial-word, menu selection
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
      zstyle ':completion:*' menu select

      # Local, uncommitted extras (tokens, work-only aliases)
      [[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
    '';
  };

  # ---------- prompt ----------
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      # Shows which AWS profile/account the shell is pointed at.
      aws.format = "on [$symbol($profile )(\\($region\\) )]($style)";
      gcloud.disabled = true;
      package.disabled = true;
    };
  };

  # ---------- fuzzy finder ----------
  programs.fzf = {
    enable = true; # Ctrl-R history, Ctrl-T files, Alt-C dirs
    colors = { # TokyoNight Moon
      "bg+" = "#2d3f76"; bg = "#222436"; border = "#589ed7"; fg = "#c8d3f5";
      gutter = "#222436"; header = "#ff966c"; hl = "#65bcff"; "hl+" = "#65bcff";
      info = "#545c7e"; marker = "#ff007c"; pointer = "#ff007c"; prompt = "#65bcff";
      query = "#c8d3f5"; scrollbar = "#589ed7"; separator = "#ff966c"; spinner = "#ff007c";
    };
    defaultCommand = "rg --hidden --files -g '!.git'";
    fileWidget.command = "rg --hidden --files -g '!.git'";
  };

  # cat with syntax highlighting; its TokyoNight theme also colours delta
  programs.bat = {
    enable = true;
    themes.tokyonight_moon.src = ../config/bat/tokyonight_moon.tmTheme;
  };

  # Per-project env vars from .envrc
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    silent = true;
  };

  # ---------- runtimes ----------
  # Global defaults; repos with .nvmrc / .node-version / .python-version / mise.toml override them.
  programs.mise = {
    enable = true;
    globalConfig = {
      tools = {
        node = "22";
        python = "3.12";
      };
      settings = {
        idiomatic_version_file_enable_tools = [ "node" "python" ];
        # pnpm comes from Node's corepack: each repo gets the exact version in its
        # package.json "packageManager" field (what the team uses), no separate download.
        node.corepack = true;
      };
    };
  };

  # ---------- git ----------
  programs.git = {
    enable = true;
    ignores = [ ".DS_Store" "*.swp" ".direnv" ".envrc.local" "**/.claude/settings.local.json" ];
    settings = {
      user.name = "Lucas Stephanou";
      user.email = "lucas@lucas-ts.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      fetch.prune = true;
      push.autoSetupRemote = true;
      rebase.autoStash = true;
      core.pager = "delta";
      interactive.diffFilter = "delta --color-only";
      delta = {
        navigate = true;
        syntax-theme = "tokyonight_moon";
        # TokyoNight added/removed line colours (from Juan's gitconfig)
        minus-style = "syntax #37222c";
        minus-non-emph-style = "syntax #37222c";
        minus-emph-style = "syntax #713137";
        line-numbers-minus-style = "#914c54";
        plus-style = "syntax #20303b";
        plus-non-emph-style = "syntax #20303b";
        plus-emph-style = "syntax #2c5a66";
        line-numbers-plus-style = "#449dab";
        line-numbers-zero-style = "#3b4261";
      };
      merge.conflictstyle = "zdiff3";
      advice.detachedHead = false;
      alias = {
        s = "status";
        a = "add";
        c = "diff --cached";
        d = "diff";
        ci = "commit";
        co = "checkout";
        sw = "switch";
        b = "branch";
        prb = "pull --rebase --prune";
        st = "stash";
        unstage = "reset HEAD .";
        l = "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative";
        today = "!git l --since 12am";
      };
    };
  };

  # gh: use it as git's credential helper (HTTPS clones of private repos just work).
  # Your login token in ~/.config/gh/hosts.yml is left alone.
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
    settings.git_protocol = "https";
  };

  # ---------- app configs living in this repo ----------
  xdg.configFile."nvim".source = link "config/nvim";
  xdg.configFile."ghostty/config".source = link "config/ghostty/config";
  # Personal Mac only, so the work Mac's own Zed settings stay as they are.
  xdg.configFile."zed/settings.json" = lib.mkIf (me.profile == "personal") {
    source = link "config/zed/settings.json";
  };

  programs.home-manager.enable = true;
}
