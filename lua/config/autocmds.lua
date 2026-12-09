-- Automatic editor actions; usage and removal: docs/clipboard.md and docs/command-line.md.
vim.api.nvim_create_autocmd("TextYankPost", {
  -- Keep one callback when this module is reloaded, rather than stacking flashes.
  group = vim.api.nvim_create_augroup("HighlightYank", { clear = true }),
  callback = function()
    -- The native helper highlights yanks, including visual selections, and ignores deletes.
    vim.hl.on_yank({
      higroup = "IncSearch", -- Use the selected theme's contrasting search color for copied text.
      timeout = 200, -- Clear the flash after 200 ms so it confirms the copy without lingering.
    })
  end,
  desc = "Briefly highlight copied text after a yank",
})

vim.api.nvim_create_autocmd("CmdlineLeave", {
  -- Own this action so reloading the configuration does not duplicate callbacks.
  group = vim.api.nvim_create_augroup("ClearQuitCommand", { clear = true }),
  -- Only inspect Ex commands; leave search prompts and other command-line types alone.
  pattern = ":",
  callback = function()
    -- Clear only submitted :q / :quit commands (including abbreviations and !).
    local command = vim.fn.getcmdline():match("^%s*([a-z]+)!?%s*$")
    if vim.v.event.abort or not vim.tbl_contains({ "q", "qu", "qui", "quit" }, command) then
      return
    end
    local window = vim.api.nvim_get_current_win()
    local previous_error = vim.v.errmsg
    -- CmdlineLeave runs before execution; wait until the command has closed its window.
    vim.schedule(function()
      if not vim.api.nvim_win_is_valid(window)
        and vim.fn.getcmdtype() == ""
        and vim.v.errmsg == previous_error then
        -- Empty output clears the retained :q text; redraw alone leaves it visible.
        vim.cmd('echo ""')
      end
    end)
  end,
  desc = "Clear executed quit text after its window closes successfully",
})
