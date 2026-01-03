#!/usr/bin/env zsh
# ==============================================================================
# ZSH Aliases Configuration
# ==============================================================================
# This file contains comprehensive shell aliases for improved productivity
# Source this file from your .zshrc: source ~/.dotfiles/zsh/aliases.zsh
# ==============================================================================

# ==============================================================================
# Modern CLI Replacements
# ==============================================================================
# These aliases use modern alternatives to traditional Unix tools
# Install with: brew install eza bat ripgrep fd-find procs dust duf

# eza (better ls) - https://github.com/eza-community/eza
if command -v eza &> /dev/null; then
  # Check if Nerd Fonts are likely installed by testing for common font files
  # This prevents question marks (�) when icons can't be displayed
  if fc-list 2>/dev/null | grep -qi "nerd" || [[ -d "$HOME/Library/Fonts" ]] && ls "$HOME/Library/Fonts" 2>/dev/null | grep -qi "nerd"; then
    # Nerd Fonts detected - use icons
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -l --icons --group-directories-first --git'
    alias la='eza -la --icons --group-directories-first --git'
    alias lt='eza --tree --icons --group-directories-first --level=2'
    alias lta='eza --tree --icons --group-directories-first --level=2 -a'
    alias ltree='eza --tree --icons --group-directories-first'
  else
    # No Nerd Fonts - use eza without icons for clean output
    alias ls='eza --group-directories-first'
    alias ll='eza -l --group-directories-first --git'
    alias la='eza -la --group-directories-first --git'
    alias lt='eza --tree --group-directories-first --level=2'
    alias lta='eza --tree --group-directories-first --level=2 -a'
    alias ltree='eza --tree --group-directories-first'
  fi
else
  alias ll='ls -lh'
  alias la='ls -lah'
fi

# bat (better cat) - https://github.com/sharkdp/bat
if command -v bat &> /dev/null; then
  alias cat='bat --style=auto'
  alias catt='bat --style=plain'  # cat without decorations
  alias bathelp='bat --plain --language=help'
fi

# ripgrep (better grep) - https://github.com/BurntSushi/ripgrep
if command -v rg &> /dev/null; then
  alias grep='rg'
  alias rgi='rg -i'  # case insensitive
  alias rgl='rg -l'  # list files with matches
fi

# fd (better find) - https://github.com/sharkdp/fd
if command -v fd &> /dev/null; then
  alias find='fd'
fi

# procs (better ps) - https://github.com/dalance/procs
if command -v procs &> /dev/null; then
  alias ps='procs'
fi

# dust (better du) - https://github.com/bootandy/dust
if command -v dust &> /dev/null; then
  alias du='dust'
fi

# duf (better df) - https://github.com/muesli/duf
if command -v duf &> /dev/null; then
  alias df='duf'
fi

# ==============================================================================
# Git Shortcuts
# ==============================================================================
# Common git commands for faster workflow

# Status & Info
alias gs='git status'
alias gss='git status -s'
alias gl='git log --oneline --decorate --graph --all'
alias glog='git log --oneline --decorate --graph'
alias glp='git log --pretty=format:"%h %ad | %s%d [%an]" --graph --date=short'

# Add & Commit
alias ga='git add'
alias gaa='git add .'
alias gap='git add -p'  # interactively stage chunks
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gcan='git commit --amend --no-edit'

# Branch
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gbD='git branch -D'

# Checkout & Switch
alias gco='git checkout'
alias gcob='git checkout -b'
alias gcom='git checkout main 2>/dev/null || git checkout master'
alias gcod='git checkout dev'

# Switch (newer Git command)
alias gsw='git switch'
alias gswc='git switch -c'
alias gswm='git switch main 2>/dev/null || git switch master'

# Pull & Push
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gpu='git push -u origin HEAD'
alias gpl='git pull'
alias gplr='git pull --rebase'

# Diff
alias gd='git diff'
alias gdc='git diff --cached'
alias gds='git diff --staged'

