# Dotfiles

A comprehensive, well-organized dotfiles repository for macOS that provides a modern, efficient development environment. This setup emphasizes speed, productivity, and ease of maintenance with carefully curated tools and sensible defaults.

## Features

- **Modern Shell Experience**: Zsh with Powerlevel10k theme and intelligent plugin management via Zinit
- **Blazing Fast Tools**: Modern CLI replacements (eza, bat, ripgrep, fd, zoxide) that are faster and more user-friendly
- **Git Powerhouse**: Enhanced git configuration with delta for beautiful diffs, comprehensive aliases, and semantic commit templates
- **Neovim IDE**: LazyVim configuration with LSP, fuzzy finder, git integration, and auto-completion
- **Smart Completions**: Advanced zsh completions with case-insensitive matching and menu-driven selection
- **FZF Integration**: Fuzzy finding for files, commands, and history with custom theming
- **Version Managers**: Fast Node Manager (fnm) and pyenv for managing Node.js and Python versions
- **Custom Functions**: 40+ productivity-boosting shell functions for common development tasks
- **Optimized History**: Extensive history configuration with deduplication and sharing across sessions
- **Developer Tools**: Comprehensive Brewfile with essential CLI tools for modern development
- **Idempotent Installation**: Safe, repeatable setup script that backs up existing configurations

## Quick Start

### Prerequisites

- macOS (tested on Apple Silicon and Intel)
- Basic command-line knowledge
- Internet connection
- **Nerd Font** (automatically installed, but needs terminal configuration - see below)

### Installation

```bash
# Clone the repository
cd ~
git clone https://github.com/yourusername/dotfiles.git

# Run the installation script
cd dotfiles
chmod +x install.sh
./install.sh

# Restart your shell
exec zsh
# OR close and reopen your terminal
```

The installation script will:
1. Install Homebrew (if not already installed)
2. Install all packages from the Brewfile (including Nerd Fonts and Neovim)
3. Check for Nerd Font installation and provide configuration guidance
4. Install Zinit plugin manager
5. Create symlinks for configuration files (with automatic backup of existing files)
6. Copy LazyVim configuration to `~/.config/nvim` (with backup support)
7. Install fzf key bindings

### Post-Installation: Configure Terminal Font

**IMPORTANT**: After installation, you must configure your terminal to use a Nerd Font for icons to display correctly.

#### Why Nerd Fonts?
Nerd Fonts include icon glyphs from popular icon sets (Font Awesome, Devicons, etc.) that are used by:
- **eza**: File type icons in directory listings
- **powerlevel10k**: Beautiful prompt with git status icons
- Other modern CLI tools

#### How to Configure

**iTerm2:**
1. Open Preferences (Cmd + ,)
2. Go to Profiles → Text
3. Change Font to **MesloLGS NF** (all variants: Regular, Bold, Italic, Bold Italic)
4. Restart iTerm2

**Terminal.app:**
1. Open Preferences (Cmd + ,)
2. Go to Profiles → Font
3. Click "Change" and select **MesloLGS NF**
4. Restart Terminal

**VS Code Integrated Terminal:**
Add to your settings.json:
```json
{
  "terminal.integrated.fontFamily": "MesloLGS NF"
}
```

**Verify Installation:**
After configuring, run:
```bash
# You should see icons instead of question marks
ls
ll
```

If you still see question marks (?), run `p10k configure` and follow the prompts.

## What's Included

### Modern CLI Tools

| Tool | Purpose | Replaces |
|------|---------|----------|
| **eza** | Modern ls with icons and colors | ls |
| **bat** | Syntax-highlighted cat | cat |
| **ripgrep** | Ultra-fast search | grep |
| **fd** | Fast, user-friendly find | find |
| **fzf** | Fuzzy finder for everything | - |
| **zoxide** | Smart cd that learns your habits | cd |
| **git-delta** | Beautiful git diffs | default git diff |
| **lazygit** | Terminal UI for git | - |
| **btop** | Beautiful system monitor | top/htop |
| **dust** | Intuitive disk usage | du |
| **duf** | Colorful disk free | df |
| **ncdu** | Interactive disk usage analyzer | - |
| **jq** | JSON processor | - |
| **yq** | YAML processor | - |
| **httpie** | User-friendly HTTP client | curl |
| **tldr** | Simplified man pages | man |

### Version Managers

