# Things only a laptop needs: battery, power profiles, bluetooth, backlight.
{ pkgs, ... }:
{
  # Battery info (noctalia's battery widget reads this)
  services.upower.enable = true;

  # Power profiles (balanced / power-saver / performance), switchable from noctalia
  services.power-profiles-daemon.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Touchpad
  services.libinput.enable = true;

  # Suspend when the lid closes, unless plugged into an external monitor
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
  };

  # MacBook BCM4331 Wi-Fi: the b43 driver loads but needs Broadcom's firmware
  networking.enableB43Firmware = true;

  # MacBook BCM57765 SD card reader times out ("Timeout waiting for hardware
  # cmd interrupt") unless 1.8V signalling is disabled (SDHCI_QUIRK2_NO_1_8_V)
  boot.extraModprobeConfig = ''
    options sdhci debug_quirks2=4
  '';

  # The XF86MonBrightness keybinds in hypr/keyBindings.lua use brightnessctl
  environment.systemPackages = [ pkgs.brightnessctl ];
}
