{ ... }:
{
  programs = {
    atuin = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        auto_sync = false;
        filter_mode = "directory";
        style = "auto";
        enter_accept = true;
        keymap_mode = "vim-normal";
        show_preview = true;
      };
    };

    zoxide = {
      enable = true;
      enableFishIntegration = true;
    };

    fzf = {
      enable = true;
      historyWidget.command = "";
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    nix-index-database.comma.enable = true;
    eza.enable = true;
  };
}
