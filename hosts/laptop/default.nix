# Laptop
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/laptop.nix

    # Uncomment what applies to this machine:
    # ../../modules/nixos/virtualisation.nix
    # ../../modules/nixos/nvidia.nix   # only if it has an NVIDIA GPU (needs PRIME setup too)
  ];

  # Set this to the NixOS release you install the laptop with, then never change it.
  system.stateVersion = "26.11";
}
