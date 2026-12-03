# Home-manager config shared by every machine.
# Per-machine additions go in hosts/<hostname>/home.nix.
{ username, ... }:
{
  imports = [
    ./packages.nix
    ./git.nix
    ./shell.nix
    ./dotfiles.nix
    ./hyprland.nix
    ./services.nix
    ./keyring.nix
    ./claude-code.nix
    ./default-apps.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
}
