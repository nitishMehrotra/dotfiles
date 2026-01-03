# Brewfile - Portable package installation
# Run: brew bundle --file=~/dotfiles/Brewfile

# Taps
# homebrew/bundle is now built into brew, no need to tap
# Note: homebrew/cask-fonts tap is deprecated but font casks still work without explicit tap

# ============================================================================
# Fonts
# ============================================================================
# Nerd Fonts are required for proper icon display in eza, powerlevel10k, and other tools
# These fonts include icon glyphs from popular icon sets (Font Awesome, Devicons, etc.)
cask "font-meslo-lg-nerd-font"  # Recommended for powerlevel10k and terminal use

# ============================================================================
# Essential CLI Tools
# ============================================================================

# Modern replacements for standard tools
brew "eza"          # Modern ls replacement with icons
brew "bat"          # Better cat with syntax highlighting
brew "ripgrep"      # Fast grep replacement
brew "fd"           # Better find
brew "fzf"          # Fuzzy finder (CRITICAL)
brew "zoxide"       # Smart cd replacement

# Git tools
brew "git"
brew "git-delta"    # Beautiful git diffs
brew "lazygit"      # Terminal UI for git
brew "gh"           # GitHub CLI

# Development tools
brew "jq"           # JSON processor
brew "yq"           # YAML processor
brew "httpie"       # User-friendly HTTP client

# Node version management
brew "fnm"          # Fast Node Manager

# Python tools
brew "pyenv"        # Python version manager

# System utilities
brew "btop"         # Beautiful system monitor
brew "tldr"         # Simplified man pages
brew "dust"         # Better du (disk usage)
brew "duf"          # Better df (disk free)
brew "ncdu"         # Interactive disk usage
brew "tree"         # Directory tree visualization

# Editor
brew "neovim"       # Modern vim with LSP, Lua config, better defaults

# Shell
brew "zsh"
brew "powerlevel10k"
brew "zsh-syntax-highlighting"
brew "zsh-autosuggestions"
brew "zsh-completions"

# ============================================================================
# Optional but Recommended
# ============================================================================

# brew "helix"       # Modern Rust-based editor (alternative to neovim)
# brew "direnv"      # Auto-load env vars per directory
# brew "entr"        # Run commands when files change
# brew "watchman"    # File watching service
# brew "atuin"       # Shell history sync (alternative to fzf history)

# ============================================================================
# GUI Applications (optional)
# ============================================================================

# Uncomment if you want these installed automatically
# cask "visual-studio-code"
# cask "docker"
# cask "iterm2"
# cask "rectangle"   # Window management