# Stash
alias gst='git stash'
alias gstp='git stash pop'
alias gstl='git stash list'
alias gsta='git stash apply'
alias gstd='git stash drop'

# Rebase
alias grb='git rebase'
alias grbi='git rebase -i'
alias grbc='git rebase --continue'
alias grba='git rebase --abort'

# Reset & Clean
alias grh='git reset HEAD'
alias grhh='git reset --hard HEAD'
alias gclean='git clean -fd'

# Remote
alias gr='git remote'
alias grv='git remote -v'

# Fetch
alias gf='git fetch'
alias gfa='git fetch --all'

# Merge
alias gm='git merge'
alias gma='git merge --abort'

# Show
alias gsh='git show'
alias gshs='git show --stat'

# Misc
alias gwip='git add -A && git commit -m "WIP"'
alias gundo='git reset --soft HEAD~1'
alias gcount='git shortlog -sn'

# ==============================================================================
# Docker Shortcuts
# ==============================================================================
# Docker and Docker Compose aliases for container management

# Docker
alias d='docker'
# Note: dps is defined as a function in functions.zsh for better formatting
alias dpsa='docker ps -a'
alias dimg='docker images'
alias di='docker images'
alias drm='docker rm'
alias drmi='docker rmi'
alias dstop='docker stop'
alias dstart='docker start'
alias drestart='docker restart'
alias dlog='docker logs'
alias dlogf='docker logs -f'
alias dexec='docker exec -it'
alias dinspect='docker inspect'
alias dstats='docker stats'

# Docker System
alias dprune='docker system prune -af'
alias dprunev='docker system prune -af --volumes'
alias ddf='docker system df'

# Docker Compose
alias dc='docker-compose'
alias dcu='docker-compose up'
alias dcud='docker-compose up -d'
alias dcd='docker-compose down'
alias dcdv='docker-compose down -v'
alias dcb='docker-compose build'
alias dcl='docker-compose logs'
alias dclf='docker-compose logs -f'
alias dcps='docker-compose ps'
alias dcr='docker-compose restart'
alias dcstop='docker-compose stop'
alias dcstart='docker-compose start'
alias dce='docker-compose exec'

# Docker Network
alias dnet='docker network ls'
alias dnetinspect='docker network inspect'
alias dnetrm='docker network rm'

# Docker Volume
alias dvol='docker volume ls'
alias dvolinspect='docker volume inspect'
alias dvolrm='docker volume rm'
alias dvolprune='docker volume prune -f'

# ==============================================================================
# Directory Navigation
# ==============================================================================
# Quick navigation shortcuts

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ~='cd ~'
alias -- -='cd -'  # Go back to previous directory

# Common directories (customize these to your preferences)
alias dl='cd ~/Downloads'
alias dt='cd ~/Desktop'
alias docs='cd ~/Documents'
alias dev='cd ~/dev'
alias dotfiles='cd ~/dotfiles'

# Create and change to directory
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# ==============================================================================
# Editor
# ==============================================================================
# Neovim shortcuts
if command -v nvim &> /dev/null; then
  alias vim='nvim'
  alias vi='nvim'
  alias v='nvim'
fi

# ==============================================================================
# Development Helpers
# ==============================================================================
# Shortcuts for common development tasks

# Python
alias py='python3'
alias python='python3'
alias pip='pip3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'

# Node.js & npm/yarn/pnpm
alias ni='npm install'
alias nid='npm install --save-dev'
alias nig='npm install -g'
alias nr='npm run'
alias ns='npm start'
alias nt='npm test'
alias nb='npm run build'
alias nw='npm run watch'
alias yi='yarn install'
alias yr='yarn run'
alias ys='yarn start'
alias yt='yarn test'
alias yb='yarn build'
alias pi='pnpm install'
alias pr='pnpm run'
alias ps='pnpm start'
alias pt='pnpm test'
alias pb='pnpm build'

# Serve current directory
# Note: serve is defined as a function in functions.zsh with port parameter support
alias serve-php='php -S localhost:8000'

