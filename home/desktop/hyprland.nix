{ config, lib, pkgs, inputs, ... }:
let
  dotfilesDir = "${config.home.homeDirectory}/dots";
  configPath = ../../config;
  configDir = builtins.attrNames (builtins.readDir configPath);
in
{
  programs.quickshell.enable = true;

  xdg.configFile = lib.genAttrs configDir (name: {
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
}
