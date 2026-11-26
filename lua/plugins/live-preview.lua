return {
  {
    "brianhuster/live-preview.nvim",
    cmd = { "LivePreview" },
    keys = {
      { "<leader>lp", "<cmd>LivePreview start<cr>", desc = "Start Live Preview" },
      { "<leader>lq", "<cmd>LivePreview close<cr>", desc = "Stop Live Preview" },
    },
  },
}