- **fnm**: Fast Node Manager - Rust-based, extremely fast Node.js version management
- **pyenv**: Python version management

### Shell Enhancements

- **Powerlevel10k**: Fast, customizable prompt with git status, execution time, and more
- **zsh-syntax-highlighting**: Fish-like syntax highlighting for commands
- **zsh-autosuggestions**: Fish-like autosuggestions based on history
- **zsh-completions**: Additional completion definitions

### Git Configuration

The `.gitconfig` includes:
- **Beautiful Diffs**: Delta integration with side-by-side view and syntax highlighting
- **Smart Defaults**: Auto-setup remote, rebase auto-stash, prune on fetch
- **40+ Aliases**: Shortcuts for common git operations
- **Better Conflict Resolution**: zdiff3 merge style for clearer conflict markers
- **Commit Template**: Semantic commit message template

### Custom Shell Functions

Located in `zsh/functions.zsh`, includes 40+ functions:

**Directory & Navigation:**
- `mkcd <dir>` - Create directory and cd into it
- `up <n>` - Go up N directories
- `backup <file>` - Create timestamped backup

**Git Shortcuts:**
- `qc "message"` - Quick commit (add all + commit)
- `gac "message"` - Git add, commit, and push
- `gcb <branch>` - Create and checkout new branch
- `gundo` - Undo last commit (keep changes)
- `gclean-branches` - Delete all local branches except main/master/dev

**Process Management:**
- `killport <port>` - Kill process on specific port
- `psgrep <name>` - Search processes by name
- `ports` - Show all listening ports

**File Operations:**
- `extract <archive>` - Extract any archive type
- `fsize <file>` - Get human-readable file size
- `mktouch <path>` - Create file with parent directories
- `cleanup` - Remove temp files and caches
- `dirsize [dir]` - Show directory sizes sorted
- `ffile <filename>` - Find files by name (case-insensitive)
- `fdir <dirname>` - Find directories by name (case-insensitive)

**Network & Web:**
- `weather [location]` - Get weather forecast
- `myip` - Show external IP
- `localip` - Show local IP
- `headers <url>` - Get HTTP headers
- `serve [port]` - Start HTTP server (default: 8000)

**Development:**
- `jsonf <file>` - Format JSON
- `urlencode <string>` - URL encode
- `urldecode <string>` - URL decode
- `calc <expression>` - Quick calculator

**Docker:**
- `dps` - Better formatted docker ps
- `dclean` - Clean up docker containers/images
- `dsh <container>` - Shell into container

**Node/NPM:**
- `npmg` - List global npm packages
- `nrm` - Remove all node_modules recursively

**Utilities:**
- `notes [note]` - Quick note-taking
- `hist <query>` - Search command history
- `cpwd` - Copy current directory to clipboard
- `path` - Pretty print PATH
- `reload` - Reload zsh config

### Key Bindings

With fzf installed, you get:
- `Ctrl + R` - Search command history
- `Ctrl + T` - Search files
- `Alt + C` - Search directories (cd into)

## File Structure

```
dotfiles/
├── README.md           # This file
├── install.sh          # Installation script
├── Brewfile            # Homebrew packages
├── zsh/
│   ├── .zshrc         # Main zsh configuration
│   └── functions.zsh  # Custom shell functions
├── git/
│   └── .gitconfig     # Git configuration
└── config/
    └── nvim/          # LazyVim Neovim configuration
```

## Updating

### Update Packages

```bash
# Update Homebrew packages
cd ~/dotfiles
brew bundle install

# Or check what would be installed
brew bundle check
```

### Update Dotfiles

```bash
# Pull latest changes
cd ~/dotfiles
git pull

# Re-run install if needed
./install.sh

# Reload shell
reload  # or: source ~/.zshrc
```

### Sync to New Machine

```bash
# On your current machine, commit any local changes
cd ~/dotfiles
git add .
git commit -m "Update dotfiles"
git push

# On the new machine, follow the installation steps above
```

## Customization

### Personal Information

Edit git configuration:
```bash
# Edit ~/dotfiles/git/.gitconfig
# Update [user] section with your name and email
```

### Shell Customization

```bash
# Configure Powerlevel10k theme
p10k configure

# Edit zsh configuration
vim ~/dotfiles/zsh/.zshrc

# Add personal aliases or overrides
echo 'alias myalias="command"' >> ~/.zshrc.local
source ~/.zshrc
```

### Adding Packages

