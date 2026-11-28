# modules/nvidia.nix
{ config, pkgs, ... }:
{
  # hardware.nvidia.* is only applied when this is set
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics.enable = true;

  hardware.nvidia = {
    modesetting.enable = true;

    # Installs nvidia-suspend/resume/hibernate services and sets
    # NVreg_PreserveVideoMemoryAllocations=1 (VRAM saved to /var/tmp)
    powerManagement.enable = true;

    # Only for PRIME-offload laptops, leave off on a desktop 3080 Ti
    powerManagement.finegrained = false;

    open = true;   # Ampere is supported; flip to false to compare
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  # With systemd >= 256, the user session freeze races the NVIDIA suspend
  # hooks. NVIDIA's docs say to disable it for the sleep units.
  systemd.services = {
    systemd-suspend.environment.SYSTEMD_SLEEP_FREEZE_USER_SESSIONS = "false";
    systemd-hibernate.environment.SYSTEMD_SLEEP_FREEZE_USER_SESSIONS = "false";
    systemd-hybrid-sleep.environment.SYSTEMD_SLEEP_FREEZE_USER_SESSIONS = "false";
    systemd-suspend-then-hibernate.environment.SYSTEMD_SLEEP_FREEZE_USER_SESSIONS = "false";
  };
}
