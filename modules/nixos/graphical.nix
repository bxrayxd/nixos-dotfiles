# Graphical session shared by ALL machines: Hyprland, login manager, portals,
# keyring, LocalSend. (Not the desktop PC — that is hosts/desktop.)
{ pkgs, username, ... }:
{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.displayManager.defaultSession = "hyprland-uwsm";
  services.displayManager.autoLogin = {
    enable = true;
    user = username;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-hyprland ];
  };

  # LocalSend: installs the app and opens ONLY its port (53317 TCP+UDP) so
  # other devices can send to this machine. The firewall stays on for
  # everything else.
  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  security.pam.services.hyprland.enableGnomeKeyring = true;
  services.gnome.gnome-keyring.enable = true;
}