```bash
# Edit Brewfile
vim ~/dotfiles/Brewfile

# Add your package:
# brew "package-name"

# Install new packages
brew bundle install
```

### Adding Custom Functions

Edit `~/dotfiles/zsh/functions.zsh` and add your own functions. They'll be automatically loaded on shell startup.

### Neovim Configuration

The dotfiles include LazyVim - a feature-rich Neovim configuration that provides an IDE-like experience:

**Key Features:**
- 🔌 LSP support for code completion, go-to-definition, diagnostics
- 🎨 Syntax highlighting with Treesitter
- 🔍 Fuzzy finder (Telescope) 
- 📁 File explorer (Neo-tree)
- 🎯 Git integration
- 📝 Auto-completion
- ⚡ Fast startup with lazy loading

**Essential Keybindings:**
- `<leader>` = Space key
- `<leader>ff` - Find files
- `<leader>fg` - Find text (grep)
- `<leader>e` - Toggle file explorer
- `<leader>gg` - Open lazygit
- `gd` - Go to definition
- `gr` - Find references
- `K` - Show hover documentation

**Customization:**
Edit files in `~/dotfiles/config/nvim/lua/plugins/` to add custom plugins or configurations.

**Language Servers:**
Install LSP for your languages:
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

## Troubleshooting

### Icons showing as question marks in eza/ls

**Issue**: When running `ls` or `ll`, you see question marks (?) instead of file icons.

**Root Cause**: Your terminal is not configured to use a Nerd Font.

**Solutions**:
1. Verify Nerd Font is installed:
   ```bash
   ls ~/Library/Fonts | grep -i nerd
   # Should show: MesloLGS NF fonts
   ```

2. If not installed, install via Homebrew:
   ```bash
   brew install font-meslo-lg-nerd-font
   ```

3. Configure your terminal to use the font (see "Post-Installation: Configure Terminal Font" section above)

4. Restart your terminal application completely

5. Verify icons work:
   ```bash
   ls
   # Should show icons for different file types
   ```

**Graceful Fallback**: The dotfiles are configured to automatically disable icons if Nerd Fonts aren't detected, so you'll get clean output either way.

### Shell is slow to start

**Issue**: Terminal takes a long time to open.

**Solutions**:
1. Check zinit plugin loading:
   ```bash
   zsh -xv 2>&1 | less
   ```
2. Disable turbo loading temporarily in `.zshrc`
3. Run `zinit delete --clean` to clean up old plugins

### Command not found after installation

**Issue**: Installed commands not available.

**Solutions**:
1. Ensure Homebrew is in PATH:
   ```bash
   eval "$(/opt/homebrew/bin/brew shellenv)"  # Apple Silicon
   eval "$(/usr/local/bin/brew shellenv)"     # Intel
   ```
2. Reload shell: `exec zsh`
3. Check PATH: `echo $PATH`

### Git delta not working

**Issue**: Git diffs not showing with delta.

**Solutions**:
1. Verify delta is installed: `which delta`
2. Install if missing: `brew install git-delta`
3. Check git config: `git config --get core.pager`

### FZF key bindings not working

**Issue**: Ctrl+R, Ctrl+T don't work.

**Solutions**:
1. Re-run fzf installation:
   ```bash
   /opt/homebrew/opt/fzf/install
   ```
2. Ensure fzf is sourced in `.zshrc`
3. Restart terminal

### Zinit errors on startup

**Issue**: Zinit shows errors when starting shell.

**Solutions**:
1. Update zinit:
   ```bash
   zinit self-update
   zinit update --all
   ```
2. Clear zinit cache:
   ```bash
   rm -rf ~/.local/share/zinit/completions
   ```
3. Reinstall zinit:
   ```bash
   rm -rf ~/.local/share/zinit
   # Then run install.sh again
   ```

### Symlinks broken

**Issue**: Configuration files not linked properly.

**Solutions**:
1. Check symlinks:
   ```bash
   ls -la ~/.zshrc ~/.gitconfig
   ```
2. Re-run installation:
   ```bash
   cd ~/dotfiles
   ./install.sh
   ```
3. Manual symlink (if needed):
   ```bash
   ln -sf ~/dotfiles/zsh/.zshrc ~/.zshrc
   ln -sf ~/dotfiles/git/.gitconfig ~/.gitconfig
   ```

### Node version manager conflicts

**Issue**: Multiple node version managers causing conflicts.

