# ============================================================================
# Powerlevel10k Instant Prompt
# ============================================================================
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ============================================================================
# Zinit Plugin Manager
# ============================================================================
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Auto-install Zinit if not present
if [[ ! -f "${ZINIT_HOME}/zinit.zsh" ]]; then
  print -P "%F{33}▓▒░ Installing Zinit (zdharma-continuum/zinit)…%f"
  command mkdir -p "$(dirname $ZINIT_HOME)"
  command git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME" && \
    print -P "%F{34}▓▒░ Installation successful.%f" || \
    print -P "%F{160}▓▒░ The clone has failed.%f"
fi

source "${ZINIT_HOME}/zinit.zsh"

# ============================================================================
# Powerlevel10k Theme (via Homebrew)
# ============================================================================
if [[ -f /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme ]]; then
  source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
else
  print -P "%F{160}▓▒░ Powerlevel10k not found. Install with: brew install powerlevel10k%f"
fi

# ============================================================================
# Oh-My-Zsh Snippets
# ============================================================================
# Load only necessary OMZ libraries and plugins
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git

# ============================================================================
# Zsh Plugins (with Turbo Loading)
# ============================================================================
# Syntax highlighting - loaded with turbo mode
zinit ice wait lucid atinit"zicompinit; zicdreplay"
zinit light zsh-users/zsh-syntax-highlighting

# Completions - loaded with turbo mode
zinit ice wait lucid
zinit light zsh-users/zsh-completions

# Autosuggestions - loaded with turbo mode
zinit ice wait lucid atload"_zsh_autosuggest_start"
zinit light zsh-users/zsh-autosuggestions

# ============================================================================
# History Configuration
# ============================================================================
HISTFILE=~/.zsh_history
HISTSIZE=1000000              # Lines of history to keep in memory
SAVEHIST=1000000              # Lines of history to save to disk

# History options
setopt EXTENDED_HISTORY       # Write timestamp to history file
setopt HIST_EXPIRE_DUPS_FIRST # Expire duplicate entries first
setopt HIST_IGNORE_DUPS       # Don't record duplicate consecutive commands
setopt HIST_IGNORE_ALL_DUPS   # Delete old duplicate entries
setopt HIST_FIND_NO_DUPS      # Don't display duplicates when searching
setopt HIST_IGNORE_SPACE      # Don't record commands starting with space
setopt HIST_SAVE_NO_DUPS      # Don't write duplicate entries to history file
setopt HIST_REDUCE_BLANKS     # Remove superfluous blanks from history
setopt HIST_VERIFY            # Show command with history expansion before running
setopt SHARE_HISTORY          # Share history between all sessions
setopt INC_APPEND_HISTORY     # Append to history immediately, not on exit

# ============================================================================
# Completion Configuration
# ============================================================================
# Enable completion system
autoload -Uz compinit
compinit

# Completion options
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'  # Case-insensitive completion
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"    # Colored completion
zstyle ':completion:*' menu select                          # Menu-driven completion
zstyle ':completion:*' rehash true                          # Automatically update PATH completions
zstyle ':completion:*' accept-exact '*(N)'                  # Speed up completions
zstyle ':completion:*' use-cache on                         # Enable completion cache
zstyle ':completion:*' cache-path ~/.zsh/cache              # Cache path

# Partial completion suggestions
setopt COMPLETE_IN_WORD       # Complete from both ends of word
setopt ALWAYS_TO_END          # Move cursor to end after completion
setopt PATH_DIRS              # Perform path search even on command names with slashes
setopt AUTO_MENU              # Show completion menu on successive tab press
setopt AUTO_LIST              # Automatically list choices on ambiguous completion
setopt AUTO_PARAM_SLASH       # Add trailing slash to directory completions

# ============================================================================
# Environment Variables & PATH
# ============================================================================
# Go environment
export GOPATH=$HOME/go

# Python environment (pyenv)
export PYENV_ROOT="$HOME/.pyenv"

# Node version manager prefix (N) - keeping for compatibility
export N_PREFIX=$HOME/.n

# Consolidate PATH additions (in order of priority)
path=(
  $HOME/bin
  $HOME/.local/bin
  $HOME/.opencode/bin
  $PYENV_ROOT/shims
  $HOME/.n/bin
  $GOPATH/bin
  /Applications/Docker.app/Contents/Resources/bin
  $path
)

# Deduplicate PATH
typeset -U path

# Export PATH
export PATH

# ============================================================================
# Shell Options & Colors
# ============================================================================
# Tell ls to be colorful
export CLICOLOR=1
export LSCOLORS=Exfxcxdxbxegedabagacad

# Use colors in ls by default
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias ls='ls -G'
else
  alias ls='ls --color=auto'
fi

# Additional shell options
setopt AUTO_CD              # Automatically cd into directory if command is a path
setopt AUTO_PUSHD           # Make cd push the old directory onto the directory stack
setopt PUSHD_IGNORE_DUPS    # Don't push multiple copies of same directory
setopt PUSHD_MINUS          # Exchanges meanings of '+' and '-' for pushd
setopt INTERACTIVE_COMMENTS # Allow comments in interactive shells

# ============================================================================
# Fast Node Manager (fnm)
# ============================================================================
# Initialize fnm if available
if command -v fnm &> /dev/null; then
  eval "$(fnm env --use-on-cd)"
fi

# ============================================================================
# FZF Configuration
# ============================================================================
# Use fd for fzf if available (faster and respects .gitignore)
if command -v fd &> /dev/null; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi

# FZF options
export FZF_DEFAULT_OPTS='
  --height 40%
  --layout=reverse
  --border
  --inline-info
  --color=fg:#d0d0d0,bg:#121212,hl:#5f87af
  --color=fg+:#d0d0d0,bg+:#262626,hl+:#5fd7ff
  --color=info:#afaf87,prompt:#d7005f,pointer:#af5fff
  --color=marker:#87ff00,spinner:#af5fff,header:#87afaf
'

# Initialize fzf if available
if [[ -f ~/.fzf.zsh ]]; then
  source ~/.fzf.zsh
elif [[ -f /opt/homebrew/opt/fzf/shell/completion.zsh ]]; then
  source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
  source /opt/homebrew/opt/fzf/shell/completion.zsh
fi

# ============================================================================
# Zoxide (Smart cd)
# ============================================================================
# Initialize zoxide if available
if command -v zoxide &> /dev/null; then
  eval "$(zoxide init zsh)"
fi

# ============================================================================
# Better Man Pages (with bat)
# ============================================================================
# Use bat for man pages if available
if command -v bat &> /dev/null; then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export MANROFFOPT="-c"
fi

# ============================================================================
# Aliases
# ============================================================================
# Claude CLI alias
alias claude="$HOME/.claude/local/claude"

# OpenCode alias (if exists)
if [[ -f "$HOME/.opencode/bin/opencode" ]]; then
  alias opencode="$HOME/.opencode/bin/opencode"
fi

# Source external aliases file if it exists
if [[ -f "$HOME/dotfiles/zsh/aliases.zsh" ]]; then
  source "$HOME/dotfiles/zsh/aliases.zsh"
fi

# ============================================================================
# Custom Functions
# ============================================================================
# Source external functions file if it exists
if [[ -f "$HOME/dotfiles/zsh/functions.zsh" ]]; then
  source "$HOME/dotfiles/zsh/functions.zsh"
fi

# ============================================================================
# Powerlevel10k Configuration
# ============================================================================
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
