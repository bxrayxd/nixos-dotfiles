{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./modules/nvidia.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.wireless.enable = true;
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Riyadh";


  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  programs.hyprland = {
      enable = true;
      withUWSM = true; # recommended for most users
      xwayland.enable = true; # Xwayland can be disabled.
    };

  # login manager
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.displayManager.defaultSession = "hyprland-uwsm";
  services.displayManager.autoLogin = {
    enable = true;
    user = "rayan";
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-hyprland ];
  };
  # for sessions started from the login manager
  security.pam.services = {
    #sddm.enableGnomeKeyring = true;
    hyprland.enableGnomeKeyring = true;
    #login.enableGnomeKeyring = true;
  };
  services.gnome.gnome-keyring.enable = true;

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # enable the virtualization service
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  # Enable sound.
  #services.pulseaudio.enable = true;
  # OR
  #services.pipewire = {
  #  enable = true;
  #  pulse.enable = true;
  #};

   # Define a user account. Don't forget to set a password with ‘passwd’.
 users.users.rayan = {
   isNormalUser = true;
   extraGroups = [
     "wheel"
     "networkmanager"
      "video"
      "audio"
      "libvirtd"
      ]; # Enable ‘sudo’ for the user.

   packages = with pkgs; [
     tree
   ];
 };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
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

	# Define the cleanup script as a systemd service
  systemd.services.nix-gen-gc = {
    description = "NixOS Generation Garbage Collector";
    script = "exec /run/current-system/sw/bin/nix-env --profile /nix/var/nix/profiles/system --delete-generations +7";
    serviceConfig.Type = "oneshot";
  };

  # Correctly trigger the service weekly using a systemd timer
  systemd.timers.nix-gen-gc = {
    description = "Trigger NixOS Generation Garbage Collector Weekly";
    timerConfig = {
      OnCalendar = "weekly";
      Persistent = true; # Runs missed jobs if the PC was powered off
    };
    wantedBy = [ "timers.target" ];
  };

  # Run the normal garbage collector right after
  nix.gc = {
    automatic = true;
    dates = "weekly";
  };

  nix.settings.auto-optimise-store = true;
  nixpkgs.config.allowUnfree = true;

 nix.settings.experimental-features = [ "nix-command" "flakes"];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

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
  #for usbs
  services.udisks2.enable = true;
  #fileSystems."/mnt/windows" = {
  #  device = "/dev/disk/by-uuid/9832D9EE32D9D17C";
  #  fsType = "ntfs3";
  #  options = [ "nofail" ];
  #};
  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  #system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
