# nvim-config

Lightweight but workable Neovim base config. Targets Ubuntu. Drop it on any machine with one command.

## Quick start

```bash
git clone <your-repo> ~/nvim-config
~/nvim-config/install.sh
```

`install.sh` will:
1. Install `nvim` via snap
2. Install system deps (`ripgrep`, `fd-find`, `nodejs`, `npm`, `python3-pip`)
3. Symlink `nvim/` to `~/.config/nvim`

On first launch, `lazy.nvim` bootstraps itself and installs all plugins. LSP servers (`pyright`, `ts_ls`, `marksman`) are installed automatically via Mason.

Run `:checkhealth` to verify everything is healthy.

## What's included

| Plugin | Purpose |
|---|---|
| `lazy.nvim` | Plugin manager — lazy-loads by default |
| `nvim-treesitter` | Syntax highlighting (Python, TypeScript, Markdown + more) |
| `nvim-tree` | File tree (`<leader>e`) |
| `mason` + `nvim-lspconfig` | LSP server management and config |
| `nvim-cmp` + `LuaSnip` | Autocompletion |
| `telescope.nvim` | Fuzzy file/grep/buffer picker |
| `lualine` | Status line |
| `gitsigns` | Inline git blame and hunk staging |
| `Comment.nvim` | `gcc` to toggle line comment |
| `nvim-autopairs` | Auto-close brackets and quotes |
| `conform.nvim` | Format on save (`black`, `prettier`) |
| `which-key` | Popup showing available keybindings |
| `catppuccin` | Colorscheme (mocha) |

## Key bindings

`<leader>` is `Space`.

### Navigation
| Key | Action |
|---|---|
| `<C-h/j/k/l>` | Move between windows |
| `<S-h>` / `<S-l>` | Prev / next buffer |
| `<leader>e` | Toggle file tree |

### Find
| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fr` | Recent files |

### LSP
| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gr` | Go to references |
| `K` | Hover docs |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `[d` / `]d` | Prev / next diagnostic |
| `<leader>dl` | Diagnostic list |

### Git
| Key | Action |
|---|---|
| `]h` / `[h` | Next / prev hunk |
| `<leader>gs` | Stage hunk |
| `<leader>gr` | Reset hunk |
| `<leader>gh` | Preview hunk |
| `<leader>gb` | Blame line |

## Per-machine customization

Add extra keybindings or settings without touching the base repo:

```bash
# keymaps
touch ~/.config/nvim/lua/keymaps/local.lua

# any other config
touch ~/.config/nvim/lua/local.lua
```

Both files are gitignored and sourced automatically (silently skipped if absent).

## Structure

```
nvim-config/
├── install.sh
└── nvim/
    ├── init.lua
    └── lua/
        ├── options.lua
        ├── keymaps/
        │   ├── init.lua      # loads core → plugins → local
        │   ├── core.lua      # universal bindings
        │   └── plugins.lua   # plugin-specific bindings
        └── plugins/
            ├── colorscheme.lua
            ├── treesitter.lua
            ├── nvim-tree.lua
            ├── lsp.lua
            ├── telescope.lua
            ├── lualine.lua
            ├── gitsigns.lua
            └── extras.lua
```