# Network & IP
# Note: myip and localip are defined as functions in functions.zsh
alias ips='ifconfig -a | grep -o "inet6\? \(addr:\)\?\s\?\(\(\([0-9]\+\.\)\{3\}[0-9]\+\)\|[a-fA-F0-9:]\+\)" | awk "{ sub(/inet6? (addr:)? ?/, \"\"); print }"'

# Port management
# Note: ports and killport are defined as functions in functions.zsh

# Process management
alias psg='ps aux | grep -v grep | grep -i -e VSZ -e'
alias meminfo='free -h'
alias cpuinfo='lscpu'

# Cleanup helpers
alias cleanup-node='find . -name "node_modules" -type d -prune -exec rm -rf "{}" +'
alias cleanup-ds='find . -name ".DS_Store" -type f -delete'
alias cleanup-pyc='find . -name "*.pyc" -delete'
alias cleanup-all='cleanup-node && cleanup-ds && cleanup-pyc'

# Editor shortcuts
alias v='nvim'
alias vim='nvim'
alias vi='nvim'
alias code='code .'

# ==============================================================================
# Productivity Aliases
# ==============================================================================
# Useful shortcuts for everyday tasks

# System
# Note: reload is defined as a function in functions.zsh with feedback message
alias zshrc='${EDITOR:-nvim} ~/.zshrc'
alias aliases='${EDITOR:-nvim} ~/dotfiles/zsh/aliases.zsh'
alias hosts='sudo ${EDITOR:-nvim} /etc/hosts'

# Shortcuts
alias c='clear'
alias h='history'
alias j='jobs'
# Note: path is defined as a function in functions.zsh
alias now='date +"%T"'
alias nowdate='date +"%d-%m-%Y"'
alias week='date +%V'

# Get macOS Software Updates, and update installed Homebrew packages
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias update='sudo softwareupdate -i -a; brew update; brew upgrade; brew cleanup'
  alias brewup='brew update; brew upgrade; brew cleanup'
fi

# Linux package manager updates
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
  if command -v apt-get &> /dev/null; then
    alias update='sudo apt-get update && sudo apt-get upgrade'
  elif command -v yum &> /dev/null; then
    alias update='sudo yum update'
  elif command -v pacman &> /dev/null; then
    alias update='sudo pacman -Syu'
  fi
fi

# File operations
alias cp='cp -iv'  # interactive, verbose
alias mv='mv -iv'  # interactive, verbose
alias rm='rm -i'   # interactive
alias mkdir='mkdir -pv'  # create parent dirs, verbose

# Disk usage
alias diskspace='df -h'
alias folders='du -h --max-depth=1'
alias folderssort='find . -maxdepth 1 -type d -print0 | xargs -0 du -sk | sort -rn'

# Search & Find
# Note: ffile and fdir functions in functions.zsh provide case-insensitive search

# Chmod shortcuts
alias mx='chmod +x'
alias 000='chmod 000'
alias 644='chmod 644'
alias 755='chmod 755'
alias 777='chmod 777'

# Archives
alias tarzip='tar -czf'
alias tarunzip='tar -xzf'
alias untar='tar -xvf'

# Weather
# Note: weather is defined as a function in functions.zsh with location parameter support
alias wttr='curl wttr.in'

# Generate random password
alias genpass='openssl rand -base64 32'

# Copy to clipboard (macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias pbcopy='pbcopy'
  alias pbpaste='pbpaste'
  alias copypwd='pwd | tr -d "\n" | pbcopy'
fi

# Copy to clipboard (Linux)
if [[ "$OSTYPE" == "linux-gnu"* ]] && command -v xclip &> /dev/null; then
  alias pbcopy='xclip -selection clipboard'
  alias pbpaste='xclip -selection clipboard -o'
  alias copypwd='pwd | tr -d "\n" | xclip -selection clipboard'
fi

# Quick edit files
alias zshconfig='${EDITOR:-nvim} ~/.zshrc'
alias vimconfig='${EDITOR:-nvim} ~/.config/nvim/init.vim 2>/dev/null || ${EDITOR:-nvim} ~/.vimrc'
alias gitconfig='${EDITOR:-nvim} ~/.gitconfig'
alias sshconfig='${EDITOR:-nvim} ~/.ssh/config'

