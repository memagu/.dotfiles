return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  lazy = false, -- keep commands/keymaps available from startup
  opts = {
    enabled = false, -- no inline rendering anywhere by default
    overrides = {
      preview = { enabled = true }, -- render only the split preview buffer
    },
  },
  keys = {
    {
      "<leader>mp",
      function()
        require("render-markdown").preview() -- open/close right split
        require("render-markdown").buf_disable() -- keep source raw after closing
      end,
      desc = "Markdown split preview",
    },
  },
}
