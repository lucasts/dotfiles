# Host = this Mac's LocalHostName (must match a darwinConfigurations entry). Override: make switch HOST=manwe
HOST ?= $(shell scutil --get LocalHostName)
HOSTS := lucas-fly manwe

.PHONY: switch update check check-all bootstrap

# Apply the config (system + home + Homebrew)
switch:
	git add -A
	sudo darwin-rebuild switch --flake .#$(HOST)

# Bump nixpkgs / nix-darwin / home-manager, then apply
update:
	nix flake update
	$(MAKE) switch

# Build without activating
check:
	git add -A
	darwin-rebuild build --flake .#$(HOST)

# Build every host (all are aarch64-darwin, so this works from any of them)
check-all:
	git add -A
	@for h in $(HOSTS); do echo "==> $$h"; nix build --no-link .#darwinConfigurations.$$h.system || exit 1; done

# First switch on a new Mac (before darwin-rebuild exists)
bootstrap:
	git add -A
	@for f in /etc/zshrc /etc/bashrc /etc/zprofile; do \
	  [ -e $$f ] && [ ! -L $$f ] && sudo mv $$f $$f.before-nix-darwin || true; done
	sudo nix --extra-experimental-features 'nix-command flakes' run nix-darwin/master#darwin-rebuild -- switch --flake .#$(HOST)
