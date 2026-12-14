{ pkgs, ... }:
let
  overlength = pkgs.vimUtils.buildVimPlugin {
    pname = "overlength-nvim";
    version = "git";
    src = pkgs.fetchFromGitHub {
      owner = "lcheylus";
      repo = "overlength.nvim";
      rev = "f5f8c541223ec3dad36f4b36b6c9d07bba573d21";

      hash = "sha256-qSBdjWfUIgrZe7XnIC62vDw+YwF65FTCTqBK5I9Tmcs=";
    };
  };

  scrolleof = pkgs.vimUtils.buildVimPlugin {
    pname = "scrollEOF-nvim";
    version = "git";
    src = pkgs.fetchFromGitHub {
      owner = "Aasim-A";
      repo = "scrollEOF.nvim";
      rev = "e5199e8036420d2a1d56f54b5e4a85cd21692237";
      hash = "sha256-XaA7iujjRApOpFzDTITUjs+SXuc11vOgbUylyDRVbXk=";
    };
  };
in
{
  catppuccin.nvim.enable = false;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    withPython3 = false;
    withRuby = false;

    extraPackages = with pkgs; [
      marksman
      prettier
      markdownlint-cli2
      nixd
      lua-language-server
      clang-tools
      jdt-language-server
      bash-language-server
      fish-lsp
      pyright
      yazi
      lazygit
      libnotify
    ];

    plugins = with pkgs.vimPlugins; [
      catppuccin-nvim
      nvim-web-devicons
      plenary-nvim
      snacks-nvim
      lualine-nvim
      gitsigns-nvim
      which-key-nvim
      blink-cmp
      conform-nvim
      nvim-lint
      render-markdown-nvim
      vim-easy-align
      vim-table-mode
      yazi-nvim
      cord-nvim
      plantuml-syntax
      nvim-treesitter-context
      nvim-treesitter-textobjects
      (nvim-treesitter.withPlugins (p: with p; [
        markdown markdown_inline html python lua java cpp nix
        bash fish rust ruby yaml toml latex json
      ]))
      overlength
      scrolleof
      plenary-nvim
    ];

    initLua = ''
      vim.g.mapleader = ","
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1

      local opt = vim.opt

      opt.number = true
      opt.signcolumn = "yes"
      opt.encoding = "utf-8"
      opt.termguicolors = true
      opt.background = "dark"

      opt.expandtab = true
      opt.tabstop = 4
      opt.shiftwidth = 4
      opt.softtabstop = 4
      opt.textwidth = 100

      opt.hlsearch = true
      opt.incsearch = true
      opt.ignorecase = true
      opt.smartcase = true
      opt.showmatch = true

      opt.clipboard = "unnamedplus"
      opt.hidden = true
      opt.undofile = false
      opt.backup = false
      opt.swapfile = false

      opt.foldmethod = "indent"
      opt.foldenable = false

      opt.whichwrap:append("<,>,h,l")

      opt.scrolloff = 10

      local au = vim.api.nvim_create_autocmd

      au("FileType", {
        pattern = "make",
        callback = function()
        vim.opt_local.expandtab = false
        end,
      })

      au("FileType", {
        pattern = { "c", "cpp", "ruby", "eruby", "nix" },
        callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        end,
      })

      au("FileType", {
        callback = function()
        vim.opt_local.formatoptions = "tcroql"
        end,
      })

      vim.opt.spelllang = { "en", "fr" }

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function()
        vim.treesitter.start()
        vim.opt_local.spell = true
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        end,
      })
      
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
      })

      vim.lsp.config("lua_ls", {
        cmd = { "lua-language-server" },
        filetypes = { "lua" },
        root_markers = { ".luarc.json", ".git" },
        settings = {
          Lua = { diagnostics = { globals = { "vim" } } },
        },
      })
      vim.lsp.enable("lua_ls")

      vim.lsp.config("clangd", {
        cmd = { "clangd" },
        filetypes = { "c", "cpp" },
        root_markers = { "compile_commands.json", ".clangd", ".git" },
      })
      vim.lsp.enable("clangd")

      vim.lsp.config("jdtls", {
        cmd = { "jdtls" },
        filetypes = { "java" },
        root_markers = { ".idea", "pom.xml", "build.gradle", "flake.nix", ".git" },
        settings = {
          java = {
            sourcePaths = { "src" },
            configuration = {
              runtimes = {
                {
                  name = "JavaSE-25",
                  path = "/nix/store/a8v9z3d29nxv14b27wxaadsp5ffl4gzk-openjdk-headless-25.0.4.1+1/lib/openjdk",
                  default = true,
                },
              },
            },
          },
        },
      })
      vim.lsp.enable("jdtls")

      vim.lsp.config("nixd", {
        cmd = { "nixd" },
        filetypes = { "nix" },
        root_markers = { "flake.nix", ".git" },
      })
      vim.lsp.enable("nixd")

      vim.lsp.config("fish_lsp", {
        cmd = { "fish-lsp", "start" },
        filetypes = { "fish" },
        root_markers = { ".git" },
      })
      vim.lsp.enable("fish_lsp")

      vim.lsp.config("bashls", {
        cmd = { "bash-language-server", "start" },
        filetypes = { "sh", "bash" },
        root_markers = { ".git" },
      })
      vim.lsp.enable("bashls")

      vim.lsp.config("rust_analyzer", {
        cmd = { "rust-analyzer" },
        filetypes = { "rust" },
        root_markers = { "Cargo.toml", "rust-project.json", ".git" },
      })
      vim.lsp.enable("rust_analyzer")

      vim.lsp.config("marksman", {
        cmd = { "marksman", "server" },
        filetypes = { "markdown" },
        root_markers = { ".marksman.toml", ".git" },
      })
      vim.lsp.enable("marksman")

      vim.lsp.config("pyright", {
        cmd = { "pyright-langserver", "--stdio" },
        filetypes = { "python" },
        root_markers = { "pyproject.toml", ".git" },
      })
      vim.lsp.enable("pyright")

      vim.lsp.config("asm_lsp", {
        cmd = { "asm-lsp" },
        filetypes = { "asm", "vmasm" },
        root_markers = { ".asm-lsp.toml", ".git" },
      })
      vim.lsp.enable("asm_lsp")

      vim.keymap.set("n", "gd", vim.lsp.buf.definition)
      vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)


      require("catppuccin").setup({ transparent_background = true })
      vim.cmd.colorscheme("catppuccin-mocha")

      require("snacks").setup({
        picker = { enabled = true },
        explorer = { enabled = true },
        notifier = { enabled = true },
        indent = { enabled = true, char = "│" },
        scroll = { enabled = true },
        dim = { enabled = true },
        words = { enabled = true },
        input = { enabled = true },
        statuscolumn = { enabled = true },
        bigfile = { enabled = true },
        quickfile = { enabled = true },
        dashboard = {
          enabled = true,
          sections = {
            { section = "header" },
            { section = "keys", gap = 1, padding = 1 },
	    { section = "recent_files", limit = 5, padding = 1 },
          },
        },
        scope = { enabled = true },
      })
      vim.api.nvim_set_hl(0, "SnacksIndent", { fg = "#313244" })

      require("lualine").setup()
      require("gitsigns").setup({
        current_line_blame = true,
        current_line_blame_opts = { delay = 500 },
      })
      require("which-key").setup()
      require("blink.cmp").setup({
        keymap = { preset = "super-tab" },
        sources = { default = { "lsp", "path", "snippets", "buffer" } },
      })
      require("render-markdown").setup()
      require("yazi").setup()
      require("scrollEOF").setup()

      require("conform").setup({
        formatters_by_ft = { markdown = { "prettier" } },
        formatters = {
          prettier = {
            prepend_args = { "--prose-wrap", "preserve", "--print-width", "80" },
          },
        },
      })

      require("lint").linters_by_ft = { markdown = { "markdownlint-cli2" } }
      vim.api.nvim_create_autocmd(
        { "BufReadPost", "BufWritePost", "InsertLeave" },
        { callback = function() require("lint").try_lint() end }
      )

      vim.g.table_mode_corner = "|"

      require("treesitter-context").setup({ max_lines = 4, separator = "─" })
      vim.api.nvim_set_hl(0, "TreesitterContext", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "TreesitterContextLineNumber", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "TreesitterContextSeparator", { link = "Comment" })

      require("cord").setup({
        display = { theme = "catppuccin", flavor = "dark" },
        idle = { timeout = 60000, details = "AFK" },
      })

      require("nvim-treesitter-textobjects").setup({
        select = { lookahead = true },
      })
      local select = require("nvim-treesitter-textobjects.select")
      local move = require("nvim-treesitter-textobjects.move")
      local tmap = vim.keymap.set
      local objects = {
        af = "@function.outer",
        ["if"] = "@function.inner",
        ac = "@class.outer",
        ic = "@class.inner",
        aa = "@parameter.outer",
        ia = "@parameter.inner",
      }
      for key, query in pairs(objects) do
        tmap({ "x", "o" }, key, function()
          select.select_textobject(query, "textobjects")
        end)
      end
      tmap({ "n", "x", "o" }, "]f", function()
        move.goto_next_start("@function.outer", "textobjects")
      end)
      tmap({ "n", "x", "o" }, "[f", function()
        move.goto_previous_start("@function.outer", "textobjects")
      end)

      local map = vim.keymap.set

      map("n", "<leader>w", ":wa<CR>")
      map("n", "<leader>q", ":bd<CR>")
      map("n", "<leader>x", ":wqa<CR>")

      map("n", "p", "p`[")
      map("n", "<F5>", function()
        local view = vim.fn.winsaveview()
        local search = vim.fn.getreg("/")
        vim.cmd([[%s/\s\+$//e]])
        vim.fn.setreg("/", search)
        vim.fn.winrestview(view)
      end, { desc = "Trim trailing whitespace" })

      map({ "n" }, "<C-t>", function() Snacks.explorer() end)
      map({ "n", "t" }, "<C-\\>", function() Snacks.terminal() end)
      map({ "n", "t" }, "<C-g>", function() Snacks.lazygit() end)
      map({ "n", "t" }, "<C-s>", function() Snacks.scratch.select() end)

      map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
      map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Prev buffer" })

      map("n", "<C-h>", "<C-w>h", { desc = "Left window" })
      map("n", "<C-j>", "<C-w>j", { desc = "Lower window" })
      map("n", "<C-k>", "<C-w>k", { desc = "Upper window" })
      map("n", "<C-l>", "<C-w>l", { desc = "Right window" })

      map("t", "<C-h>", "<cmd>wincmd h<CR>", { desc = "Left window" })
      map("t", "<C-j>", "<cmd>wincmd j<CR>", { desc = "Lower window" })
      map("t", "<C-k>", "<cmd>wincmd k<CR>", { desc = "Upper window" })
      map("t", "<C-l>", "<cmd>wincmd l<CR>", { desc = "Right window" })

      map("n", "<leader>f", function() Snacks.picker.files() end, { desc = "Files" })
      map("n", "<leader>b", function() Snacks.picker.buffers() end, { desc = "Buffers" })
      map("n", "<leader>g", function() Snacks.picker.grep() end, { desc = "Grep" })
      map("n", "<leader>mo", function() Snacks.picker.lsp_symbols() end, { desc = "Outline" })
      map("n", "<leader>y", "<cmd>Yazi<CR>")

      map({ "n", "v" }, "<leader>mf", function()
        require("conform").format({ lsp_format = "fallback" })
      end, { desc = "Format buffer" })

      map("x", "<leader>=", ":EasyAlign ", { desc = "Align" })


      local snacks_notify = vim.notify
      vim.notify = function(msg, level, opts)
        snacks_notify(msg, level, opts)
        local urgency = level == vim.log.levels.ERROR and "critical" or "normal"
        vim.system({ "notify-send", "-u", urgency, "Neovim", tostring(msg) })
      end

      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          if vim.fn.argc() > 0 then
            vim.schedule(function()
              Snacks.picker.explorer({ enter = false })
            end)
          end
        end,
      })

      vim.api.nvim_set_hl(0, "NormalFloat", { link = "Normal" })
    '';
  };
}
