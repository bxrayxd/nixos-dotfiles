{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  home.packages = with pkgs; [
    # apps
    nautilus
    brave
    zed-editor
    pavucontrol
    networkmanagerapplet
    discord
    inputs.zen-browser.packages.${system}.default
    inputs.noctalia.packages.${system}.default
    telegram-desktop
    pear-desktop
    obs-studio
    docker
    stremio-linux-shell
    vlc
    imv
    playerctl
    libreoffice-qt-fresh
    gimp
    qemu
    virt-manager
    virt-viewer
    dnsmasq

    # programming
    rustup
    gcc
    python3

    # themes
    adwaita-icon-theme
    adwaita-qt6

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
  ];
}