**Solutions**:
1. This setup uses fnm (recommended)
2. Remove other version managers:
   ```bash
   # Remove nvm
   rm -rf ~/.nvm

   # Remove n
   rm -rf ~/.n
   ```
3. Ensure only fnm is initialized in `.zshrc`

### Powerlevel10k not showing

**Issue**: Prompt looks plain or broken.

**Solutions**:
1. Install a Nerd Font:
   ```bash
   brew tap homebrew/cask-fonts
   brew install font-meslo-lg-nerd-font
   ```
2. Configure terminal to use MesloLGS NF
3. Run configuration wizard:
   ```bash
   p10k configure
   ```

### Permission denied on install.sh

**Issue**: Cannot execute install script.

**Solution**:
```bash
chmod +x ~/dotfiles/install.sh
```

### Renamed functions not found

**Issue**: Command not found for ff, fd, or gclean.

**Solution**:
These functions have been renamed for clarity and to avoid conflicts:
- `ff` is now `ffile` - Find files by name (case-insensitive)
- `fd` is now `fdir` - Find directories by name (case-insensitive)
- `gclean` is now `gclean-branches` - Delete local branches except main/master/dev

Note: The standalone `fd` command still refers to the fd-find tool (modern find replacement).

## Tools Overview

### Shell & Terminal

- **Zsh**: Modern shell with powerful features
- **Zinit**: Fast, flexible zsh plugin manager
- **Powerlevel10k**: Beautiful, fast terminal prompt
- **iTerm2** (optional): Advanced terminal emulator

### Development

- **Neovim + LazyVim**: IDE-like editor with LSP, Telescope, auto-completion, and git integration
- **Git**: Version control with enhanced configuration
- **GitHub CLI (gh)**: Manage GitHub from terminal
- **Lazygit**: Terminal UI for git operations
- **fnm**: Fast Node.js version manager
- **pyenv**: Python version manager

**Neovim Aliases:**
The dotfiles include these aliases for convenience:
- `vim` → `nvim`
- `vi` → `nvim`
- `v` → `nvim`

Just type `v filename` to edit with Neovim!

### File & Text Processing

- **bat**: Syntax-highlighted file viewer
- **eza**: Modern ls replacement
- **ripgrep**: Fast text search
- **fd**: Fast file finder
- **fzf**: Fuzzy finder for files and commands
- **jq**: JSON processor
- **yq**: YAML processor
- **tree**: Directory visualization

### System Utilities

- **btop**: Beautiful system monitor
- **dust**: Disk usage analyzer
- **duf**: Disk usage/free utility
- **ncdu**: Interactive disk usage
- **tldr**: Simplified man pages
- **httpie**: Human-friendly HTTP client

### Navigation

- **zoxide**: Smart cd replacement that learns your patterns

## Performance

This setup is optimized for speed:
- Zinit with turbo loading defers non-critical plugins
- Powerlevel10k instant prompt shows prompt before full zsh initialization
- Modern tools (eza, fd, ripgrep) are written in Rust and significantly faster than originals
- Minimal plugin usage (only essential ones)

Typical zsh startup time: **50-100ms**

## Backup

The install script automatically backs up your existing dotfiles to:
```
~/.dotfiles_backup_YYYYMMDD_HHMMSS/
```

You can restore from backup at any time:
```bash
# Find your backup
ls -la ~ | grep dotfiles_backup

# Restore specific file
cp ~/.dotfiles_backup_20240101_120000/.zshrc ~/.zshrc
```

## Contributing

Feel free to fork this repository and customize it for your needs. If you have improvements or bug fixes, pull requests are welcome!

## License

This repository is available as open source under the MIT License.

## Acknowledgments

- [Powerlevel10k](https://github.com/romkatv/powerlevel10k) - Amazing zsh theme
- [Zinit](https://github.com/zdharma-continuum/zinit) - Fast plugin manager
- [Modern Unix Tools](https://github.com/ibraheemdev/modern-unix) - Inspiration for tool selection
- The open-source community for all the amazing tools

## Resources

- [Homebrew Documentation](https://docs.brew.sh/)
- [Zsh Documentation](https://zsh.sourceforge.io/Doc/)
- [Git Documentation](https://git-scm.com/doc)
- [FZF Wiki](https://github.com/junegunn/fzf/wiki)

---

**Happy coding!** If you have questions or run into issues, check the Troubleshooting section or open an issue.
