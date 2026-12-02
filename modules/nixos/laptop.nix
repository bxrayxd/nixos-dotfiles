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

  # The XF86MonBrightness keybinds in hypr/keyBindings.lua use brightnessctl
  environment.systemPackages = [ pkgs.brightnessctl ];
}
