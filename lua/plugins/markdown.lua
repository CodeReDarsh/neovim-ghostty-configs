return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          args = {
            "--config",
            vim.fn.json_encode({
              config = {
                MD013 = { line_length = 100 },
              },
            }),
          },
        },
      },
    },
  },
}
