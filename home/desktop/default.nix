{ ... }:
{
  imports = [
    ./modules/caelestia-scheme.nix
    ./modules/caelestia.nix
    ./modules/special-ws.nix
    ./modules/wallpaper.nix
    ./modules/opencode.nix
    ./apps.nix
    ./hyprland.nix
    ./theme.nix
    ./yazi.nix
  ];

  wallpaper = ../../config/wallpapers/wallhaven-w5weqp.jpg;
}
