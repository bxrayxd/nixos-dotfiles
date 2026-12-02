{ pkgs, ... }:
{
  # Auto-mount USB drives
  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
  };
  home.packages = with pkgs; [ udiskie udisks ];
}
