return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true,   -- Always show dotfiles (.env, .gitignore, etc.)
            ignored = true,  -- Show gitignored files and .git folder
          },
        },
      },
    },
  },
}
