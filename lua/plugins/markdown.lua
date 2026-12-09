-- In-buffer Markdown preview. Usage, dependencies, and removal are in docs/markdown.md.
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    -- Load on the first Markdown buffer so the viewer can attach before its first toggle.
    ft = "markdown",
    -- Reuse the installed icon provider for code-block language icons.
    dependencies = { "nvim-mini/mini.icons" },
    opts = {
      -- Open each buffer as Markdown source until the reader requests a preview.
      enabled = false,
      -- Render in normal mode so insert mode shows the source for editing.
      render_modes = { "n" },
    },
    keys = {
      -- Scope the shortcut to Markdown buffers and change only the current buffer's preview.
      { "<leader>mp", "<cmd>RenderMarkdown buf_toggle<cr>", mode = "n", ft = "markdown", desc = "Toggle Markdown preview" },
    },
  },
}
