{ pkgs, self, ... }:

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
  ];

  wallpaper = ../config/wallpapers/wallhaven-w5weqp.jpg;
  home = {
    username = "ash";
    homeDirectory = "/home/ash";
    stateVersion = "26.05";
    packages =  with pkgs;
    [
      (callPackage "${self}/pkgs/ankama-launcher.nix" { })
      (callPackage "${self}/pkgs/rarsm.nix" { })
    ];
  };

  xdg.desktopEntries.rars = {
    name = "RARS";
    exec = "rars";
    icon = "utilities-terminal";
    comment = "RISC-V Assembler and Runtime Simulator";
    categories = [ "Development" ];
  };

  programs = {
  # Enable home manager it self.. trust...
    home-manager.enable = true;
  };
}
