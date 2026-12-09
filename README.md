# Neovim, built one choice at a time

This configuration is being rebuilt from scratch. Every feature is presented
before selection, then installed and documented after selection.

## Current state

- Neovim with LuaJIT and lazy.nvim selected only as a plugin manager.
- Absolute line numbers appear on the left, with a colored vertical accent beside the current number, using built-in settings and no new plugin. Use `25G` in normal mode to jump to line 25; see the [line-number guide](docs/appearance.md#absolute-line-numbers).
- Copied text flashes for 200 ms after a yank, using Neovim's built-in highlight helper and the selected theme's search color. Try `yy` or `yiw`; see the [yank-highlight guide](docs/clipboard.md#highlight-copied-text).
- Telescope provides file and text search, with plenary as its required helper.
- grug-far provides visual find/replace on `Space s r` (current file) and `Space s R` (project), using installed ripgrep.
- Python uses Pyright through native LSP for type checks/navigation, plus Flake8 through nvim-lint for code/style diagnostics.
- blink.cmp offers automatic LSP, path, and buffer-word suggestions with documentation; Enter accepts the highlighted suggestion, and `Space c c` toggles completion for the session.
- nvim-treesitter adds structure-aware highlighting for Python and Lua, using their compiled language parsers.
- render-markdown.nvim previews headings, tables, and checkboxes in the current Markdown buffer on `Space m p`. Files open as source. See the [Markdown guide](docs/markdown.md).
- Oil provides directory browsing and file operations, with no plugin dependencies.
- Snacks Explorer provides a left file sidebar on `Space e`, using its bundled picker and installed fd/Git.
- mini.icons supplies Explorer's file/folder icons and grug-far's result file icons; Nerd Fonts 3+ glyph support is required (already configured in Kitty).
- lualine shows the Git branch, Gitsigns line counts, and buffer diagnostics in the bottom statusline, alongside the mode icon, filename, file details, and cursor position. See the [statusline guide](docs/statusline.md).
- Pressing `:` opens Noice's top-center command input with an automatic Blink suggestion dropdown; Nui is its required rendering helper. Enter runs exactly what you typed unless you select a suggestion with the arrow keys; then Enter accepts and runs that suggestion. Esc closes it. See the [command-line guide](docs/command-line.md).
- Gitsigns shows Git changes beside lines and provides hunk actions; it requires Git only.
- GitGraph loads on `Space g g` to show branches, merges, and tags from the working directory's Git repository. It uses the existing Git executable. See the [GitGraph guide](docs/gitgraph.md).
- Which-key shows available shortcuts after a 200 ms pause; no extra plugins or special font are required.
- mini.pairs inserts matching brackets and quotes in insert mode, with no additional dependencies.
- `Space u c` chooses Default, Everforest, Ayu (including Dark, Light, and Mirage), Vague, or Embark and remembers the selection; fonts are chosen in Kitty.
- Kitty padding and margins are zero so Neovim fills the terminal's available content area; reload Kitty with `Ctrl-Shift-F5`. See the [appearance guide](docs/appearance.md#fill-the-terminal).
- `Ctrl-/` toggles a reusable bottom terminal. While typing in it, `Page Up` and `Page Down` resize it and `Esc Esc` leaves terminal input.
- Executed `:q` / `:quit` text clears after a successful window or tab close; failed-quit errors remain visible.
- Space is the shortcut leader; Telescope loads only when invoked.
- Oil loads at startup to handle directory arguments such as `nvim .`.
- Gitsigns loads when opening a file or running `:Gitsigns` and attaches to Git-tracked files.
- Which-key loads just after startup and labels Find, Search / replace, Code, Markdown, Git hunks, and Appearance.
- grug-far loads on request, starts with literal matching, and previews changes before the Replace action writes files.
- Pyright starts for Python buffers and checks while editing; Flake8 checks on buffer entry/save or `Space c l`. Diagnostics appear beside the code.
- Blink sets up at startup using its Lua matcher; it also completes : commands/arguments, while search and terminal completion remain excluded. Space c c toggles both editor and command suggestions.
- Tree-sitter loads at startup and enables highlighting when opening Python/Lua source buffers; parser downloads are explicit, with no network access during ordinary editing.
- mini.pairs sets up at startup so Telescope search prompts are excluded even on first use; command-line and terminal input are excluded.
- Snacks sets up at startup; the sidebar opens on request, leaving directory buffers to Oil.
- mini.icons loads before Snacks as its dependency and selects icons automatically by filename, extension, and folder.
- lualine loads just after startup, follows theme changes, and replaces the separate mode message with its colored icon.
- Noice loads just after startup with Nui, displaying : input near the top and search/input prompts at the bottom; its message, notification, and LSP interfaces are disabled.
- RGB colors are enabled; automatic formatting is not configured.
- Yank and paste share the Linux desktop clipboard automatically through `unnamedplus`; Wayland uses installed `wl-copy`/`wl-paste`, with `xclip` available for X11. See the [clipboard guide](docs/clipboard.md).
- Plugin installation and update checks are manual; see [manager instructions](docs/plugin-manager.md).
- Search dependencies `fd` and `rg` are installed in `~/.local/bin/` on this device; they are separate from the plugins.
- The previous configuration is backed up; see [recovery instructions](docs/backup.md).
- Choose from the [feature menu](docs/features.md). The [previous setup inventory](docs/previous-setup.md)
  records what was configured, including features that were disabled.

Restart Neovim to use the new configuration. An already-running instance still
has its old plugins and settings loaded.

On a new device, copying this configuration does not copy plugin installations.
Start Neovim, run `:Lazy install`, wait for it to finish, and restart Neovim.
Automatic installation is disabled deliberately. Plugins live in
`~/.local/share/nvim/lazy-selected/`; only the manager is bootstrapped automatically.
See [new-device setup and troubleshooting](docs/plugin-manager.md#on-a-new-device)
for dependencies and installation checks.

## Where configuration lives

| File | Purpose |
| --- | --- |
| `init.lua` | Startup entry point; loads editor modules, then the plugin manager. |
| `lua/config/options.lua` | Space leader, true-color rendering, absolute line numbers with a current-line gutter accent, and desktop clipboard sharing. |
| `lua/config/keymaps.lua` | General shortcuts, including the theme menu and bottom terminal. |
| `lua/config/theme.lua` | Default/Everforest/Ayu/Vague/Embark menu, command, and saved selection. |
| `lua/config/terminal.lua` | Reusable native shell in a bottom split; loads on first toggle. |
| `lua/config/autocmds.lua` | Briefly highlight yanked text and clear retained quit-command text after a successful close. |
| `lua/config/lazy.lua` | Manager bootstrap and documented minimal behavior. |
| `lua/config/python.lua` | Python environment lookup, diagnostic display, and native Pyright activation. |
| `lsp/pyright.lua` | Pyright server command, project roots, basic type checks, interpreter, and gd mapping. |
| `lua/plugins/telescope.lua` | Search plugin, dependency, and shortcuts. |
| `lua/plugins/replace.lua` | Visual replacement form, current-file/project scope, literal defaults, and shortcuts. |
| `lua/plugins/lint.lua` | Python Flake8 adapter, automatic/manual checks, and severity handling. |
| `lua/plugins/completion.lua` | Blink suggestions, documentation, sources, Lua matcher, and enable/disable toggle. |
| `lua/plugins/treesitter.lua` | Python/Lua highlighting, separate parser directory, and explicit parser update hook. |
| `lua/plugins/markdown.lua` | Markdown preview settings, filetype loading, and buffer-local toggle. |
| `lua/plugins/oil.lua` | Directory editor, confirmation behavior, and parent-directory shortcut. |
| `lua/plugins/gitsigns.lua` | Git change markers, loading behavior, and buffer-local hunk shortcuts. |
| `lua/plugins/gitgraph.lua` | Git history graph and its on-demand shortcut. |
| `lua/plugins/which-key.lua` | Shortcut hints, popup delay, group labels, and plain-text key labels. |
| `lua/plugins/explorer.lua` | Project file sidebar, Space e toggle, and required bundled helpers. |
| `lua/plugins/icons.lua` | Standalone icon provider, glyph style, and optional file/extension overrides. |
| `lua/plugins/statusline.lua` | Lualine mode glyphs, Git branch and changes, diagnostics, and file details in a theme-following bar. |
| `lua/plugins/command-line.lua` | Noice top command input, required Nui renderer, bottom search/input formats, and disabled extra interfaces. |
| `lua/plugins/everforest.lua` | Everforest colorscheme, loaded only when selected. |
| `lua/plugins/ayu.lua` | Ayu colorschemes and variants, loaded only when selected. |
| `lua/plugins/vague.lua` | Vague's muted dark colorscheme, loaded only when selected. |
| `lua/plugins/embark.lua` | Embark's deep purple colorscheme, loaded only when selected. |
| `lua/plugins/pairs.lua` | Insert-mode bracket/quote pairing, loading behavior, and mode selection. |
| `lazy-lock.json` | Generated version record for lazy.nvim and all selected plugins. |
| `docs/plugin-manager.md` | Manager commands, dependencies, behavior, and disabling instructions. |
| `docs/telescope.md` | Brief search usage guide, controls, configuration, and removal. |
| `docs/replace.md` | Visual search/replace controls, examples, disk-write behavior, customization, and removal. |
| `docs/python.md` | Python/Pyright/Flake8 installation, environments, diagnostics, controls, and disabling. |
| `docs/completion.md` | Completion controls, practical example, session toggle, customization, and removal. |
| `docs/treesitter.md` | Highlighting example, parser/CLI dependencies, inspection commands, installation, and disabling. |
| `docs/markdown.md` | Markdown preview controls, example, dependencies, and disabling. |
| `docs/oil.md` | Directory navigation, file editing, confirmation, and removal. |
| `docs/gitsigns.md` | Git signs, hunk navigation/actions, blame, dependencies, and removal. |
| `docs/gitgraph.md` | Commit graph usage, loading behavior, dependencies, and removal. |
| `docs/which-key.md` | Shortcut popup controls, examples, automatic behavior, and removal. |
| `docs/explorer.md` | File-tree navigation, file operations, dependencies, and removal. |
| `docs/icons.md` | File icons, font requirements, customization examples, and disabling instructions. |
| `docs/statusline.md` | Mode icon legend, Git and file indicators, editing example, dependencies, customization, and disabling instructions. |
| `docs/appearance.md` | Theme switching, persistence, Kitty fonts and terminal spacing, and disabling instructions. |
| `docs/terminal.md` | Bottom terminal controls, shell lifecycle, dependencies, and disabling instructions. |
| `docs/command-line.md` | Floating command input and dropdown, controls, dependencies, quit-text cleanup, and disabling instructions. |
| `docs/pairs.md` | Bracket/quote controls, examples, limitations, and disabling instructions. |
| `docs/clipboard.md` | Linux clipboard dependencies, yank/paste controls, copied-text highlighting, examples, and disabling instructions. |
| `docs/features.md` | Feature pitches, manager comparison, and selection status. |
| `docs/previous-setup.md` | Reference for rebuilding previous features deliberately. |
| `docs/backup.md` | Backup contents, verification, and recovery. |
| `AGENTS.md` | Instructions for maintaining this configuration. |
| `.gitignore` | Excludes local backups, editor recovery files, and logs. |
| `LICENSE` | License retained from the previous repository. |

As feature plugins are selected, individual plugin configurations will live
in `lua/plugins/`, with one feature per file where practical.

## Documentation rule

Each added setting must explain what it does and why it was selected. Each
feature must document its dependencies, configuration file, commands, shortcuts,
automatic behavior, and how to disable it. Keymaps must include a `desc` field.
Every addition must include a brief usage guide with a practical example.
Update this README and the feature menu in the same change as the configuration.

## Shortcuts

Most shortcuts use normal mode. `<leader>` means **Space**.

| Keys | Action |
| --- | --- |
| `Space f f` | Find files below the current working directory. |
| `Space f g` | Search text below the current working directory. |
| `Space f b` | Switch between open buffers. |
| `Space f r` | Reopen recent files. |
| `Space f h` | Search Neovim and installed plugin help. |
| `Space s r` | Open visual find/replace for the current saved file. |
| `Space s R` | Open visual find/replace for the current file's Git root, or working directory. |
| `Space c l` | Run Flake8 on the current Python buffer, including unsaved edits. |
| `Space c c` | Toggle Blink completion across all buffers for this Neovim session. |
| `Space m p` (Markdown) | Toggle the rendered preview in the current buffer. |
| `gd` (Python with Pyright) | Go to definition; Ctrl-o returns. |
| `-` | Open the current file's directory in Oil; inside Oil, go up one level. |
| `Space e` | Toggle the left file tree at the current file's Git root, or working directory outside Git. |
| `Space u c` | Choose Default, Everforest, an Ayu variant, Vague, or Embark and remember it across restarts. |
| `Ctrl-/` | Toggle the bottom terminal; also works directly from terminal input. |
| `Page Up` / `Page Down` (bottom terminal input) | Grow or shrink the terminal by three rows. |
| `Space g g` | Open the commit graph for the working directory's Git repository. |
| `]c` / `[c` | Next/previous Git hunk, including staged changes; native motions in diff windows. |
| `Space h p` | Preview the Git hunk under the cursor. |
| `Space h s` | Stage the hunk, or unstage it when only staged changes are under the cursor. |
| `Space h r` | Reset the hunk's unstaged buffer changes; `u` can undo it. |
| `Space h b` | Show blame for the current line. |

The hunk shortcuts are local to buffers attached to Gitsigns. `Space h s` and
`Space h r` also work in visual mode on the selected lines.

For Python, open `example.py` and type `print(missing_name)`. Pyright reports
the undefined name while editing; save or press **Space c l** for Flake8's
`F821` diagnostic. **]d / [d** move through diagnostics, **Ctrl-w d** opens the
full message, **K** shows hover documentation, and **grn** renames a symbol.
See the [Python guide](docs/python.md) for examples, environments, and dependencies.

For completion, type `import os` in a Python file, then type `os.pa` on the next
line. In insert mode, use **Ctrl-n / Ctrl-p** or **Down / Up** to select a suggestion,
**Enter** or **Ctrl-y** to accept, and **Ctrl-e** to dismiss. Enter inserts a
newline when nothing is selected. Documentation appears after selection.
Press **Esc**, then **Space c c** to switch completion off or back on; restarting
Neovim enables it again. See the [completion guide](docs/completion.md).

Tree-sitter highlighting starts automatically when opening a `.py` or `.lua`
file. For example, open `init.lua`, move onto `require`, and run **:Inspect**
to see the highlight groups under the cursor; press Enter if prompted to continue.
There are no new shortcuts or panels to manage. See the [Tree-sitter guide](docs/treesitter.md)
for inspection, temporary disabling, and new-device parser installation.

To discover shortcuts, press **Space** in normal mode and pause briefly. Press
**f** to see the Find group, then **f** again to open Telescope's file picker.
Press **Esc** to dismiss a which-key popup, or use `:WhichKey` to open the helper
directly. It adds no custom action shortcuts. See the [which-key guide](docs/which-key.md).

Example: start `nvim` from a project directory, press `Space f f`, type `main`,
and press Enter to open the selected file. Inside the picker, use Ctrl-n/Ctrl-p
to move and Ctrl-c to close from insert mode. See the [Telescope guide](docs/telescope.md)
for commands and more controls. Neovim's built-in commands such as `:help`,
`:Tutor`, `:checkhealth`, `:write`, and `:quit` remain available.

To replace text visually, save the file and press **Space s r**. Type `old_function`
in Search, press **Esc**, then **Tab** and **i** to fill Replace with `new_function`.
Press **Esc**, review the live preview, and press **Space r** inside the panel to
apply to disk. **q** in normal mode closes the panel. **Space s R** opens project
scope; the Paths field shows the target. See the [replacement guide](docs/replace.md).

To manage files, press `-`, move with `j`/`k`, and press Enter to open a file or
directory. Edit a filename to rename it, then `:w` to review the pending file
operations; `y` applies them and `n` cancels that save. Press Ctrl-c in normal
mode to close Oil. See the [Oil usage guide](docs/oil.md) for create, delete,
move, hidden-file, and undo behavior.

To browse a project beside your code, press **Space e**, move with **j/k**, and
press **Enter** or **l** to expand a folder or open a file. Use **h** to collapse
a folder, **Ctrl-w h/l** to move between the sidebar and code, and **Space e**
again to close it. Inside the tree, **q** also closes it and **?** shows controls.
See the [Explorer guide](docs/explorer.md) for file operations and examples.
File and folder icons appear automatically; for example, `init.lua` and
`README.md` display their recognized file icons. See the [icon guide](docs/icons.md)
to change symbols or colors for particular filenames and extensions.

To review Git changes, open a tracked file, edit a line, then press `Space h p`
to preview the hunk. Move the cursor to close the popup. Use `Space h s` to
stage it; on that staged hunk, use the same shortcut again to unstage it.
See the [Gitsigns usage guide](docs/gitsigns.md) for signs, commands, and examples.

To try the statusline, run `nvim init.lua` from this Git worktree. **** marks the
current branch. Press **o** in normal mode, type `-- Statusline test`, and press
**Esc** to see the Git line counts update and `[+]` appear beside the filename.
Press **u** to undo the edit and use **:q** to close the file.
See the [statusline guide](docs/statusline.md).

To change colors, press **Space u c** (or run `:Theme`), enter **1** for Default,
**2** for Everforest, **3** for Ayu (follow background), **4** for Ayu Dark,
**5** for Ayu Light, **6** for Ayu Mirage, **7** for Vague, or **8** for Embark,
and press **Enter**. The menu closes after selection; **Esc** cancels.
For example, open `init.lua` and run `:Theme embark` to apply and remember
Embark's deep purple palette; `:Theme default` returns to Default.
Ayu, Vague, and Embark need no extra plugins or special font. Embark requires
true-color support, already provided by Kitty and the `termguicolors` setting.
The first startup uses Default. For fonts, run `kitten choose-fonts` in a normal
Kitty shell;
the font belongs to the terminal and is independent of the Neovim theme.
See the [appearance guide](docs/appearance.md).

For the terminal sizing fix, press **Ctrl-Shift-F5** to reload Kitty, then run
`nvim init.lua` in a normal shell. Neovim uses the available terminal content
area without the added padding and margins. **Ctrl-Shift-F11** toggles Kitty's
fullscreen mode; **:q** closes Neovim. The reload and fullscreen shortcuts work
while Neovim is running. See the [spacing guide](docs/appearance.md#fill-the-terminal).

To run a command beside your code, press **Ctrl-/** in normal mode. Try `pwd`,
then press **Page Up** to make the terminal taller or **Page Down** to give rows
back to your code. Press **Ctrl-/** again to hide the terminal, then use the same
shortcut to reopen the shell.
Press **Esc Esc** quickly to enter normal mode while keeping the terminal visible;
press **i** to resume shell input. `:BottomTerminal` provides the same toggle.
See the [terminal guide](docs/terminal.md) for window navigation, shell exit,
and terminal key encoding. Normal-mode `?` uses Neovim's backward search again.

To try command suggestions, type **:colorscheme def** in normal mode. The
input appears near the top with matching suggestions and nothing selected. Use
**Down / Up** to select `default`, and press **Enter**
to accept and run it. Without selecting a suggestion, Enter runs exactly what
you typed, so **:q Enter** only quits the current window. **Esc** cancels input.
See the [command-line guide](docs/command-line.md) for controls and removal.

To close a split or tab, type **:q** and press **Enter** without selecting a
suggestion. After a successful close,
the bottom command line clears automatically. An unsaved-file error remains
visible if the close fails. See the [command-line guide](docs/command-line.md).

To try automatic pairs, press **i** in an empty editing buffer and type
`print("hello")`. Opening characters insert their match; typing the closing
character skips over the generated one. **Backspace** inside an empty pair
deletes both, and **Esc** leaves insert mode. See the [pairing guide](docs/pairs.md)
for Enter behavior and literal input.

To copy to another app, open a file and press **yy** in normal mode, or select
text with **v** and press **y**. Paste in the other app with **Ctrl-v** (usually
**Ctrl-Shift-v** in a terminal). To copy into Neovim, copy in the other app and
press **p** in normal mode or **Ctrl-r +** in insert mode. Deletes and changes
also update the clipboard; use **"_dd** to delete a line while preserving it,
or **P** in visual mode to replace a selection while preserving it. These are
built-in controls. See the [clipboard guide](docs/clipboard.md).

## Startup check

Run from this directory:

```sh
nvim --headless -i NONE -u ./init.lua '+lua assert(vim.v.errmsg == "", vim.v.errmsg)' +qa
```

`--headless` checks startup without a UI; `-i NONE` avoids reading or writing
the ShaDa history file; `-u` selects this configuration; the assertion catches
startup errors; `+qa` exits.
