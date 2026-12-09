-- Editor settings belong here, using vim.opt or vim.g as appropriate.
-- Space starts our plugin shortcuts (for example, Space f f finds files).
-- Define it before lazy.nvim creates mappings so <leader> expands consistently.
vim.g.mapleader = " "

-- Use exact RGB colors for the selected themes; Kitty supports true color.
vim.opt.termguicolors = true

-- Show each line's absolute position in the left gutter for navigation and reference.
vim.opt.number = true
-- Keep those numbers absolute instead of showing distances from the cursor.
vim.opt.relativenumber = false

-- Highlight the current number and refresh its gutter when the cursor moves.
vim.opt.cursorline = true
-- Limit that highlight to the number column so the code background stays uniform.
vim.opt.cursorlineopt = "number"
-- Build the gutter with native statuscolumn items; no extra plugin is needed.
vim.opt.statuscolumn = table.concat({
  "%C%s", -- Preserve the built-in fold column and Git/diagnostic signs.
  "%=", -- Right-align numbers as the file grows to more digits.
  "%l", -- Render native line numbers, respecting nonumber and wrapped lines.
  "%#CursorLineNr#", -- Use the selected colorscheme's current-number accent color.
  -- Show the vertical accent only beside the current real line; reserve its space
  -- on other lines and omit it entirely in windows with numbering disabled.
  "%{&number ? (v:virtnum == 0 && v:lnum == line('.') ? '▎ ' : '  ') : ''}",
  "%*", -- Restore default highlighting after the accent.
})

-- Share ordinary yanks, deletes, changes, and pastes with the desktop clipboard (+).
-- Neovim detects wl-copy/wl-paste on Wayland or xclip/xsel on X11 automatically.
-- Use unnamedplus so p reads desktop copies, keeping the primary selection (*) separate.
vim.opt.clipboard = "unnamedplus"
