# Desktop PC (Intel CPU + NVIDIA 3080 Ti)
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/nvidia.nix
    ../../modules/nixos/virtualisation.nix
  ];

  # Extra drives
  fileSystems."/mnt/arch" = {
    device = "/dev/disk/by-uuid/dec86d84-97ab-49cc-ba5b-020da14c4478";
    fsType = "btrfs";
    options = [ "nofail" ];
  };
  fileSystems."/mnt/backup" = {
    device = "/dev/disk/by-uuid/AC6E13486E130B2A";
    fsType = "ntfs3";
    options = [ "nofail" ];
  };

  # The NixOS release this machine was first installed with.
  # Do NOT change it, even after upgrading. See `man configuration.nix`.
  system.stateVersion = "26.05";
}
