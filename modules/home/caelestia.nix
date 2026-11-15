{ inputs, config, ... }:
let 
font = "JetBrainsMono Nerd Font";
in
{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
      ./caelestia-scheme.nix
  ];
  
  home.file.".face".source = config.lib.file.mkOutOfStoreSymlink ../../user.png;

  programs.caelestia = {
    enable = true;

    settings = {
      services.defaultPlayer = "tidal-hifi";
      appearance.font = {
        scale = 0.8;
        clock = font;
        workspaces = font;
        headline.family = font;
        title.family = font;
        body.family = font;
        mono.family = font;
      };
      lock = {
        hideNotifs = true;
      };
      services.clockFormat = "TwentyFourHour";
      bar.workspaces = {
        windowIcons = [
          { regex = "steam(_app_(default|[0-9]+))?"; icon = "sports_esports"; }
          { regex = "tidal"; icon = "music_note"; }
        ];
        specialWorkspaceIcons = [
          { name = "magic"; icon = "wand_stars"; }
          { name = "code"; icon = "code"; }
          { name = "special"; icon = "auto_awesome"; }
          { name = "discord"; icon = "forum"; }
          { name = "music"; icon = "music_cast"; }
          { name = "sysmon"; icon = "monitor_heart"; }
        ];
      };
      background.wallpaperEnabled = false;
    };
    cli = {
      enable = true;
      settings.theme = {
        enableTerm = false;
      };
    };
  };

}
