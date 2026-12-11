{ ... }:

{
  imports = [
    ./utils/git.nix
    ./utils/fish.nix
    ./utils/starship.nix
    ./utils/tmux.nix
    ./utils/tools.nix
    ./utils/neovim.nix
    ./utils/dev.nix

    ./desktop/hyprland.nix
    ./desktop/modules/wallpaper.nix 
    ./desktop/modules/caelestia.nix
    ./desktop/modules/special-ws.nix
    ./desktop/theme.nix
    ./desktop/yazi.nix
    ./desktop/apps.nix
  ];

  wallpaper = ../config/wallpapers/wallhaven-w5weqp.jpg;
  home = {
    username = "ash";
    homeDirectory = "/home/ash";
    stateVersion = "26.05";
  };

  programs = {
  # Enable home manager it self.. trust...
    home-manager.enable = true;
  };
}
