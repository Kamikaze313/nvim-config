# GitGraph

GitGraph draws commit history in a read-only buffer with branch lanes, merge
points, short hashes, dates, authors, and tags.

## Open, browse, and close

Start Neovim from a Git repository, for example by running `nvim init.lua`
from this configuration directory. In normal mode, press `Space g g` to open
the graph. Move with `j` and `k` or scroll with `Ctrl-d` and `Ctrl-u` to follow
a branch to a merge. Run `:bdelete` to close the graph buffer and return to
editing. Use `:cd /path/to/repo` before opening the graph for a different
repository.

## Dependencies and loading

`isakbm/gitgraph.nvim` uses Neovim and the existing `git` executable on `PATH`.
It has no required helper plugins. On a new device, run
`:Lazy install gitgraph.nvim` to install it. lazy.nvim records the checkout in
`lazy-lock.json`.

The specification in `lua/plugins/gitgraph.lua` is imported by
`lua/config/lazy.lua`. The normal-mode mapping loads the plugin on first use
and redraws the graph on subsequent presses. It uses GitGraph's default
formatting and includes up to 5,000 commits reachable from all refs to limit
load time. When the graph is no longer displayed in any window, Neovim wipes
its scratch buffer so the next open starts with a fresh view.

## Disable

Remove `{ import = "plugins.gitgraph" }` from `lua/config/lazy.lua` and restart
Neovim to remove the shortcut and stop loading the plugin.
