# Choose your Neovim features

Status: lazy.nvim is selected strictly as the plugin manager. Telescope with
its required plenary dependency is selected for search, Oil for directory editing,
Gitsigns for Git change markers and hunk actions, GitGraph for commit history,
which-key for shortcut hints, and Snacks Explorer for a project sidebar with
its required bundled picker.
Default, Everforest, Ayu (including Dark, Light, and Mirage), Vague, and Embark are selected
for theme switching; fonts use Kitty's existing chooser.
Absolute line numbers are selected on the left, using native `number = true`
and `relativenumber = false`, with a theme-colored vertical accent beside the
current number through native `statuscolumn`. No new plugin is needed.
[Usage guide](appearance.md#absolute-line-numbers).
Yank highlighting is selected: copied text flashes for 200 ms using native
`vim.hl.on_yank` and the selected theme's `IncSearch` color, with no new plugin.
[Usage guide](clipboard.md#highlight-copied-text).
Requested terminal sizing fix sets Kitty padding and margins to zero so Neovim
fills the available terminal content area. [Usage guide](appearance.md#fill-the-terminal).
A native bottom terminal is selected on `Ctrl-/` in normal mode and terminal input.
While typing in it, `Page Up` and `Page Down` resize the pane and `Esc Esc` enters
terminal normal mode. [Usage guide](terminal.md).
Requested quit-command display cleanup clears retained :q text after a successful close.
mini.pairs is selected for insert-mode bracket and quote pairing.
Standalone mini.icons is selected for Snacks Explorer's file/folder icons,
using Nerd Fonts 3+ glyphs already supported by the configured Kitty font.
lualine is selected for a theme-following bottom statusline with mode icons,
the Git branch, live Gitsigns line counts, diagnostics, filename, file details,
and cursor position. [Usage guide](statusline.md).
grug-far is selected for visual find/replace, with current-file and project
shortcuts, literal matching by default, and the existing ripgrep backend.
Python support is selected: Flake8 via nvim-lint and Pyright via native Neovim
LSP, with inline diagnostics, basic type checks, navigation, and environment lookup.
blink.cmp is selected for automatic completion with LSP/path/buffer sources,
documentation, Enter to accept a highlighted suggestion, and a session-wide
Space c c toggle; no snippet pack is selected.
Linux clipboard sharing is selected: ordinary yank/paste uses the desktop
clipboard through native `unnamedplus`, with installed wl-clipboard on Wayland
and xclip available for X11. [Usage guide](clipboard.md).
nvim-treesitter is selected for Python/Lua highlighting, with manually installed
parsers and a separate parser/query directory; folding and text objects remain optional.
render-markdown.nvim is selected for in-buffer Markdown previews on `Space m p`.
Each Markdown buffer opens as source. [Usage guide](markdown.md).
Noice + required nui.nvim are selected for a top-center : command input with an
automatic Blink dropdown with no automatic selection. Enter runs the typed command;
after arrow-key selection, Enter accepts and runs that suggestion. Esc closes it.
Search/input prompts stay at the bottom; native messages and LSP UI remain active.
[Usage guide](command-line.md).
Other optional features remain proposals and will be introduced one at a time for yes/no.
Individual parts of a row can be selected separately.

## First choice: plugin management

| Choice | Pitch | Tradeoff |
| --- | --- | --- |
| **lazy.nvim — selected** | **Your plugin control panel.** Install, update, inspect, and restore pinned plugin versions through `:Lazy`. | One external manager; convenient dependency ordering, build hooks, and loading on demand. |
| **Built-in `vim.pack`** | **Keep it native.** Neovim 0.12 includes plugin installation, updates, and a lockfile. | Good for a small setup; more manual work for dependency ordering, build hooks, and loading on demand. See `:help vim.pack`. |
| **Manual packages** | **Own every step.** Place plugins in Neovim's `pack/` directories yourself. | You manage cloning, updates, dependencies, and version pinning; more maintenance than necessary here. |

lazy.nvim is a plugin manager. LazyVim is a distribution built on that manager,
with many plugins and defaults already chosen. The previous setup used both.
Using lazy.nvim alone lets this rebuild stay explicit and individually documented.
See [the selected manager configuration](plugin-manager.md) for its exact behavior.

## Feature menu

"Previous" means found in configuration or the saved plugin lockfile, not proof
that a feature was used or functioning. "Suggested" means a useful option for
the rebuild. See [the inventory](previous-setup.md) for the evidence and caveats.

| ID | The pitch | Possible implementation / requirements | Previous or suggested |
| --- | --- | --- | --- |
| 1 | **Make every edit comfortable.** Line numbers, readable search, predictable splits, and visible copied text. | **Selected: built-in absolute line numbers** on the left (`number = true`, `relativenumber = false`), with a theme-colored vertical accent beside the current number using native `statuscolumn`. [Usage guide](appearance.md#absolute-line-numbers). **Selected: built-in yank highlighting** for a 200 ms flash after copying text. [Usage guide](clipboard.md#highlight-copied-text). No new plugins or custom shortcuts. Search and split enhancements remain optional. | Absolute line numbers, current-number separator, and yank highlighting selected now; old LazyVim also provided defaults. |
| 2 | **Copy here, paste anywhere.** Share Neovim's clipboard with desktop apps. | **Selected: built-in `unnamedplus`.** Uses installed wl-clipboard on Wayland; xclip is available for X11. Ordinary yank, delete, change, and paste use the desktop clipboard; no plugin or custom shortcut. [Usage guide](clipboard.md). | Previously explicit; selected now. |
| 3 | **Indent your way.** Four-column real tabs for your 42 C work, with language-specific rules if wanted. | Built-in indentation settings; choose global or C-only behavior. | Previously global; format-on-save was disabled. |
| 4 | **Choose your editor's colors.** Switch between Default, Everforest, Ayu's Dark/Light/Mirage palettes, Vague's muted dark palette, and Embark's deep purple palette. | **Selected: Default + `neanias/everforest-nvim` + `Shatur/neovim-ayu` + `vague-theme/vague.nvim` + `embark-theme/vim`.** These theme plugins need no helper plugins or special fonts; Embark uses the existing true-color support. `Space u c` / `:Theme` remembers the choice. Kitty's existing font chooser controls terminal fonts. [Usage guide](appearance.md). **Lualine is also selected** for mode icons, Git and file details in a theme-following bottom statusline. [Statusline guide](statusline.md). Tabs and winbar remain unselected. | OneDark and winbar were explicit before the rebuild; Default/Everforest/Ayu/Vague/Embark and lualine selected now. |
| 5 | **Find anything in seconds.** Search filenames, project text, open buffers, and recent files. | **Selected: Telescope + plenary.** Uses installed ripgrep and fd. [Usage guide](telescope.md). | Telescope was explicit in the old setup. |
| 6 | **Manage folders using Vim editing.** Browse, create, rename, move, and delete files in an editable directory view. | **Selected: Oil.nvim.** No required plugin dependencies. [Usage guide](oil.md). | New selection for this rebuild. |
| 7 | **An editor that understands C/C++.** Jump to definitions, inspect types, rename symbols, and see errors while coding. | Native LSP plus clangd; optional `nvim-lspconfig` and Mason for setup/tool management. | clangd extra explicitly enabled. |
| 8 | **Type less, finish faster.** Completion menus and reusable snippets. | **Selected: blink.cmp**, with LSP/path/buffer suggestions, documentation, Lua matching, Enter to accept a highlighted item, and Space c c to enable/disable. [Usage guide](completion.md). Snippet packs remain unselected. | Both in old lockfile; Blink selected now. |
| 9 | **Read code by its structure.** Rich highlighting and precise selections of functions or arguments. | **Selected: nvim-treesitter highlighting for Python and Lua.** Requires Neovim 0.12+, Tree-sitter CLI 0.26.1+, a C compiler, curl, tar, and language parsers. [Usage guide](treesitter.md). Text objects and structural folding remain unselected. | Both in old lockfile; highlighting selected now. |
| 10 | **Your 42 header, instantly.** Insert and maintain your school header with one command. | `42paris/42header`; reuse the identity saved in the backup if selected. | Explicit; old shortcut was `<leader>hdr`, plus the plugin's F1 default. |
| 11 | **Catch Norm errors early.** Show 42 style violations while you work. | Norminette integration plus the external `norminette` command; choose manual or save-time checks. | Previously configured, but disabled before the backup. |
| 12 | **Watch your program think.** Breakpoints, stepping, variables, and a debugger panel for C/C++. | `nvim-dap`, UI, virtual text, required UI dependencies, and CodeLLDB. | Explicitly configured; rebuilt setup will need adapter validation. |
| 13 | **Git without leaving your code.** Inspect line changes and stage individual hunks. | **Selected: Gitsigns.nvim.** Requires Git; no plugin dependencies. [Usage guide](gitsigns.md). A full LazyGit interface remains optional and unselected. | Gitsigns in old lockfile; LazyGit previously explicit. |
| 14 | **Make shortcuts discoverable.** See available commands when you pause after the leader key. | **Selected: which-key.nvim.** No required plugin dependencies or special font. [Usage guide](which-key.md). | In old lockfile. |
| 15 | **Small editing superpowers.** Automatic bracket pairs, comments, better text selections, and fast jumps. | **Selected: standalone `mini.pairs`** for insert-mode brackets/quotes, with no additional dependencies. [Usage guide](pairs.md). Built-in comments, `mini.ai`, and `flash.nvim` remain separately selectable. | Related plugins in old lockfile; pairing selected now. |
| 16 | **Clean code on your terms.** Format on command, view lint results, and browse all project diagnostics. | **Selected: nvim-lint + Flake8 for Python**, on buffer entry/save and Space c l. [Python guide](python.md). Formatting and Trouble remain unselected. | nvim-lint in old lockfile; automatic formatting explicitly disabled. |
| 17 | **Pick up where you left off.** Restore sessions and open a personal welcome screen. | Optional `persistence.nvim` and Snacks dashboard. | Persistence in lockfile; custom dashboard explicit. |
| 18 | **Practice without switching apps.** Solve LeetCode problems inside Neovim, using C by default. | `leetcode.nvim`, its required UI/parser dependencies, and LeetCode authentication. | Explicitly configured. |
| 19 | **An AI partner inside the editor.** Ask about selected code and optionally get inline suggestions. | Copilot Chat / Copilot as selected; account access and service eligibility required. | Copilot Chat extra explicit. |
| 20 | **Give every language the right tools.** Add Python, TOML, Lua, or other languages you use. | **Selected: Python with Pyright through native LSP**, basic type checks, hover, definition, references, and rename. Uses Node.js and the external Pyright server; Blink supplies automatic completion. [Python guide](python.md). Other language servers, parsers, and formatters remain selectable. | Python selected now; TOML/Lua tooling was present before the rebuild. |
| 21 | **Change a project in one pass.** Search and replace across files, and surface TODO notes. | **Selected: grug-far.nvim** for a visual replacement form with live preview, current-file/project scope, and installed ripgrep. [Usage guide](replace.md). TODO comments remain unselected. | Both in old lockfile; grug-far selected for this rebuild. |
| 22 | **Polish the interface.** Floating command input, notifications, and icons. | **Selected: standalone `mini.icons` for Explorer.** Needs Nerd Fonts 3+ glyph support, already configured in Kitty. [Icon guide](icons.md). **Noice + nui.nvim are selected for top-center command input with existing Blink suggestions.** [Command-line guide](command-line.md). Notification enhancements remain unselected. | Noice/icons in old lockfile; Snacks notifications explicitly disabled. |
| 23 | **Keep your project tree beside your code.** Browse folders and open files from a left sidebar on Space e. | **Selected: Snacks Explorer + its bundled picker.** Uses installed fd/Git and the selected mini.icons provider for file/folder glyphs. [Usage guide](explorer.md). | Restores the sidebar from the previous LazyVim setup. |
| 24 | **Run commands beside your code.** Toggle a reusable shell at the bottom with Ctrl-/. | **Selected: Neovim's built-in terminal.** Page Up and Page Down resize it while typing. Esc Esc enters terminal normal mode. Requires the configured shell. [Usage guide](terminal.md). | Explicitly selected for this rebuild. |
| 25 | **Read Markdown as you edit.** Preview headings, tables, and checkboxes in the current buffer. | **Selected: render-markdown.nvim.** Toggle in normal mode with `Space m p`. Uses Neovim's Markdown parsers and the existing mini.icons provider and Nerd Font. [Usage guide](markdown.md). | Explicitly selected for this rebuild. |
| 26 | **Follow branches and merges.** Browse commit history in a graph inside Neovim. | **Selected: gitgraph.nvim.** Open in normal mode with `Space g g`. Requires Git and has no plugin dependencies. [Usage guide](gitgraph.md). | Explicitly selected for this rebuild. |

We are considering common/general packages one at a time before language-specific
tools. Everything remains individually selectable, including visual choices.
The Space leader supports the selected Telescope shortcuts; absolute line numbers
and yank highlighting are selected. The remaining editing basics in row 1 are optional.

## Selection record

| Decision | Status |
| --- | --- |
| Back up previous configuration | Complete; archive verified byte-for-byte. |
| Create documented plain-Neovim foundation | Complete. |
| Choose plugin manager | lazy.nvim selected as manager only; no distribution imports. Missing plugins need an explicit `:Lazy install` on each new device; see [setup instructions](plugin-manager.md#on-a-new-device). |
| Absolute line numbers and separator (part of row 1) | Requested absolute numbers on the left through native `number = true` and `relativenumber = false` in `lua/config/options.lua`. A native `statuscolumn` shows a colored vertical bar beside the current number, using `CursorLineNr` from the selected theme; `cursorlineopt = "number"` highlights only the gutter. Enabled at startup; no new plugin or custom keymap. [Usage guide](appearance.md#absolute-line-numbers). |
| Yank highlighting (part of row 1) | Selected after the offered copied-text preview: `TextYankPost` calls native `vim.hl.on_yank` in `lua/config/autocmds.lua`, using `IncSearch` for 200 ms. Works with normal and visual yanks, clears automatically, and needs no new plugin or keymap. [Usage guide](clipboard.md#highlight-copied-text). |
| Linux clipboard sharing (row 2) | Requested integration in both directions: native `unnamedplus` connects ordinary yank/paste to desktop apps, using wl-copy/wl-paste on Wayland or xclip/xsel on X11. Required wl-clipboard and X11 fallback xclip are already installed. [Usage guide](clipboard.md). |
| Themes and font controls (row 4) | Default/Everforest/Ayu/Vague/Embark menu selected with persistence and true-color rendering. Ayu offers background-following, Dark, Light, and Mirage choices through one plugin. Vague and Embark use their upstream palettes and styles, with no extra dependencies. Embark is a fixed dark purple theme on menu option 8 or `:Theme embark`. Fonts use the existing Kitty chooser; no terminal font is changed automatically. |
| Statusline (part of row 4) | Lualine loads on VeryLazy and follows the theme and focused window. The bar shows the mode, Git branch, Gitsigns line counts, Neovim diagnostics, filename, encoding, line endings, filetype, progress, and cursor position. The existing Nerd Font supplies the mode and branch glyphs and angled separators. [Usage guide](statusline.md). |
| File and text search (row 5) | Telescope selected, with required plenary dependency and Space leader shortcuts. |
| Automatic completion (part of row 8) | blink.cmp selected with LSP/path/buffer sources, automatic documentation, and a global session toggle on Space c c / :CompletionToggle. Requested Enter acceptance of highlighted suggestions; Enter inserts a newline when nothing is selected, and Ctrl-y remains available. Uses the Lua matcher and also supplies the selected : command dropdown through its bundled provider. No snippet pack or terminal completion added. |
| Structural highlighting (part of row 9) | nvim-treesitter selected for Python and Lua, starting automatically in source buffers. Parsers/queries live in `treesitter-selected`, separate from previous installations. CLI and parsers installed explicitly; no new keymaps, folding, indentation engine, or text-object plugin. |
| Directory editing (row 6) | Oil selected, with `-` to open a directory and confirmation before applying edits. |
| Git change markers and hunk actions (row 13) | Gitsigns selected, with automatic signs and buffer-local navigation, preview, stage/reset, and blame shortcuts. LazyGit remains unselected. |
| Git history graph (row 26) | GitGraph selected. Normal-mode `Space g g` loads it and draws up to 5,000 commits from all refs in the working directory's repository. [Usage guide](gitgraph.md). |
| Shortcut discovery (row 14) | which-key selected, with a 200 ms popup delay, Find/Git hunk group labels, and plain-text key labels. No extra plugins or action shortcuts. |
| Automatic pairs (part of row 15) | Standalone mini.pairs selected, set up at startup with upstream pair/Backspace/Enter behavior so search-prompt exclusions work on first use. Command-line and terminal pairing are disabled; other row 15 enhancements remain unselected. |
| Visual find/replace (part of row 21) | grug-far selected on normal-mode Space s r (saved current file) and Space s R (Git root/cwd). Literal matching and live previews; Space r in the panel applies replacements to disk, q closes it. Uses existing ripgrep and optional mini.icons. |
| Python linting and language support (rows 16/20) | Flake8 explicitly requested; nvim-lint runs it on buffer entry/save or Space c l. Pyright selected separately for type checks, hover, definition, references, and rename through native LSP. No Mason or LSP helper plugin. |
| Project file sidebar (row 23) | Snacks Explorer selected with its bundled picker, Space e toggle, and Git-root/cwd browsing. Oil still handles directory buffers; Telescope remains the search tool. Other Snacks features are not enabled globally. |
| File and folder icons (part of row 22) | Standalone mini.icons selected as a Snacks dependency, with automatic default icons and documented filename/extension overrides. Kitty's configured Nerd Font provides the glyphs. No new shortcuts. |
| Bottom terminal (row 24) | Native terminal selected on `Ctrl-/` in normal mode and terminal input, plus `:BottomTerminal`, initially 12 rows high. `Page Up` and `Page Down` resize it by three rows in terminal input. Hiding preserves the shell. `Esc Esc` enters terminal normal mode. Both Ctrl-/ and its Ctrl-_ terminal encoding are mapped. |
| Markdown preview (row 25) | render-markdown.nvim loads for Markdown buffers, with previews off by default. `Space m p` or `:RenderMarkdown buf_toggle` toggles the current buffer. Insert mode shows the source. The shortcut appears in the Which-key Markdown menu. [Usage guide](markdown.md). |
| Floating command input (part of row 22) | Noice selected with required nui.nvim. A rounded top-center : input has automatic Blink command/argument suggestions below it; Nothing is selected automatically. Enter runs the typed command, including :q; after Down/Up selects a suggestion, Enter accepts and runs it in one step. Esc closes. Search/input prompts use the bottom view. Extra Noice message/notification/LSP interfaces are disabled. [Usage guide](command-line.md). |
| Quit-command display cleanup | Requested fix: clear retained `:q` / `:quit` text after its window closes successfully, preserving failed-quit errors. Native autocommand; [usage guide](command-line.md). |
| Terminal content sizing | Requested fix: `window_padding_width 0` and `window_margin_width 0` in the external `~/.config/kitty/kitty.conf` remove the added frame around Neovim and other terminal apps. Reload with Kitty's Ctrl-Shift-F5; Ctrl-Shift-F11 toggles Kitty fullscreen. Uses existing Kitty; no plugin or custom Neovim mapping. [Usage and reversal](appearance.md#fill-the-terminal). |
| Other optional features | Awaiting selection, one package at a time. |

When selected, expand each feature's documentation with its exact settings,
dependencies, file paths, commands, keymaps, automatic actions, a brief usage
guide with an example, and disabling steps.
