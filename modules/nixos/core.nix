# Boot, networking, locale and Nix housekeeping.
{ pkgs, hostname, ... }:
{
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = hostname;

  # Configure network connections interactively with nmcli or nmtui.
  networking.wireless.enable = true;
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Riyadh";
  i18n.defaultLocale = "en_US.UTF-8";

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    kitty
    zsh
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # For USB drives (udiskie in home-manager talks to this)
  services.udisks2.enable = true;

  # ---- Nix ----
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;

  # Keep only the last 7 system generations, weekly.
  systemd.services.nix-gen-gc = {
    description = "NixOS Generation Garbage Collector";
    script = "exec /run/current-system/sw/bin/nix-env --profile /nix/var/nix/profiles/system --delete-generations +7";
    serviceConfig.Type = "oneshot";
  };
  systemd.timers.nix-gen-gc = {
    description = "Trigger NixOS Generation Garbage Collector Weekly";
    timerConfig = {
      OnCalendar = "weekly";
      Persistent = true; # Runs missed jobs if the machine was powered off
    };
    wantedBy = [ "timers.target" ];
  };

  # Then run the normal garbage collector.
  nix.gc = {
    automatic = true;
    dates = "weekly";
  };
}
