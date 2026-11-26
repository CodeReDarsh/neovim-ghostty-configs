return {
  {
    "chrishrb/gx.nvim",
    keys = { { "gx", "<cmd>Browse<cr>", mode = { "n", "x" }, desc = "Open link under cursor" } },
    cmd = { "Browse" },
    init = function()
      vim.g.netrw_nogx = 1
    end,
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      open_browser_app = "xdg-open",
      handlers = {
        plugin = true,
        github = true,
        package_json = true,
        search = true,
      },
    },
    config = true,
  },
}
