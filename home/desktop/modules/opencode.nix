{ pkgs, ... }:
{
  programs.opencode = {
    enable = true;
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      model = "ollama/qwen3-coder-oc";
      provider.ollama = {
        npm = "@ai-sdk/openai-compatible";
        name = "Ollama Remote";
        options.baseURL = "http://moonlight:11434/v1";
        models."qwen3-coder-oc" = {
          name = "Qwen3 Coder OC";
          tools = true;
          limit = {
            context = 32768;
            output = 8192;
          };
        };
      };
      permission.bash = { 
        "*" = "allow";
        "git" = "ask";
        "rm -fr*" = "deny";
        "nixos-rebuild switch*" = "deny";
      };
      small_model = "ollama/qwen3-coder-oc";
      autoupdate = false;
      agent.build.temperature = 0.7;
      agent.plan.temperature = 0.7;
      compaction = {
        auto = true;
        keep.tokens = 8000;
        buffer ="15%";
      };
    };
  
    context = ''
      - Rust: prefer std over external crate. You can ask.
      - Show minimal diffs, never whole files.
      - No unrequested refators or features. Suggest them in one line.
      - Run cargo fmt, cargo check and cargo clippy after edits.
      - Env: We work on NixOS and prefer fish or docker.
      - Be concise. Speak french outside of technicals aspect.
    '';
  };
  

  xdg.configFile."opencode/skills/rust-step/SKILL.md".text = ''
    ---
    name: rust-step
    description: Implement one Rust function with its test, then stop
    metadata:
    opencode/slash: "true"
    ---
    - Write one function and its unit test only.
    - Std only, no new crates.
    - Run cargo test. Show only the changed code.
    - Stop and wait for my go before the next function.
  '';

  xdg.configFile."opencode/skills/nix-check/SKILL.md".text = ''
    ---
    name: nix-check
    description: Validate a NixOS or home-manager change before switching
    metadata:
    opencode/slash: "true"
    ---
    - Run nixos-rebuild build (never switch) or home-manager build.
    - Run nix flake check if a flake exists.
    - Report errors, with the first one on top.
    - Never run switch. I do that.
  '';
  
  xdg.configFile."opencode/skills/docker-review/SKILL.md".text = ''
    ---
    name: docker-review
    description: Review a Dockerfile or compose file for common issues
    metadata:
    opencode/slash: "true"
    ---
    - Check image tags are pinned, never latest.
    - Check non-root user, healthcheck, restart policy.
    - Check no secret is baked into the image or env.
    - Check ports are bound to localhost or tailscale only.
    - Docker only, never podman.
    - Report a short list. Do not edit.
  '';

  xdg.configFile."opencode/skills/git-commit/SKILL.md".text = ''
    ---
    name: git-commit
    description: Write a conventional commit message from the staged diff
    metadata:
    opencode/slash: "true"
    ---
    - Read git diff --staged.
    - Propose one conventional commit message, subject under 72 chars.
    - Show it only. Never run git commit or git push.
  '';

  xdg.configFile."opencode/skills/ts-debug/SKILL.md".text = ''
    ---
    name: ts-debug
    description: Diagnose tailscale connectivity to a host or service
    metadata:
    opencode/slash: "true"
    ---
    - Run tailscale status, then tailscale ping on the host.
    - Then curl the service port using the tailscale name.
    - Check NixOS firewall rules on the tailscale0 interface.
    - Report the first failing step only.
  '';

  xdg.configFile."opencode/agents/review.md".text = ''
    ---
    description: Read-only code reviewer
    mode: subagent
    ---
    Review the current diff for bugs, risks and missing tests.
    Never edit files. Report findings in a short list, worst first.
  '';

  xdg.configFile."opencode/commands/check.md".text = ''
    ---
    description: Run clippy and tests, summarize failures
    ---
    Run cargo clippy and cargo test.
    Summarize failures, first error on top. Do not fix anything.
  '';

  programs.neovim = {
    plugins = with pkgs.vimPlugins; [
      {
       plugin = opencode-nvim;
        type = "lua";
        config = ''
          vim.o.autoread = true

          vim.keymap.set({ "n", "t" }, "<M-o>", function()
            require("snacks").terminal.toggle("opencode", {
              win = {
                position = "float",
                width = 0.9,
                height = 0.9,
                border = "rounded",
              },
            })
          end, { desc = "Toggle opencode" })

          vim.keymap.set({ "n", "x" }, "<leader>oa", function()
            require("opencode").ask("@this: ")
          end, { desc = "Ask opencode" })

          vim.keymap.set({ "n", "x" }, "<leader>os", function()
            require("opencode").select()
          end, { desc = "opencode actions" })
        '';
      }
    ];
  };
}
