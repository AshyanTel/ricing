{ lib, ... }:

let
  u     = code: builtins.fromJSON ''"\u${code}"'';
  r0    = u "e0b0";
  r1    = u "e0b1";
  l0    = u "e0b2";
  l1    = u "e0b3";
  dd    = u "e0d7";
  blk   = u "2588";

  lang = color: {
    format = "[ ${r1}](fg:overlay0 bg:surface0)[ $symbol($version)]($style)";
    version_format = "\${raw}";
    style = "fg:${color} bg:surface0 bold";
  };
in {
  catppuccin.starship.enable = false;

  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      follow_symlinks = true;

      format = lib.concatStrings [
        "$shell"
        "($username$hostname)"
        "[ ](bg:accent)"
        "[${r0}](fg:mauve bg:mantle)"
        "[${dd}](fg:blue bg:mantle)"
        "$directory"
        "[${r0}](fg:blue)"
        "([${dd}](fg:surface0)$vcs$docker_context$package$c$cmake$java$scala$kotlin$maven$gradle$lua$nodejs$ocaml$python$ruby$rust$nix_shell$direnv$sudo[${r0} ](fg:surface0))"
        "$fill"
        "([${l0}](fg:surface0)$cmd_duration$jobs$battery$container[${blk}](fg:surface0))"
        "$line_break"
        "$character"
      ];
      
      palette = "mocha";
      palettes.mocha = {
        accent = "#cba6f7";
        base = "#1e1e2e";
        surface0 = "#313244";
        surface1 = "#45475a";
        overlay0 = "#6c7086";
        mantle = "#181825";
        text = "#cdd6f4";
        mauve = "#cba6f7";
        blue = "#89b4fa";
        sapphire = "#74c7ec";
        teal = "#94e2d5";
        green = "#a6e3a1";
        yellow = "#f9e2af";
        peach = "#fab387";
        maroon = "#eba0ac";
        red = "#f38ba8";
        lavender = "#b4befe";
        lang_c = "4";
        lang_cmake = "4";
        lang_gradle = "6";
        lang_java = "9";
        lang_kotlin = "5";
        lang_lua = "12";
        lang_maven = "1";
        lang_nodejs = "2";
        lang_ocaml = "11";
        lang_ruby = "1";
        lang_rust = "#fab387";
        lang_scala = "1";
        lang_python = "2";
      };

      shell = {
        format = "[ $indicator]($style)";
        style = "fg:base bg:accent bold";
        bash_indicator = "bash";
        zsh_indicator = "zsh";
        fish_indicator = "fish";
        disabled = false;
      };

      username = {
        format = "[ ${r1} ](fg:surface1 bg:accent)[$user]($style)";
        style_user = "fg:base bg:accent bold";
        style_root = "fg:red bg:mauve blink bold";
        disabled = false;
        show_always = false;
      };

      hostname = {
        format = "[@$hostname]($style)";
        style = "fg:base bg:accent bold";
        ssh_only = true;
      };

      directory = {
        format = "[ $path ]($style)([$read_only ]($read_only_style))";
        style = "fg:base bg:blue bold";
        read_only_style = "fg:base bg:blue";
        truncation_symbol = "../";
        read_only = " ";
      };

      git_branch = {
        format = "[ $symbol$branch(:$remote_branch)]($style)";
        style = "fg:green bg:surface0 bold";
        symbol = " ";
      };

      git_commit = {
        format = "[ $hash$tag]($style)";
        style = "dimmed green bg:surface0";
        tag_symbol = " 󰓹 ";
        only_detached = false;
        tag_disabled = false;
      };

      git_metrics = {
        format = "([ +$added](fg:green bg:surface0))([ -$deleted](fg:red bg:surface0))";
        disabled = false;
      };

      git_state = {
        format = "[ $state( $progress_current/$progress_total)]($style)";
        style = "fg:yellow bg:surface0 blink";
        rebase = "  Rebasing ";
        merge = "  Merging ";
        revert = " 󰹿 Reverting ";
        cherry_pick = "  Cherry Picking ";
        bisect = " 󰃤 Bisecting ";
        am = " 󰶋  Applying Mailbox ";
        am_or_rebase = "  /󰶋  ";
        disabled = false;
      };

      git_status = {
        format = "([ $all_status$ahead_behind]($style))";
        style = "fg:yellow bg:surface0 bold";
        conflicted = "󰢪 ";
        ahead = " \${count}";
        behind = " \${count}";
        diverged = "󰃻  \${ahead_count}  \${behind_count}";
        up_to_date = "";
        untracked = "󰷊 ";
        stashed = "󰪶 ";
        modified = "󱇧 ";
        staged = "󰝒 ";
        renamed = "󰪹 ";
        deleted = " ";
        typechanged = "󱁹 ";
        disabled = false;
      };

      vcs.order = [ "git" ];

      docker_context = {
        format = "[ ${r0}](fg:overlay0 bg:surface0)[ $symbol$context]($style)";
        style = "fg:sapphire bg:surface0";
        symbol = " ";
      };

      package = {
        format = "[ ${r1}](fg:overlay0 bg:surface0)[ $symbol$version]($style)";
        version_format = "\${raw}";
        style = "fg:lavender bg:surface0";
        symbol = "󰏖 ";
      };

      c = lang "lang_c" // { symbol = " "; };
      cmake = lang "lang_cmake" // { symbol = " "; };
      kotlin = lang "lang_kotlin" // { symbol = " "; };
      java = lang "lang_java" // { symbol = " "; };
      scala = lang "lang_scala" // { symbol = " "; };
      maven = lang "lang_maven" // { symbol = " "; };
      gradle = lang "lang_gradle" // { symbol = " "; };
      lua = lang "lang_lua" // { symbol = " "; };
      nodejs = lang "lang_nodejs" // { symbol = " "; };
      ocaml = lang "lang_ocaml" // { symbol = " "; };
      python = lang "lang_python" // { symbol = " "; };
      ruby = lang "lang_ruby" // { symbol = " "; };
      rust = lang "lang_rust" // { symbol = " "; };

      nix_shell = {
        format = "[ ${r1}](fg:overlay0 bg:surface0)[ $symbol]($style)";
        style = "fg:sapphire bg:surface0 bold";
        symbol = "󱄅 ";
      };

      direnv = {
        format = "[${r1}](fg:overlay0 bg:surface0)[ $symbol]($style)";
        style = "fg:yellow bg:surface0";
        symbol = "󰐍 ";
        disabled = false;
      };

      sudo = {
        format = "[ ${r1}](fg:overlay0 bg:surface0)[ $symbol$loaded/$allowed]($style)";
        style = "fg:yellow bg:surface0";
        symbol = " ";
        disabled = false;
      };

      fill.symbol = " ";

      cmd_duration = {
        format = "[ $duration ](fg:yellow bg:surface0)";
        show_notifications = false;
      };

      jobs = {
        format = "[ ${l1}](fg:overlay0 bg:surface0)[ $symbol$number ](fg:teal bg:surface0)";
        symbol = " ";
      };

      battery = {
        format = "[ ${l1} ](fg:overlay0 bg:surface0)[ $symbol$percentage ]($style)";
        display = [
          { threshold = 10; style = "fg:red bg:surface0 bold blink"; }
        ];
      };

      container = {
        format = "[ ${l1}](fg:overlay0 bg:surface0)[ $symbol$name ]($style)";
        style = "fg:blue bg:surface0 dimmed";
        symbol = " ";
      };

      character = {
        format = "[${blk}](fg:surface0)$symbol[ ](bg:surface0)[${r0}](fg:surface0 bg:mantle)[${r0} ](fg:mantle)";
        success_symbol = "[I](bold bright-green bg:surface0)";
        error_symbol = "[#](bold bright-red bg:surface0)";
        vimcmd_symbol = "[N](bold bright-blue bg:surface0)";
        vimcmd_visual_symbol = "[V](bold bright-yellow bg:surface0)";
        vimcmd_replace_symbol = "[R](bold mauve bg:surface0)";
        vimcmd_replace_one_symbol = "[r](bold mauve bg:surface0)";
      };
    };
  };
}
