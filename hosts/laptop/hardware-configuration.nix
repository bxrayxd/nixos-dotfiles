# PLACEHOLDER — replace this file on the laptop with the real one:
#
#   sudo nixos-generate-config --show-hardware-config > hosts/laptop/hardware-configuration.nix
#
# It is deliberately an error so the laptop can never be built with the
# wrong disks / kernel modules.
throw "hosts/laptop/hardware-configuration.nix is a placeholder. Generate it on the laptop with: sudo nixos-generate-config --show-hardware-config > hosts/laptop/hardware-configuration.nix"
