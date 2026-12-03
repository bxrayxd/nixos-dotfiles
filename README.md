# nixos-dotfiles

One flake, multiple machines.

```
flake.nix                 # mkHost helper + list of machines
hosts/
  desktop/                # PC: hardware, nvidia, extra drives, virtualisation
    default.nix           #   system config for this machine
    home.nix              #   home-manager config for this machine
    hardware-configuration.nix
  laptop/                 # laptop: battery, bluetooth, lid, backlight
modules/
  nixos/                  # system modules
    default.nix           #   shared by all hosts (core, user, graphical session)
    nvidia.nix            #   optional — import from a host
    laptop.nix            #   optional
    virtualisation.nix    #   optional
  home/                   # home-manager modules, all shared
config/                   # raw dotfiles, symlinked into ~/.config
  hypr/hosts/<host>.lua   # per-machine Hyprland bits (monitors, GPU quirks)
```

## Rebuild

```sh
sudo nixos-rebuild switch --flake ~/nixos-dotfiles        # uses the hostname
sudo nixos-rebuild switch --flake ~/nixos-dotfiles#laptop # explicit
```

The hostname of each machine equals its name in `flake.nix` (`desktop`, `laptop`).

## Setting up the laptop

1. Install NixOS normally, then clone this repo to `~/nixos-dotfiles`.
2. `sudo nixos-generate-config --show-hardware-config > ~/nixos-dotfiles/hosts/laptop/hardware-configuration.nix`
3. Check `system.stateVersion` / `home.stateVersion` in `hosts/laptop/` match the release you installed.
4. `git add -A` (flakes only see tracked files), then
   `sudo nixos-rebuild switch --flake ~/nixos-dotfiles#laptop`
5. Run `hyprctl monitors` and adjust `config/hypr/hosts/laptop.lua` if the panel isn't `eDP-1`.

## Adding another machine

Copy `hosts/laptop` to `hosts/<name>`, add `<name> = mkHost { hostname = "<name>"; };`
to `flake.nix`, and create `config/hypr/hosts/<name>.lua`.
