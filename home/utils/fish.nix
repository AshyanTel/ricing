{...}:

{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting ""
      fish_add_path $HOME/scripts $HOME/.cargo/bin
      set -gx EDITOR nvim

      fish_vi_key_bindings
      set fish_cursor_default block
      set fish_cursor_insert line
      set fish_cursor_replace_one underscore
      bind -M insert -m default jk backward-char force-repaint
      bind -M insert shift-enter 'commandline -i \n'
    '';
    
    shellAliases = {
      vi        = "nvim";
      vim       = "nvim";
      view      = "nvim -R";
      vimdiff   = "nvim -d";
      icat      = "kitten icat";
      kt        = "kitten theme";
      cat       = ''bat --pager never --style plain --theme "Catppuccin Mocha"'';
      ls        = "eza -l --git --icons auto";
      la        = "eza -;A --git --git-ignore --icons auto";
      lg        = "lazygit";
      nixd      = "nix develop -c fish";
      nixb      = "nix build -o target";
    };

    shellAbbrs = {
      mkpy  = "nix flake init -t ~/dots#python; and git add -A; and direnv allow";
      mkrs  = "nix flake init -t ~/dots#rust; and git add -A; and direnv allow";
      mkc   = "nix flake init -t ~/dots#c; and git add -A; and direnv allow";
    };

    functions = {
      gitcd = {
        description = "Return to git project root";
        body = "cd (git rev-parse --show-toplevel)";
      };
      y = {
        description = "Starts yazi and exit at openned location";
        body = ''
          set tmp (mktemp -t "yazi-cwd.XXXXXX")
          command yazi $argv --cwd-file="$tmp"
          if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
            builtin cd -- "$cwd"
          end
          rm -f -- "$tmp"
        '';
      };
    };
  };
}
