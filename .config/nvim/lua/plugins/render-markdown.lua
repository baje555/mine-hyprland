return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-mini/mini.nvim", -- or mini.icons
  },
  opts = {
    start_enabled = true,
    anti_conceal = true,

    large_file = {
      enabled = true,
      max_lines = 5000,
    },

    heading = {
      icons = { "󰎤 ", "󰎧 ", "󰎪 ", "󰎭 ", "󰎱 ", "󰎳 " },
      border = true,
    },

    code = {
      border = "rounded",
    },

    checkbox = {
      unchecked = "󰄱",
      checked = "󰱒",
    },
  },
}
