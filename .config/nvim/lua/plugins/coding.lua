return {
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      -- Nothing selected by default (like completeopt=noselect): <CR> on an empty line inserts a newline
      opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
        list = { selection = { preselect = false } },
      })
      -- <Tab>/<S-Tab> move through the menu; otherwise keep LazyVim's snippet jump and AI accept
      opts.keymap = vim.tbl_extend("force", opts.keymap or {}, {
        ["<Tab>"] = { "select_next", LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }), "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
      })
    end,
  },
  {
    "nvim-lua/plenary.nvim",
    keys = {
      { "<leader>pt", "<Plug>PlenaryTestFile", desc = "Plenary Test File" },
    },
  },
}
