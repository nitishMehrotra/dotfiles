#!/usr/bin/env bash

# Dotfiles Installation Script
# Makes your development environment setup reproducible and idempotent

set -e  # Exit on error

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get the directory where this script is located
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

# Print functions
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_section() {
    echo ""
    echo -e "${BLUE}================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}================================${NC}"
}

# Backup existing file or directory
backup_if_exists() {
    local target="$1"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        # Create backup directory if it doesn't exist
        if [ ! -d "$BACKUP_DIR" ]; then
            mkdir -p "$BACKUP_DIR"
            print_info "Created backup directory: $BACKUP_DIR"
        fi

        local backup_path="$BACKUP_DIR/$(basename "$target")"
        mv "$target" "$backup_path"
        print_warning "Backed up existing $target to $backup_path"
        return 0
    elif [ -L "$target" ]; then
        print_info "Removing existing symlink: $target"
        rm "$target"
        return 0
    fi
    return 1
}

# Create symlink with backup
create_symlink() {
    local source="$1"
    local target="$2"

    if [ ! -e "$source" ]; then
        print_warning "Source file does not exist: $source (skipping)"
        return 1
    fi

    # Backup existing file/directory if it exists and is not a symlink
    backup_if_exists "$target"

    # Create symlink
    ln -sf "$source" "$target"
    print_success "Created symlink: $target -> $source"
    return 0
}

# Check if running on macOS
check_macos() {
    if [[ "$OSTYPE" != "darwin"* ]]; then
        print_error "This script is designed for macOS"
        exit 1
    fi
}

# Install Homebrew
install_homebrew() {
    print_section "Checking Homebrew Installation"

    if command -v brew &> /dev/null; then
        print_success "Homebrew is already installed"
        print_info "Homebrew version: $(brew --version | head -n 1)"
    else
        print_info "Homebrew not found. Installing..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

        # Add Homebrew to PATH for Apple Silicon Macs
        if [[ $(uname -m) == 'arm64' ]]; then
            echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
            eval "$(/opt/homebrew/bin/brew shellenv)"
        fi

        print_success "Homebrew installed successfully"
    fi
}

# Run brew bundle
run_brew_bundle() {
    print_section "Installing Packages from Brewfile"

    if [ ! -f "$DOTFILES_DIR/Brewfile" ]; then
        print_warning "Brewfile not found at $DOTFILES_DIR/Brewfile (skipping)"
        return 1
    fi

    print_info "Running brew bundle..."
    cd "$DOTFILES_DIR"

    if brew bundle check &> /dev/null; then
        print_success "All packages from Brewfile are already installed"
    else
        brew bundle install
        print_success "Packages installed successfully"
    fi
}

# Install zinit
install_zinit() {
    print_section "Installing Zinit"

    local zinit_home="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

    if [ -d "$zinit_home" ]; then
        print_success "Zinit is already installed at $zinit_home"
    else
        print_info "Installing zinit..."
        mkdir -p "$(dirname "$zinit_home")"
        git clone https://github.com/zdharma-continuum/zinit.git "$zinit_home"
        print_success "Zinit installed successfully"
    fi
}

# Create dotfile symlinks
create_dotfile_symlinks() {
    print_section "Creating Dotfile Symlinks"

    local symlinks_created=0

    # Zsh configuration
    if create_symlink "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"; then
        ((symlinks_created++))
    fi

    if [ -f "$DOTFILES_DIR/zsh/.zprofile" ]; then
        if create_symlink "$DOTFILES_DIR/zsh/.zprofile" "$HOME/.zprofile"; then
            ((symlinks_created++))
        fi
    else
        print_info "No .zprofile found in $DOTFILES_DIR/zsh (skipping)"
    fi

    # Git configuration
    if create_symlink "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"; then
        ((symlinks_created++))
    fi

    # Neovim configuration
    if [ -d "$DOTFILES_DIR/config/nvim" ]; then
        if backup_if_exists "$HOME/.config/nvim"; then
            # Copy the entire nvim directory
            cp -r "$DOTFILES_DIR/config/nvim" "$HOME/.config/"
            print_success "Copied nvim config to ~/.config/nvim"
            ((symlinks_created++))
        elif [ ! -d "$HOME/.config/nvim" ]; then
            # If no existing config, just copy
            cp -r "$DOTFILES_DIR/config/nvim" "$HOME/.config/"
            print_success "Copied nvim config to ~/.config/nvim"
            ((symlinks_created++))
        else
            print_info "nvim config already exists (skipping)"
        fi
    else
        print_warning "nvim config not found in $DOTFILES_DIR/config/nvim (skipping)"
    fi

    if [ $symlinks_created -eq 0 ]; then
        print_warning "No symlinks were created"
    else
        print_success "Created $symlinks_created symlink(s)"
    fi
}

