{ ... }:
{
  programs.zsh.enable = true;
  home.sessionVariables.ZDOTDIR = "$HOME/.config/zsh";

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };
}
