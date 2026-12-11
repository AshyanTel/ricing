{ pkgs, ... }:
let
  yazi-plugins = pkgs.fetchFromGitHub {
    owner = "yazi-rs";
    repo = "plugins";
    rev = "6229767f7fef39a2a78f5cee9122cc4dfb43f327";
    hash = "sha256-/BNGoWziHIZ9i+RoTWGq/q3ZowNCyHGBOWiz8v2/vOE=";
  };
  yazi-flavors = pkgs.fetchFromGitHub {
    owner = "yazi-rs";
    repo = "flavors";
    rev = "1183892c904f7f0efdf4473e856ed308b7bea98d";
    hash = "sha256-E1OUF1+mT0V3crVxkewG2Y7hRu8fO+0oRl6NlINmw+o=";
  };
  yaziline = pkgs.fetchFromGitHub {
    owner = "llanosrocas";
    repo = "yaziline.yazi";
    rev = "029b27d55361b4b87d0982237f9730b49b4e7a3a";
    hash = "sha256-oYvbhAi1xHn8XKgnwBYrHBqRReX4kJDkmSTs15RS/2U=";
  };
  glyph = code: builtins.fromJSON ''"\u${code}"'';
in
{
  programs.yazi = {
    enable = true;
    theme = {
      flavor.dark = "catppuccin-mocha";
      indicator.padding = {
        open = glyph "e0b2";
        close = glyph "e0b0";
      };
      status = {
        sep_left = {
          open = "";
          close = glyph "e0b0";
        };
        sep_right = {
          open = glyph "e0b2";
          close = "";
        };
      };
    };
    flavors.catppuccin-mocha = "${yazi-flavors}/catppuccin-mocha.yazi";
    plugins = {
      full-border = "${yazi-plugins}/full-border.yazi";
      inherit yaziline;
    };
    initLua = ''
      require("full-border"):setup {
        type = ui.Border.PLAIN,
      }
    '';
  };
}
