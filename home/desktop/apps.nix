{ pkgs, self, ... }:
{
  home.packages = [
    (pkgs.callPackage "${self}/pkgs/ankama-launcher.nix" { })
    (pkgs.callPackage "${self}/pkgs/rarsm.nix" { })
    pkgs.discord
    pkgs.vlc
    pkgs.streamcontroller
  ];

  xdg.desktopEntries.rars = {
    name = "RARS";
    exec = "rars";
    icon = "utilities-terminal";
    comment = "RISC-V Assembler and Runtime Simulator";
    categories = [ "Development" ];
  };
} 
