-- GitGraph displays branches and merges for the working directory's repository.
-- Usage, dependencies, and removal instructions are in docs/gitgraph.md.
return {
  {
    "isakbm/gitgraph.nvim",
    -- Set up the graph with upstream formatting and highlights when first opened.
    opts = {},
    keys = {
      -- Normal mode: load GitGraph and draw history on demand.
      {
        "<leader>gg",
        function()
          -- Include every ref and cap the log at 5,000 commits to limit load time.
          require("gitgraph").draw({}, { all = true, max_count = 5000 })
          if vim.bo.filetype == "gitgraph" then
            -- Wipe the hidden graph so reopening creates a fresh scratch buffer.
            vim.bo.bufhidden = "wipe"
          end
        end,
        desc = "Open Git graph",
      },
    },
  },
}
