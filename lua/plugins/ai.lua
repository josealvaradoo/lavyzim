return {
  {
    -- Plugin: mcphub.nvim
    -- Repository: https://github.com/ravitemer/mcphub.nvim
    -- Description: A Model Context Protocol for IA assistans like Github Copilot Chat.
    "ravitemer/mcphub.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    build = "npm install -g mcp-hub@latest",
    config = function()
      require("mcphub").setup({
        extensions = {},
        global_env = function()
          return {
            GITHUB_PERSONAL_ACCESS_TOKEN = os.getenv("GITHUB_PERSONAL_ACCESS_TOKEN") or "",
          }
        end,
      })
    end,
  },
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = true,
    -- `cmd` lets lazy.nvim create command stubs that load the plugin on first use,
    -- so `:ClaudeCode` and friends work on a fresh start. Without it, a keys-only
    -- spec defers loading until a <leader>a* mapping is pressed and the commands
    -- would not exist yet.
    cmd = {
      "ClaudeCode",
      "ClaudeCodeFocus",
      "ClaudeCodeSelectModel",
      "ClaudeCodeAdd",
      "ClaudeCodeSend",
      "ClaudeCodeTreeAdd",
      "ClaudeCodeStatus",
      "ClaudeCodeStart",
      "ClaudeCodeStop",
      "ClaudeCodeOpen",
      "ClaudeCodeClose",
      "ClaudeCodeDiffAccept",
      "ClaudeCodeDiffDeny",
      "ClaudeCodeCloseAllDiffs",
    },
    keys = {
      { "<leader>a", nil, desc = "🦀 Claude Code" },
      { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file",
        ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw", "snacks_picker_list" },
      },
      -- Diff management
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
    },
  },
  -- {
  --   "sudo-tee/opencode.nvim",
  --   config = function()
  --     require("opencode").setup({})
  --   end,
  --   dependencies = {
  --     "nvim-lua/plenary.nvim",
  --     {
  --       "MeanderingProgrammer/render-markdown.nvim",
  --       opts = {
  --         anti_conceal = { enabled = false },
  --         file_types = { "markdown", "opencode_output" },
  --       },
  --       ft = { "markdown", "Avante", "copilot-chat", "opencode_output" },
  --     },
  --     -- Optional, for file mentions and commands completion, pick only one
  --     "saghen/blink.cmp",
  --     -- 'hrsh7th/nvim-cmp',
  --
  --     -- Optional, for file mentions picker, pick only one
  --     "folke/snacks.nvim",
  --     -- 'nvim-telescope/telescope.nvim',
  --     -- 'ibhagwan/fzf-lua',
  --     -- 'nvim_mini/mini.nvim',
  --   },
  -- },
  -- {
  --   "NickvanDyke/opencode.nvim",
  --   enabled = false,
  --   dependencies = {
  --     ---@module 'snacks'
  --     { "folke/snacks.nvim" },
  --   },
  --   config = function()
  --     local map = LazyVim.safe_keymap_set
  --
  --     local select = function()
  --       require("opencode").select()
  --     end
  --
  --     local add = function()
  --       require("opencode").prompt("@this")
  --     end
  --
  --     local toggle = function()
  --       require("opencode").toggle()
  --     end
  --
  --     local ask = function()
  --       require("opencode").ask("@this: ", { submit = true })
  --     end
  --
  --     ---@type opencode.Opts
  --     vim.g.opencode_opts = {
  --       -- Your configuration, if any — see `lua/opencode/config.lua`, or "goto definition".
  --     }
  --
  --     -- Required for `opts.events.reload`.
  --     vim.o.autoread = true
  --
  --     map("n", "<leader>ao", "", { desc = "opencode" })
  --     map("n", "<leader>aot", function()
  --       toggle()
  --     end, { desc = "Toggle" })
  --     map("n", "<leader>aoa", function()
  --       ask()
  --     end, { desc = "Ask this" })
  --     map({ "n", "v" }, "<leader>aos", function()
  --       select()
  --     end, { desc = "Execute opencode action…" })
  --     map({ "n", "x" }, "<leader>ao>", function()
  --       add()
  --     end, { desc = "Add to opencode" })
  --   end,
  -- },
}
