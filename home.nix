{ config, pkgs, zen-browser,noctalia, ...}:

let
    dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
    # Standard .config/directory
    configs = {
        kitty = "kitty";
        fastfetch = "fastfetch";
        hypr = "hypr";
    };
in
{

	home.username = "rayan";
	home.homeDirectory = "/home/rayan";
	programs.git = {
    enable = true;
    settings = {
      user = {
        name = "bxrayxd";
        email = "4311181@qu.edu.sa";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
      core.editor = "zed";
      programs.git.ignores = [ ".direnv/" "*.swp" ".DS_Store" ];
    };
  };
	home.stateVersion = "26.05";
  imports = [ ./modules/home/claude-code.nix ];
	programs.zsh.enable = true;
	  home.packages = with pkgs; [
			# apps
      nautilus
      brave
      zed-editor
      pavucontrol
      networkmanagerapplet
      discord
      zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      telegram-desktop
      pear-desktop
      obs-studio
      docker
      localsend
      stremio-linux-shell
      vlc
      libreoffice-qt-fresh
      gimp
      qemu
      virt-manager
      virt-viewer
      dnsmasq

      # programing
      rustup
      gcc
      python3

      # themes
      adwaita-icon-theme
      adwaita-qt6
      # for ocr script
      grim
      slurp
      tesseract
      wl-clipboard
      libnotify

      # shell apps
      fastfetch
      zoxide
      zip
      unzip
      flatpak
      ncdu
      bat
      eza
      fd
      yazi
      starship
      ripgrep
      fzf
      udiskie
      udisks
  ];
# Iterate over xdg configs and map them accordingly
    xdg.configFile = builtins.mapAttrs (name: subpath: {
        source = create_symlink "${dotfiles}/${subpath}";
        recursive = true;
    }) configs;
    #for ocr
    home.file.".local/bin/ocr-eng-ara.sh".source =
      ./scripts/ocr-eng-ara.sh;
    #for UWSM bug
    wayland.windowManager.hyprland.systemd.enable = false;
    # fzf
    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };
    home.sessionVariables = {
      ZDOTDIR = "$HOME/.config/zsh";
    };
    #usbs
    services.udiskie = {
      enable = true;
      automount = true;
      notify = true;
    };
}