# Install fzf key bindings
install_fzf_keybindings() {
    print_section "Installing fzf Key Bindings"

    if ! command -v fzf &> /dev/null; then
        print_warning "fzf is not installed. Install it via Homebrew first."
        return 1
    fi

    print_info "fzf is installed at: $(which fzf)"

    # Run fzf install script for key bindings and completion
    local fzf_install_script

    # Check common locations for fzf install script
    if [ -f "/opt/homebrew/opt/fzf/install" ]; then
        fzf_install_script="/opt/homebrew/opt/fzf/install"
    elif [ -f "/usr/local/opt/fzf/install" ]; then
        fzf_install_script="/usr/local/opt/fzf/install"
    elif [ -f "$HOME/.fzf/install" ]; then
        fzf_install_script="$HOME/.fzf/install"
    else
        print_warning "fzf install script not found (may already be configured)"
        return 1
    fi

    print_info "Running fzf install script..."
    # Run with --all to install key bindings, completion, and update config files
    # Use --no-bash if you only want zsh support
    "$fzf_install_script" --key-bindings --completion --no-update-rc
    print_success "fzf key bindings installed"
}

# Check and configure Nerd Fonts
check_nerd_fonts() {
    print_section "Checking Nerd Fonts Installation"

    # Check if Nerd Fonts are installed
    local fonts_installed=false

    # Check using fc-list if available (Linux/some macOS)
    if command -v fc-list &> /dev/null; then
        if fc-list 2>/dev/null | grep -qi "nerd"; then
            fonts_installed=true
            print_success "Nerd Fonts detected via fc-list"
        fi
    fi

    # Check macOS font directories
    if [[ "$OSTYPE" == "darwin"* ]]; then
        if ls "$HOME/Library/Fonts" 2>/dev/null | grep -qi "nerd"; then
            fonts_installed=true
            print_success "Nerd Fonts detected in ~/Library/Fonts"
        elif ls "/Library/Fonts" 2>/dev/null | grep -qi "nerd"; then
            fonts_installed=true
            print_success "Nerd Fonts detected in /Library/Fonts"
        fi
    fi

    if [ "$fonts_installed" = false ]; then
        print_warning "Nerd Fonts not detected"
        print_info "Nerd Fonts are required for proper icon display in eza and powerlevel10k"
        print_info "They will be installed via Homebrew (font-meslo-lg-nerd-font)"

        # The Brewfile already includes the font, so it will be installed with brew bundle
        echo ""
        print_info "After installation, configure your terminal to use 'MesloLGS NF' font:"
        print_info "  • iTerm2: Preferences → Profiles → Text → Font"
        print_info "  • Terminal.app: Preferences → Profiles → Font"
        print_info "  • VS Code terminal: 'terminal.integrated.fontFamily': 'MesloLGS NF'"
    fi

    echo ""
    print_info "Font configuration tips:"
    print_info "  • Run 'p10k configure' to set up powerlevel10k with proper font support"
    print_info "  • Icons should display correctly in eza after font configuration"
    print_info "  • If you see question marks (?), the terminal font needs to be changed"
}

# Print completion message
print_completion() {
    print_section "Installation Complete!"

    echo ""
    print_success "Your dotfiles have been installed successfully!"
    echo ""
    echo -e "${GREEN}Next steps:${NC}"
    echo "  1. Restart your terminal or run: source ~/.zshrc"
    echo "  2. Verify your shell configuration works as expected"
    echo "  3. Check that all symlinks are working correctly"
    echo ""

    if [ -d "$BACKUP_DIR" ]; then
        echo -e "${YELLOW}Note:${NC} Your old dotfiles were backed up to:"
        echo "  $BACKUP_DIR"
        echo ""
    fi

    echo -e "${BLUE}Installed from:${NC} $DOTFILES_DIR"
    echo ""
    echo -e "${GREEN}Happy coding!${NC}"
    echo ""
}

# Main installation flow
main() {
    print_section "Dotfiles Installation"
    print_info "Starting installation from: $DOTFILES_DIR"

    check_macos
    install_homebrew
    run_brew_bundle
    check_nerd_fonts
    install_zinit
    create_dotfile_symlinks
    install_fzf_keybindings
    print_completion
}

# Run main function
main