# Tmux
alias ta='tmux attach -t'
alias tad='tmux attach -d -t'
alias ts='tmux new-session -s'
alias tl='tmux list-sessions'
alias tksv='tmux kill-server'
alias tkss='tmux kill-session -t'

# Get week number
alias weeknum='date +%V'

# Stopwatch
alias timer='echo "Timer started. Stop with Ctrl-D." && date && time cat && date'

# URL encode/decode
# Note: urlencode and urldecode are defined as functions in functions.zsh with validation

# JSON formatting
alias json='python3 -m json.tool'

# Get public IP
alias publicip='dig +short myip.opendns.com @resolver1.opendns.com'

# Flush DNS cache
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias flushdns='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'
fi

# Show open ports
alias openports='sudo lsof -i -P -n | grep LISTEN'

# Recursively delete `.DS_Store` files
alias cleanup_ds="find . -type f -name '*.DS_Store' -ls -delete"

# Empty the Trash on all mounted volumes and the main HDD
# Also, clear Apple's System Logs to improve shell startup speed
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias emptytrash="sudo rm -rfv /Volumes/*/.Trashes; sudo rm -rfv ~/.Trash; sudo rm -rfv /private/var/log/asl/*.asl"
fi

# Show/hide hidden files in Finder
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias showhidden="defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder"
  alias hidehidden="defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder"
fi

# ==============================================================================
# Custom Functions
# ==============================================================================
# More complex aliases implemented as functions

# Create a new directory and enter it
mkd() {
  mkdir -p "$@" && cd "$_"
}

# Change working directory to the top-most Finder window location
if [[ "$OSTYPE" == "darwin"* ]]; then
  cdf() {
    cd "$(osascript -e 'tell app "Finder" to POSIX path of (insertion location as alias)')"
  }
fi

# Extract most common archives
extract() {
  if [ -f "$1" ]; then
    case $1 in
      *.tar.bz2)   tar xjf "$1"     ;;
      *.tar.gz)    tar xzf "$1"     ;;
      *.bz2)       bunzip2 "$1"     ;;
      *.rar)       unrar x "$1"     ;;
      *.gz)        gunzip "$1"      ;;
      *.tar)       tar xf "$1"      ;;
      *.tbz2)      tar xjf "$1"     ;;
      *.tgz)       tar xzf "$1"     ;;
      *.zip)       unzip "$1"       ;;
      *.Z)         uncompress "$1"  ;;
      *.7z)        7z x "$1"        ;;
      *)           echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Determine size of a file or total size of a directory
fs() {
  if du -b /dev/null > /dev/null 2>&1; then
    local arg=-sbh
  else
    local arg=-sh
  fi
  if [[ -n "$@" ]]; then
    du $arg -- "$@"
  else
    du $arg .[^.]* ./*
  fi
}

# Create a data URL from a file
dataurl() {
  local mimeType=$(file -b --mime-type "$1")
  if [[ $mimeType == text/* ]]; then
    mimeType="${mimeType};charset=utf-8"
  fi
  echo "data:${mimeType};base64,$(openssl base64 -in "$1" | tr -d '\n')"
}

# Start a simple HTTP server from the current directory
server() {
  local port="${1:-8000}"
  python3 -m http.server "$port"
}

# Compare original and gzipped file size
gz() {
  local origsize=$(wc -c < "$1")
  local gzipsize=$(gzip -c "$1" | wc -c)
  local ratio=$(echo "$gzipsize * 100 / $origsize" | bc -l)
  printf "orig: %d bytes\n" "$origsize"
  printf "gzip: %d bytes (%2.2f%%)\n" "$gzipsize" "$ratio"
}

# Run `dig` and display the most useful info
digga() {
  dig +nocmd "$1" any +multiline +noall +answer
}

# ==============================================================================
# End of Aliases
# ==============================================================================
