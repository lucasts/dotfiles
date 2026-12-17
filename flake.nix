{
  description = "Lucas's Mac setup (trimmed from juanibiapina/dotfiles)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-darwin, home-manager, ... }:
    let
      # One call per machine. `profile` picks nix/profiles/<profile>.nix (work or personal).
      mkHost = { hostname, username, profile }:
        let
          me = {
            inherit hostname username profile;
            dotfiles = "/Users/${username}/dev/dotfiles"; # where this repo is cloned
          };
        in
        nix-darwin.lib.darwinSystem {
          specialArgs = { inherit self me; };
          modules = [
            ./nix/darwin.nix
            ./nix/homebrew.nix
            ./nix/profiles/${profile}.nix
            home-manager.darwinModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              # Existing files (e.g. ~/.zshrc) are renamed to *.backup instead of failing the switch.
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs = { inherit me; };
              home-manager.users.${username} = import ./nix/home.nix;
            }
          ];
        };
    in
    {
      # Keys must match `scutil --get LocalHostName` (the Makefile uses it).
      darwinConfigurations = {
        lucas-fly = mkHost { hostname = "lucas-fly"; username = "lucas"; profile = "work"; };
        manwe = mkHost { hostname = "manwe"; username = "lts"; profile = "personal"; };
      };
    };
}
