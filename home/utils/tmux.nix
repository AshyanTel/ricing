{ pkgs, ... }:
{
  catppuccin.tmux.enable = false;

  programs.tmux = {
    enable = true;
    plugins = [
      {
        plugin = pkgs.callPackage ../../pkgs/tmux-power.nix { };
        extraConfig = ''
          set -g @tmux_power_theme "#cba6f7"
          set -g @tmux_power_g0 "#181825"
          set -g @tmux_power_g1 "#1e1e2e"
          set -g @tmux_power_g2 "#313244"
          set -g @tmux_power_g3 "#45475a"
          set -g @tmux_power_g4 "#585b70"
        '';
      }
    ];
    extraConfig = ''
      set -g mouse on
      set -g window-size smallest
      set -g focus-events on
      set -ga terminal-overrides ',*:Ss=\E[%p1%d q:Se=\E[2 q'
      set -g default-terminal "tmux-256color"
      set -as terminal-features ",*:RGB"
      set -g allow-passthrough on
      unbind -T copy-mode MouseDragEnd1Pane
      bind -T copy-mode MouseDragEnd1Pane send -X copy-selection-no-clear
    '';
  };
}
