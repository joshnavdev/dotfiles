return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        win = {
          -- <Tab> is the same key as <C-i> in most terminals: open in a vertical split
          input = {
            keys = {
              ["<Tab>"] = { "edit_vsplit", mode = { "i", "n" } },
              ["<C-x>"] = { "edit_split", mode = { "i", "n" } },
              ["<C-v>"] = false,
            },
          },
          list = {
            keys = {
              ["<Tab>"] = "edit_vsplit",
              ["<C-x>"] = "edit_split",
              ["<C-v>"] = false,
            },
          },
        },
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
            win = {
              list = {
                keys = {
                  ["i"] = "edit_vsplit",
                  ["x"] = "edit_split",
                  ["o"] = "confirm",
                },
              },
            },
          },
        },
      },
    },
    keys = {
      {
        ",ti",
        function()
          Snacks.terminal(nil, { count = vim.v.count1, win = { position = "right", width = 0.5 } })
        end,
        desc = "Toggle Term Vertical",
      },
      {
        ",tx",
        function()
          Snacks.terminal(nil, { count = vim.v.count1, win = { position = "bottom", height = 0.5 } })
        end,
        desc = "Toggle Term Horizontal",
      },
      {
        ",tf",
        function()
          Snacks.terminal(nil, { count = vim.v.count1, win = { position = "float" } })
        end,
        desc = "Toggle Term Float",
      },
      { ",t", "<Cmd>close<CR>", mode = "t", desc = "Hide Term" },
    },
  },
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewFocusFiles" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open" },
      { "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File History (current)" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Branch History" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        merge_tool = { layout = "diff3_mixed" },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        fish = { "fish" },
      },
    },
  },
  {
    "folke/flash.nvim",
    keys = {
      {
        "/",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
    },
  },
}
