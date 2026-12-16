-- Key bindings ported from LunarVim (~/.config/lvim/lua/user/keybindings.lua)

---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      mappings = {
        n = {
          -- buffers
          ["<A-Right>"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
          ["<A-Left>"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
          ["<S-A-Right>"] = { function() require("astrocore.buffer").move(vim.v.count1) end, desc = "Move buffer right" },
          ["<S-A-Left>"] = { function() require("astrocore.buffer").move(-vim.v.count1) end, desc = "Move buffer left" },

          -- windows
          ["<C-v>"] = { "<Cmd>vsplit<CR>", desc = "Vertical split" },
          ["<C-h>"] = { "<Cmd>split<CR>", desc = "Horizontal split" },
          ["<S-Left>"] = { "<C-w>h", desc = "Window left" },
          ["<S-Right>"] = { "<C-w>l", desc = "Window right" },
          ["<S-Up>"] = { "<C-w>k", desc = "Window up" },
          ["<S-Down>"] = { "<C-w>j", desc = "Window down" },
          ["<S-q>"] = { "<Cmd>q<CR>", desc = "Quit window" },

          -- terminal
          ["<Leader>t"] = { desc = "Terminal" },
          ["<Leader>tt"] = { "<Cmd>ToggleTerm direction=float<CR>", desc = "Terminal modal" },
          ["<Leader>th"] = { "<Cmd>ToggleTerm direction=horizontal size=20<CR>", desc = "Terminal horizontal" },
          ["<Leader>tv"] = { "<Cmd>ToggleTerm direction=vertical size=80<CR>", desc = "Terminal vertical" },

          -- python virtual environments
          ["<Leader>C"] = { desc = "Python" },
          ["<Leader>Cc"] = { function() require("swenv.api").pick_venv() end, desc = "Choose Env" },

          -- diagnostics in floating window
          ["<Leader>v"] = { function() vim.diagnostic.open_float() end, desc = "Line diagnostics" },
        },
      },
    },
  },

  -- needed by <Leader>Cc (was installed in LunarVim)
  { "AckslD/swenv.nvim", lazy = true, dependencies = { "nvim-lua/plenary.nvim" }, opts = {} },
}
