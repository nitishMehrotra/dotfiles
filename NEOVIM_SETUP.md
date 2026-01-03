# Neovim Setup Guide

Neovim is installed via the Brewfile. Here are recommended configurations:

## Option 1: LazyVim (Recommended - IDE Experience)

LazyVim is a Neovim config that provides an IDE-like experience out of the box.

### Install LazyVim:
```bash
# Backup existing config (if any)
mv ~/.config/nvim ~/.config/nvim.backup

# Clone LazyVim
git clone https://github.com/LazyVim/starter ~/.config/nvim

# Remove .git folder to make it your own
rm -rf ~/.config/nvim/.git

# Start Neovim (will auto-install plugins)
nvim
```

### Features:
- 🔌 LSP support for code completion, go-to-definition, diagnostics
- 🎨 Syntax highlighting with Treesitter
- 🔍 Fuzzy finder (Telescope)
- 📁 File explorer (Neo-tree)
- 🎯 Git integration
- 📝 Auto-completion
- ⚡ Fast startup with lazy loading

### Common Keybindings:
- `<leader>` = `Space` key
- `<leader>ff` - Find files
- `<leader>fg` - Find text (grep)
- `<leader>e` - Toggle file explorer
- `<leader>gg` - Open lazygit
- `gd` - Go to definition
- `gr` - Find references
- `K` - Show hover documentation

## Option 2: NvChad (Alternative)

```bash
git clone https://github.com/NvChad/NvChad ~/.config/nvim --depth 1
nvim
```

## Option 3: Kickstart.nvim (Minimal Base)

```bash
git clone https://github.com/nvim-lua/kickstart.nvim.git ~/.config/nvim
nvim
```

## Option 4: Build Your Own

Start with a minimal config in `~/.config/nvim/init.lua`:

```lua
-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

-- Leader key
vim.g.mapleader = " "
```

## Useful Plugins to Add

If building your own config, consider these plugins (via lazy.nvim):

- **telescope.nvim** - Fuzzy finder
- **nvim-lspconfig** - LSP configuration
- **nvim-treesitter** - Better syntax highlighting
- **neo-tree.nvim** - File explorer
- **lualine.nvim** - Status line
- **which-key.nvim** - Keybinding help
- **gitsigns.nvim** - Git integration
- **nvim-cmp** - Auto-completion

## Language Server Protocol (LSP)

Install language servers for your languages:

```bash
# JavaScript/TypeScript
npm install -g typescript typescript-language-server

# Python
pip install python-lsp-server

# Go
go install golang.org/x/tools/gopls@latest

# Rust
rustup component add rust-analyzer

# Lua
brew install lua-language-server
```

## Recommended: Install LazyVim

For the best out-of-box experience, I recommend starting with LazyVim. It's well-maintained, documented, and provides everything you need.

## Learning Resources

- Neovim docs: `:help`
- LazyVim docs: https://www.lazyvim.org/
- Neovim from scratch: https://github.com/nvim-lua/kickstart.nvim
- Interactive tutorial: `:Tutor` in nvim

## Aliases Added to Shell

The dotfiles include these neovim aliases:
- `vim` → `nvim`
- `vi` → `nvim`
- `v` → `nvim`

Just type `v filename` to edit with Neovim!
