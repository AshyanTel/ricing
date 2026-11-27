if status is-interactive
    zoxide init fish | source
    atuin init fish | source 

    #Adapt starship config to terminal used.
    switch $TERM
        case "linux"
            set -x STARSHIP_CONFIG $HOME/.config/starship/starship_tui.toml
            #case "xterm-256color"
            #set -x STARSHIP_CONFIG $HOME/.config/starship/starship_code.toml
        case "*"
            set -x STARSHIP_CONFIG $HOME/.config/starship/starship.toml
    end
    source (/run/current-system/sw/bin/starship init fish --print-full-init | psub)

    set fish_greeting ""
    set -x PATH $PATH $HOME/scripts $HOME/.cargo/bin
    set -gx EDITOR nvim  
    
    fish_vi_key_bindings 
    set fish_cursor_default block
    set fish_cursor_insert line
    set fish_cursor_replace_one underscore
    bind -M insert -m default jk backward-char force-repaint
    bind -M insert shift-enter 'commandline -i \n'

    function reboot-win
        sudo efibootmgr --bootnext 0000
        reboot
    end

    alias vi nvim
    alias vim nvim
    alias view "nvim -R"
    alias vimdiff "nvim -d"
    alias icat "kitten icat"
    alias ktheme "kitten theme"

    abbr -a mkpy 'nix flake init -t ~/dots#python; and git add -A; and direnv allow'
    abbr -a mkrs 'nix flake init -t ~/dots#rust; and git add -A; and direnv allow'
    abbr -a mkc  'nix flake init -t ~/dots#c; and git add -A; and direnv allow'

    #--- DAILY ALIAS ---#
    function cat -d "Alias to bat --pager never --style plain $args"
        bat --pager never --style plain --theme "Catppuccin Mocha" $argv
    end

    function ls -d "Alias to exa -l --git --icons $args"
        exa -l --git --icons auto $argv
    end

    function la -d "Alias to exa -lA --git --icons $args"
        exa -lA --git --git-ignore --icons auto $argv
    end

    #--- GIT ALIAS ---#
    function gitcd -d "Return to git project root"
        cd (git rev-parse --show-toplevel)
    end

    function lg -d "open lazygit"
        lazygit
    end

    #--- PC ---#
    function wake-pc -d "Wake my pc through ssh"
        ssh homelab 'bash -ic wake-pc'
    end

    function shut-pc -d "Shutdown my pc through ssh"
        ssh homelab 'bash -ic shut-pc'
    end

    #--- NIX ALIAS ---#
    function nixd -d "Alias to nix develop -c fish"
        nix develop -c fish $args
    end

    function nixb -d "Alias to nix build -o target"
        nix build -o target $args
    end

    function nix-rebuild-switch -d "Rebuild"
        git -C ~/dots add .
        git -C ~/dots commit -m "WIP : $(date)"
        sudo nixos-rebuild switch --flake "$HOME/dots#$HOSTNAME"
        source ~/dots/dotfiles/fish/config.fish
    end

    function nix-garbage -d "Delete old generations and rebuild upgrading."
        sudo nix-collect-garbage --delete-old
        nix-rebuild-switch
    end

    function nix-renum-gen -d "Renumber nix generations starting at 1."
        set -l current (readlink /nix/var/nix/profiles/system)
        sudo mv --no-target-directory /nix/var/nix/profiles/$current /nix/var/nix/profiles/system-1-link
        sudo ln -sfn system-1-link /nix/var/nix/profiles/system
    end

    function nix-clean-gen -d "Clean generations"
        nix-garbage
        nix-renum-gen
    end
    
    function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        command yazi $argv --cwd-file="$tmp"
        if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
            builtin cd -- "$cwd"
        end
        rm -f -- "$tmp"
    end

end
