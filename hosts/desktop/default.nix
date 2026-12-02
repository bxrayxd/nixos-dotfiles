# Desktop PC (Intel CPU + NVIDIA 3080 Ti)
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/nvidia.nix
    ../../modules/nixos/virtualisation.nix
  ];

  # ---- Suspend fixes for this board ----
  # Realtek RTL8821CE Wi-Fi (rtw88 driver) has a known hard-freeze bug caused
  # by PCIe ASPM / deep power-save, which can hang the whole machine on
  # suspend/resume. Turning both off costs a little power, irrelevant on a desktop.
  # https://lkml.iu.edu/2603.1/02883.html
  boot.extraModprobeConfig = ''
    options rtw88_pci disable_aspm=y
    options rtw88_core disable_lps_deep=y
  '';

  # If deep sleep (S3) still never wakes up after this rebuild, uncomment to
  # use s2idle instead: lighter sleep, more power draw, but far more reliable
  # on modern boards. Test first without rebuilding:
  #   echo s2idle | sudo tee /sys/power/mem_sleep && systemctl suspend
  # boot.kernelParams = [ "mem_sleep_default=s2idle" ];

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
