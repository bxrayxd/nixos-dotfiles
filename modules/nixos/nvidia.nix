# NVIDIA proprietary driver with the open kernel modules (Turing or newer).
{ config, ... }:
{
  # hardware.nvidia.* is only applied when this is set
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics.enable = true;

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    # ---- Suspend / resume ----
    # Save VRAM across sleep (NVreg_PreserveVideoMemoryAllocations=1), otherwise
    # Hyprland and other GPU apps come back with garbage or crash after resume.
    powerManagement.enable = true;

    # Driver >= 595 + open modules: the kernel itself tells the driver when to
    # save/restore, instead of the old nvidia-suspend/resume systemd services
    # and nvidia-sleep.sh. This is NixOS's default for 595+, set explicitly so
    # it doesn't silently flip back if the package changes.
    #
    # NOTE: the old SYSTEMD_SLEEP_FREEZE_USER_SESSIONS=false workaround was
    # only needed for those systemd services. With notifiers it's obsolete
    # (systemd warns it's "not recommended"), so it was removed.
    powerManagement.kernelSuspendNotifier = true;

    # Only for PRIME-offload laptops
    powerManagement.finegrained = false;
  };

  # Where the driver dumps VRAM during sleep (up to 12 GB on a 3080 Ti).
  # The default is /tmp; pin it to /var/tmp, which is always on disk, so it
  # can never land on a too-small tmpfs if /tmp becomes one.
  boot.extraModprobeConfig = ''
    options nvidia NVreg_TemporaryFilePath=/var/tmp
  '';
}
