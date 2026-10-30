---@type LazySpec
return {
  "mikavilpas/yazi.nvim",
  version = "*", -- use the latest stable version
  event = "VeryLazy",
  dependencies = {
    { "nvim-lua/plenary.nvim", lazy = true },
  },
  keys = {
    {
      "<leader>b",
      mode = { "n", "v" },
      "<cmd>Yazi<cr>",
      desc = "Open File [B]rowser (Yazi)",
    },
    {
      "<leader>B",
      "<cmd>Yazi cwd<cr>",
      desc = "Open File [B]rowser in CWD (Yazi)",
    },
  },

  ---@type YaziConfig | {}
  opts = {
    open_for_directories = true,
    floating_window_scaling_factor = 1,
    yazi_floating_window_border = "none",
    keymaps = {
      show_help = "<f1>",
    },
    integrations = {
      grep_in_directory = "snacks.picker",
    },
  },
}
