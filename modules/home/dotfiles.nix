# Links ~/.config/<app> straight to this repo (out-of-store symlinks),
# so edits in ~/nixos-dotfiles/config apply instantly without a rebuild.
{ config, lib, pkgs, hostname, ... }:
let
  repo = "${config.home.homeDirectory}/nixos-dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink "${repo}/${path}";

  # ~/.config/<name>  ->  ~/nixos-dotfiles/config/<name>
  configs = [ "kitty" "fastfetch" "hypr" ];
in
{
  xdg.configFile = lib.genAttrs configs (name: {
    source = link "config/${name}";
  });

  # Per-machine Hyprland settings (monitors etc.):
  # config/hypr/host.lua -> config/hypr/hosts/<hostname>.lua
  # host.lua is git-ignored; hyprland.lua does require("host").
  home.activation.hyprHostConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -d "${repo}/config/hypr/hosts" ]; then
      run ${pkgs.coreutils}/bin/ln -sfn "hosts/${hostname}.lua" "${repo}/config/hypr/host.lua"
    fi
  '';

  # OCR screenshot script (eng + ara)
  home.file.".local/bin/ocr-eng-ara.sh".source = ../../scripts/ocr-eng-ara.sh;
  home.packages = with pkgs; [
    grim
    slurp
    tesseract
    wl-clipboard
    libnotify
  ];
}
