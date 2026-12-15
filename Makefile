HOST := lucas-fly

.PHONY: switch update check

# Apply the config (system + home + Homebrew)
switch:
	sudo darwin-rebuild switch --flake .#$(HOST)

# Bump nixpkgs / nix-darwin / home-manager, then apply
update:
	nix flake update
	$(MAKE) switch

# Build without activating
check:
	darwin-rebuild build --flake .#$(HOST)
