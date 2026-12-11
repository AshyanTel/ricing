{ ... }:

{
  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          email = "auxencemirliaz@ashyantel.dev";
          name = "ash";
        };
        core.editor = "nvim";
        core.pager = "delta";
        init.defaultBranch = "main";
        alias = {
          adog = "log --all --decorate --oneline --graph";
        };
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        side-by-side = true;
        line-numbers = true;
      };
    };

    lazygit.enable = true;
  };
}

