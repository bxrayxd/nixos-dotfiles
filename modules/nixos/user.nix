{ pkgs, username, ... }:
{
  # Don't forget to set a password with `passwd`.
  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel" # sudo
      "networkmanager"
      "video"
      "audio"
    ];
    packages = with pkgs; [
      tree
    ];
  };
}
