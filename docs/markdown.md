# Markdown preview

Open `README.md` in Neovim. In normal mode, press **Space m** and pause to see
the **Markdown** menu, then press **p** to render the document in the current
buffer. Use `j` and `k` to move through it. Try scrolling to one of the tables
in the README to see its rendered borders. Press `i` to edit the source and
`Esc` to return to the preview. Press **Space m p** again to turn the preview
off or use `:q` to close the window.

## Controls

| Mode | Keys or command | Effect |
| --- | --- | --- |
| Normal, Markdown buffer | `Space m`, then pause | Open the Which-key Markdown menu. `Esc` dismisses it. |
| Normal, Markdown buffer | `Space m p` | Toggle the preview in the current buffer. |
| Command, Markdown buffer | `:RenderMarkdown buf_toggle` | Run the same buffer-local toggle. |
| Normal / insert | `i` / `Esc` | Edit the source and return to the preview if enabled. |

## Dependencies and behavior

The plugin uses Neovim's Tree-sitter `markdown` and `markdown_inline` parsers,
both bundled with this Neovim installation. The existing Kitty Nerd Font
supplies preview glyphs. The already installed `mini.icons` provider supplies
language icons for code blocks. Which-key displays the shortcut in its menu.

The plugin loads when Neovim first opens a Markdown buffer. Each buffer starts
with the preview off and keeps its own toggle state while open. Rendering
changes the display in normal mode. The source on disk is unchanged by toggling.

The plugin specification and keymap are in `lua/plugins/markdown.lua`, imported
by `lua/config/lazy.lua`. The menu label is in `lua/plugins/which-key.lua`.
The plugin is installed by lazy.nvim and its revision is in `lazy-lock.json`.
On a new device, run `:Lazy install render-markdown.nvim` and restart Neovim.
For a Neovim build that omits the bundled parsers, run
`:TSInstall markdown markdown_inline` from a non-Markdown buffer before opening
the first Markdown file.

## Disable

Use **Space m p** to turn off the preview for the current buffer. To disable
the feature, remove the `plugins.markdown` import in `lua/config/lazy.lua` and
the Markdown group entry in `lua/plugins/which-key.lua`, then restart Neovim.
