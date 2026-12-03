{ ... }:
{
  # Hyprland is started by UWSM (see modules/nixos/graphical.nix);
  # HM's own systemd integration conflicts with it.
  wayland.windowManager.hyprland.systemd.enable = false;
}
