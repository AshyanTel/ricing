{ inputs, config, lib, pkgs, self, ... }:

let
configPath = ../config;
dotfilesDir = "${config.home.homeDirectory}/dots";
configDir = builtins.attrNames (builtins.readDir configPath);
in
{
  imports = [
    ./utils/git.nix
    ./utils/fish.nix
    ./utils/starship.nix
    ./utils/tmux.nix
    ./utils/tools.nix
    ./utils/neovim.nix
    ./utils/dev.nix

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

    sessionVariables = {
      EDITOR = "nvim";
    };
  };

  xdg.configFile = lib.genAttrs configDir (name : {
      source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/config/${name}";
      }) // {
  "wallpaper.png".source = config.wallpaper;
  };

  xdg.dataFile."hyprland/hl.meta.lua".source =
  pkgs.runCommand "hl.meta.lua" { nativeBuildInputs = [ pkgs.python3 ]; } ''
  python3 ${inputs.hyprland-src}/meta/generateLuaStubs.py \
            --root ${inputs.hyprland-src} \
            --output $out
            '';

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
    quickshell = {
      enable = true;
    };
  };
}
