---
layout: default
title: Neovim Installation
---

# Neovim

Budamkai ships as a self-contained Neovim plugin under `themes/neovim/`.
It supports Treesitter, LSP semantic tokens, and a set of common plugins
(nvim-cmp, Telescope, nvim-tree, Gitsigns, lualine, which-key).

Requires Neovim 0.9+ with `termguicolors` enabled.

## lazy.nvim

Clone the repository once, then point lazy at the subdirectory:

```sh
git clone https://github.com/sskartheekadivi/budamkai.git ~/.local/share/budamkai
```

```lua
-- In your lazy.nvim spec:
{
  name    = "budamkai",
  dir     = vim.fn.expand("~/.local/share/budamkai/themes/neovim"),
  lazy    = false,
  priority = 1000,
  config  = function()
    vim.cmd.colorscheme("budamkai")
  end,
}
```

To keep the theme up to date, pull the repository manually:

```sh
git -C ~/.local/share/budamkai pull
```

## Manual installation

Copy the plugin files into Neovim's data path:

```sh
NVIM_DATA="${XDG_DATA_HOME:-$HOME/.local/share}/nvim"
PLUGIN_DIR="$NVIM_DATA/site/pack/budamkai/start/budamkai"

mkdir -p "$PLUGIN_DIR"
cp -r /path/to/budamkai/themes/neovim/. "$PLUGIN_DIR/"
```

Then set the color scheme in your `init.lua`:

```lua
vim.o.termguicolors = true
vim.cmd.colorscheme("budamkai")
```

## lualine integration

Budamkai ships a lualine theme module. Pass it to lualine's `theme` option:

```lua
require("lualine").setup({
  options = {
    theme = require("budamkai.lualine"),
  },
})
```

## Highlight groups covered

- Neovim built-in editor chrome (Normal, StatusLine, TabLine, Pmenu, Diff, etc.)
- Standard Vim syntax groups (Comment, String, Keyword, Type, etc.)
- Treesitter `@`-prefixed groups
- LSP semantic token `@lsp.type.*` groups
- Diagnostic groups (virtual text, underlines, signs, floating windows)
- nvim-cmp kind icons
- Telescope (prompt, results, preview, selection)
- nvim-tree (files, folders, git status)
- Gitsigns (signs, line highlights, blame)
- Which-key
- Indent-blankline / ibl
- Mini.nvim statusline and indentscope
- Neogit diff view
