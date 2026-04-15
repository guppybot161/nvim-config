return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("gitsigns").setup({
        signs = {
          add          = { text = "+" },
          change       = { text = "~" },
          delete       = { text = "_" },
          topdelete    = { text = "‾" },
          changedelete = { text = "~" },
        },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
          end

          map("]h",         gs.next_hunk,                    "Next hunk")
          map("[h",         gs.prev_hunk,                    "Prev hunk")
          map("<leader>gs", gs.stage_hunk,                   "Stage hunk")
          map("<leader>gr", gs.reset_hunk,                   "Reset hunk")
          map("<leader>gS", gs.stage_buffer,                 "Stage buffer")
          map("<leader>gh", gs.preview_hunk,                 "Preview hunk")
          map("<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
          map("<leader>gd", gs.diffthis,                     "Diff this")
        end,
      })
    end,
  },
}
