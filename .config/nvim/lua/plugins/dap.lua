local js_filetypes = { "typescript", "javascript", "typescriptreact", "javascriptreact", "vue" }

-- Extra debug configs on top of the ones the typescript extra registers (js-debug-adapter)
return {
  "mfussenegger/nvim-dap",
  optional = true,
  opts = function()
    local dap = require("dap")

    if not dap.adapters["node-terminal"] and dap.adapters["pwa-node"] then
      dap.adapters["node-terminal"] = dap.adapters["pwa-node"]
    end

    local custom_configurations = {
      {
        type = "pwa-node",
        request = "attach",
        name = "Attach on custom PORT",
        port = function()
          return tonumber(vim.fn.input("PORT: ", "9229"))
        end,
        cwd = "${workspaceFolder}",
        sourceMaps = true,
        restart = true,
      },
      {
        type = "pwa-chrome",
        request = "launch",
        name = "Launch & Debug Chrome",
        url = function()
          return vim.fn.input("Enter URL: ", "http://localhost:3000")
        end,
        webRoot = "${workspaceFolder}",
        sourceMaps = true,
      },
      {
        type = "node-terminal",
        request = "launch",
        name = "Next.js: debug server-side",
        command = "bun run dev",
        cwd = "${workspaceFolder}",
      },
    }

    for _, language in ipairs(js_filetypes) do
      dap.configurations[language] = dap.configurations[language] or {}
      vim.list_extend(dap.configurations[language], custom_configurations)
    end
  end,
}
