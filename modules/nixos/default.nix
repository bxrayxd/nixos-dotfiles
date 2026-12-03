# System settings shared by every machine.
# Optional, hardware-specific modules (nvidia, laptop, ...) are imported
# from the host's own default.nix instead.
{ ... }:
{
  imports = [
    ./core.nix
    ./user.nix
    ./graphical.nix
  ];
}
