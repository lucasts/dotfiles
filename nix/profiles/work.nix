# Work Mac only. Lists here are merged with nix/homebrew.nix.
# Company secrets, AWS profiles and work e-mail stay out of the repo (~/.zshrc.local, ~/.aws).
{ ... }:

{
  homebrew.brews = [
    "awscli"
  ];

  homebrew.casks = [
    "orbstack" # Docker engine + docker-compose, lighter than Docker Desktop
    "slack"
    "notion"
    "figma"
  ];
}
