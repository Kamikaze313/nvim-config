# Icon statusline with lualine

The selected **nvim-lualine/lualine.nvim** plugin displays one bar across the
bottom of Neovim. The left side shows the mode icon, Git branch, line change
and diagnostic counts, and filename. The right side shows encoding, line endings,
filetype, progress, and line:column. Angled ** / ** separators provide the
Powerline look.
Colors follow the selected theme. The normal `-- INSERT --` message is hidden
because the bar already identifies the mode.
Lualine merges adjacent sections with identical background colors, hiding their
separator; this can give the built-in Default theme a flatter appearance.

## Brief usage and icon legend

After restarting Neovim, run `nvim init.lua` from this Git worktree. **** shows
the branch and **** indicates normal mode. Press **o**, type `-- Statusline test`,
and press **Esc**. The **** pencil shows while you type. After the edit, `[+]`
marks the unsaved buffer and Gitsigns updates the line counts. Press **u** in
normal mode to undo the edit.

The branch follows the file's Git worktree and displays a short commit hash
when HEAD is detached. Gitsigns counts added (`+`), changed (`~`), and removed
(`-`) lines in tracked files as you edit. The diagnostic labels `E:`, `W:`,
`I:`, and `H:` count errors, warnings, information, and hints in the current
buffer. Counts appear when their value is above zero.

On the right, `LF`, `CRLF`, or `CR` describes the line endings. The progress
field shows `Top`, `Bot`, or a percentage based on the cursor's line. Use `gg`
and `G` in normal mode to jump between the first and last lines.

| Icon | Mode | Built-in controls |
| --- | --- | --- |
| **** | Normal, including terminal-normal mode | Navigate with `h/j/k/l`; `i` starts inserting. |
| **** | Insert, including completion | Type text; `Esc` returns to normal mode. |
| **** | Visual character, line, or block selection | Normal-mode `v`, `V`, or `Ctrl-v` starts selecting; move to extend it, `Esc` exits. |
| **** | Select character, line, or block selection | Normal-mode `gh`, `gH`, or `g Ctrl-h` starts Select; typing replaces the selection, `Esc` exits. |
| **** | Replace or virtual Replace | Normal-mode `R` or `gR` starts overwriting; `Esc` exits. |
| **** | Operator pending | Normal-mode `d` waits for a motion such as `w`; `Esc` cancels. |
| **** | Command line, search, or Ex mode | Normal-mode `:`, `/`, or `?` opens the command line; `Enter` executes, `Esc` cancels. |
| **** | Terminal input or shell command | `Ctrl-/` opens the selected bottom terminal; `Esc Esc` leaves terminal input, `Ctrl-/` hides it. |
| ** / ** | More or confirmation prompt | Follow Neovim's displayed prompt controls. |

Try **v**, move with **l**, then press **Esc** to see the selection icon change
back. **Ctrl-w w** switches between existing splits; the one bar updates for
the focused window. **Space u c** changes the theme and the bar follows it.
`[-]` beside the filename means readonly or nonmodifiable; an unnamed buffer
shows `[No Name]`. These filename markers are lualine's defaults.

The bar opens automatically and has no separate window, close action, or new
custom keymaps/commands. **:q** closes the file normally. **:help lualine** opens
upstream help; **:q** closes that help window. All editing controls above are
built into Neovim; the terminal and theme shortcuts are existing selections.

## Dependencies and installation

- Neovim with LuaJIT, lazy.nvim, and Git for installation are already available.
- Nerd Fonts 3+ glyph support is required for the mode icons, branch icon,
  and Powerline separators. Kitty already uses **MonoLisa Nerd Font Mono**, with
  **0xProto Nerd Font Mono** available for fallback. If symbols show as boxes,
  choose a compatible font with `kitten choose-fonts` in a normal Kitty shell;
  see the [font guide](appearance.md#choose-fonts-in-kitty).
  The Neovim logo uses 0xProto's newer glyph; the remaining selected symbols
  are also present in MonoLisa. Their installed font maps cover every bar icon.
- Lualine supplies the branch and reads Neovim's native diagnostics. The live
  line counts use the existing Gitsigns plugin and its Git executable.
  [Gitsigns guide](gitsigns.md).

`lua/plugins/statusline.lua` is explicitly imported in `lua/config/lazy.lua`.
It loads on `VeryLazy` just after startup, after the saved theme has been restored.
Its `init` callback hides the duplicate mode text during startup. Lualine updates
on its default window/buffer/cursor/mode events and periodic refresh; colors
rebuild automatically on colorscheme or background changes. Normal startup does
not install plugins or check for updates.

On a new device, run **:Lazy install** (or **:Lazy install lualine.nvim** for
this plugin alone), wait for completion, and restart. The checkout lives at
`~/.local/share/nvim/lazy-selected/lualine.nvim`; lazy.nvim records its installed
commit in `lazy-lock.json`. Updates remain explicit through lazy.nvim.

Validation passed for full startup and UI rendering, actual normal/insert/Visual
character/line/block/Select/Replace/virtual-Replace/operator-pending/command-line/
terminal transitions, returning to terminal-normal mode, split focus, filename
markers, and all eight supported theme choices. Checks used isolated state/cache
directories and did not change the saved personal theme. Installed font maps
covered all selected glyphs; lazy.nvim added only lualine's version to the lockfile.

## Configuration and customization

Every selected setting is commented in `lua/plugins/statusline.lua`:

| Setting | Purpose |
| --- | --- |
| `mode_icons` and the mode component's `fmt` | Replace each known mode label with its glyph; future unknown modes retain their label. |
| `event = "VeryLazy"` | Display the bar just after startup and theme restoration. |
| `init`: `showmode = false` | Hide the redundant mode message in the command area. |
| `options.theme = "auto"` | Use the current colorscheme's lualine palette or generate matching colors. |
| `options.globalstatus = true` | Let lualine set `laststatus = 3` for one bar across all splits. |
| `section_separators`, `component_separators` | Use angled outer section edges and omit extra component dividers. |
| `sections.lualine_a/c/z` | Mode icon, basename with default file-status markers, and line:column. |
| `sections.lualine_b` | Git branch, Gitsigns line counts, and native diagnostics with text labels. |
| `sections.lualine_x` | File encoding when set, line endings, and filetype as text. |
| `sections.lualine_y` | Cursor progress through the file. |

For example, change `INSERT = ""` to another supported Nerd Font glyph and
restart Neovim. To show icon plus text, change the formatter's return expression
to `return (mode_icons[name] or "") .. " " .. name`. To use a separate bar under
each split, change `globalstatus` to `false` and restart. Comment each changed
setting's purpose and keep README.md and docs/features.md current.

## Disable or remove

To hide an individual field, remove its entry from `sections` in
`lua/plugins/statusline.lua` and restart Neovim. For example, remove `"branch"`
to hide the branch or the `diff` component to hide the Git line counts.

Remove `{ import = "plugins.statusline" }` from `lua/config/lazy.lua` and restart
Neovim. This stops lualine and its `showmode` override; Neovim's native statusline
and mode-message defaults return. The specification and checkout can remain
unused on disk. Update README.md and docs/features.md with the changed selection;
preserve `.backups/`, the Git index/history, and old plugin installations.
