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
      # Everything machine- or person-specific lives here.
      me = {
        username = "lucas";
        hostname = "lucas-fly"; # rename if you like; `make switch` uses it
        dotfiles = "/Users/lucas/dev/dotfiles"; # where this repo is cloned
      };
    in
    {
      darwinConfigurations.${me.hostname} = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit self me; };
        modules = [
          ./nix/darwin.nix
          ./nix/homebrew.nix
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            # Existing files (e.g. ~/.zshrc) are renamed to *.backup instead of failing the switch.
            home-manager.backupFileExtension = "backup";
            home-manager.extraSpecialArgs = { inherit me; };
            home-manager.users.${me.username} = import ./nix/home.nix;
          }
        ];
      };
    };
}
