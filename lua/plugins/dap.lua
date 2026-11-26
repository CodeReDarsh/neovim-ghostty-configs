return {
  {
    "jay-babu/mason-nvim-dap.nvim",
    opts = {
      handlers = {
        firefox = function(config)
          config.filetypes = { "javascript", "typescript", "javascriptreact", "typescriptreact", "html" }
          config.configurations = {
            {
              name = "Firefox: Debug Live Preview (localhost:5500)",
              type = "firefox",
              request = "launch",
              reAttach = true,
              url = "http://localhost:5500",
              webRoot = "${workspaceFolder}",
              firefoxExecutable = vim.fn.exepath("firefox"),
            },
            {
              name = "Firefox: Launch current index.html",
              type = "firefox",
              request = "launch",
              reAttach = true,
              file = "${workspaceFolder}/index.html",
              webRoot = "${workspaceFolder}",
              firefoxExecutable = vim.fn.exepath("firefox"),
            },
            {
              name = "Firefox: Debug Custom URL",
              type = "firefox",
              request = "launch",
              reAttach = true,
              url = function()
                return vim.fn.input("URL: ", "http://localhost:5500")
              end,
              webRoot = "${workspaceFolder}",
              firefoxExecutable = vim.fn.exepath("firefox"),
            },
          }
          require("mason-nvim-dap").default_setup(config)
        end,
      },
    },
  },
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")
      dap.set_log_level("INFO")

      local function find_jest()
        local current = vim.fn.expand("%:p:h")
        local root = vim.fs.find({ "node_modules" }, { path = current, upward = true })[1]
        if root then
          local jest_path = root .. "/jest/bin/jest.js"
          if vim.fn.filereadable(jest_path) == 1 then
            return jest_path
          end
        end
        return "jest"
      end

      local function find_project_root()
        local current = vim.fn.expand("%:p:h")
        local pkg = vim.fs.find({ "package.json" }, { path = current, upward = true })[1]
        if pkg then
          return vim.fs.dirname(pkg)
        end
        return vim.fn.getcwd()
      end

      for _, lang in ipairs({ "javascript", "typescript" }) do
        dap.configurations[lang] = dap.configurations[lang] or {}
        table.insert(dap.configurations[lang], 1, {
          type = "pwa-node",
          request = "launch",
          name = "Debug Jest (Current File)",
          runtimeExecutable = "node",
          runtimeArgs = function()
            return { find_jest(), "--runInBand", vim.fn.expand("%:p") }
          end,
          cwd = find_project_root,
          console = "integratedTerminal",
          internalConsoleOptions = "neverOpen",
        })
      end
    end,
  },
}
