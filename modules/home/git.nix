{ ... }:
{
  programs.git = {
    enable = true;
    ignores = [ ".direnv/" "*.swp" ".DS_Store" ];
    settings = {
      user = {
        name = "bxrayxd";
        email = "4311181@qu.edu.sa";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
      core.editor = "zed";
    };
  };
}
